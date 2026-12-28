#!/usr/bin/env python3
"""Check an existing public Mac release locally and optionally update its cask."""

import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import plistlib
import re
import shutil
import subprocess
import tempfile

TAP = "cyberdeliaAI/homebrew-apps"
# Digests of the reviewed Ruby files after blanking the version and hashes.
# Never evaluate an unreviewed recipe from the network on the release Mac.
TEMPLATES = {
    "tweeblad": "a2e430fd20415568104ad862f807a1b5db5715cbff9515a8e74a8ca7dc69dbee",
    "boekblok": "ac5daf73d626e9559b08a5da895d61bb3085b969d787884f4e1f444a24b66fc7",
}
FIELDS = re.compile(r'^(  version |  sha256 (?:arm:   )?|         intel: )"([^"]+)"', re.M)
MAC = {"arm": "arm64", "intel": "x86_64"}
DEVELOPER = ('anchor apple generic and certificate leaf[subject.OU] = "H3G46VS6J7" '
             'and certificate leaf[field.1.2.840.113635.100.6.1.13] exists')


def require(ok, message):
    if not ok:
        raise ValueError(message)


def run(*args, **kwargs):
    return subprocess.check_output(args, text=True, **kwargs).strip()


def api(repo, path, *args):
    return json.loads(run("gh", "api", "--hostname", "github.com", f"repos/{repo}{path}", *args))


def version(text):
    require(re.fullmatch(r"(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)", text),
            "Expected a stable version such as 1.2.3")
    return tuple(map(int, text.split(".")))


def assets_for(app, tag, release):
    require(tag.startswith("v"), "Expected a vX.Y.Z tag")
    v = tag[1:]
    version(v)
    require(release["tag_name"] == tag and not release["draft"] and not release["prerelease"],
            "Use the latest stable public release")
    names = ({"universal": f"Tweeblad-{v}-macOS.zip"} if app == "tweeblad" else
             {"arm": f"Boekblok_{v}_mac-arm64.dmg", "intel": f"Boekblok_{v}_mac-x64.dmg"})
    base = f"https://github.com/cyberdeliaAI/{app}-releases/releases/download/{tag}/"
    result = {}
    for arch, name in names.items():
        matches = [a for a in release["assets"] if a["name"] == name]
        require(len(matches) == 1, f"Expected exactly one {name}")
        asset = matches[0]
        require(asset["browser_download_url"] == base + name and asset["state"] == "uploaded"
                and 0 < asset["size"] < 1024**3
                and re.fullmatch("sha256:[0-9a-f]{64}", asset.get("digest") or ""),
                f"Invalid release asset or missing digest for {name}")
        result[arch] = (name, asset["size"], asset["digest"][7:])
    require(len({item[2] for item in result.values()}) == len(names), "Repeated disk image")
    return result


def candidate(app, current, v, assets):
    template = FIELDS.sub(r'\1""', current)
    require(hashlib.sha256(template.encode()).hexdigest() == TEMPLATES[app],
            "Review the changed cask before trusting its Ruby definition")
    old, *old_hashes = [m[2] for m in FIELDS.finditer(current)]
    arches = ["universal"] if app == "tweeblad" else ["arm", "intel"]
    hashes = [assets[key][2] for key in arches]
    require(all(re.fullmatch("[0-9a-f]{64}", sha) for sha in old_hashes + hashes), "Invalid SHA-256")
    require(version(v) >= version(old), "Refusing to downgrade the cask")
    require(v != old or hashes == old_hashes, "Changed checksum for an existing version")
    fields = iter([v, *hashes])
    return FIELDS.sub(lambda m: f'{m[1]}"{next(fields)}"', current)


def verify_file(path, asset):
    name, size, sha = asset
    require(path.is_file() and not path.is_symlink() and path.stat().st_size == size, f"Check size of {name}")
    with path.open("rb") as stream:
        require(hashlib.file_digest(stream, "sha256").hexdigest() == sha, f"Check SHA-256 of {name}")


def verify_bundle(app, v, identifier, program, arches):
    require(app.is_dir() and not app.is_symlink(), f"Missing {app.name}")
    contents = app / "Contents"
    plist = plistlib.loads((contents / "Info.plist").read_bytes())
    require(plist["CFBundleShortVersionString"] == v and plist["CFBundleIdentifier"] == identifier
            and plist["CFBundleExecutable"] == program, f"Unexpected identity or version of {app.name}")
    run("codesign", "--verify", "--deep", "--strict", "--all-architectures",
        "-R", f'={DEVELOPER} and identifier "{identifier}"', app)
    actual = set(run("lipo", "-archs", contents / "MacOS" / program).split())
    require(actual == arches, f"Wrong architecture in {app.name}: {actual}")


def verify_app(bundle, app, v, arches):
    if app == "tweeblad":
        verify_bundle(bundle, v, "app.organizer.desktop", "organizer", arches)
        verify_bundle(bundle / "Contents/PlugIns/Today.appex", v, "app.organizer.desktop.today", "Today", arches)
    else:
        verify_bundle(bundle, v, "app.boekblok.desktop", "boekblok-app", arches)
    run("xcrun", "stapler", "validate", "-q", bundle)
    run("spctl", "--assess", "--type", "execute", bundle)


def verify_image(image, v, arch):
    run("codesign", "--verify", "--strict", "-R", "=" + DEVELOPER, image)
    run("xcrun", "stapler", "validate", "-q", image)
    run("spctl", "--assess", "--type", "open", "--context", "context:primary-signature", image)
    with tempfile.TemporaryDirectory() as mount:
        run("hdiutil", "attach", "-readonly", "-nobrowse", "-mountpoint", mount, image, input="Y\n")
        try:
            verify_app(Path(mount) / "Boekblok.app", "boekblok", v, {MAC[arch]})
        finally:
            run("hdiutil", "detach", mount)


def local_brew(root, app, recipe):
    # --appdir alone still leaves the user's Caskroom and installed apps in play.
    source = Path(run("brew", "--repository"))
    prefix = root / "brew"
    run("git", "clone", "--quiet", "--shared", source, prefix)
    ruby = Path("Library/Homebrew/vendor/portable-ruby")
    runtime = (source / ruby / "current").resolve()
    if runtime.is_dir():
        shutil.copytree(runtime, prefix / ruby / runtime.name, symlinks=True)
        (prefix / ruby / "current").symlink_to(runtime.name)
    tap = prefix / "Library/Taps/cyberdeliaai/homebrew-apps"
    (tap / "Casks").mkdir(parents=True)
    run("git", "init", "-q", "--initial-branch=main", tap)
    run("git", "-C", tap, "remote", "add", "origin", f"https://github.com/{TAP}.git")
    (tap / f"Casks/{app}.rb").write_text(recipe)
    for folder in ("home", "apps", "tmp"):
        (root / folder).mkdir()
    env = {k: os.environ[k] for k in ("PATH", "USER", "LOGNAME", "LANG") if k in os.environ}
    env.update(HOME=str(root / "home"), PATH=f"{prefix}/bin:{env['PATH']}",
               HOMEBREW_NO_AUTO_UPDATE="1", HOMEBREW_NO_ANALYTICS="1", HOMEBREW_NO_INSTALL_CLEANUP="1",
               HOMEBREW_TEMP=str(root / "tmp"), HOMEBREW_CACHE=str(root / "cache"),
               HOMEBREW_LOGS=str(root / "logs"))

    def brew(*args):
        try:
            return run(prefix / "bin/brew", *args, cwd=tap, env=env)
        except subprocess.CalledProcessError as error:
            if error.stdout:
                error.add_note(error.stdout[-2000:])
            raise

    require(brew("--prefix") == brew("--repository") == str(prefix)
            and brew("--caskroom") == str(prefix / "Caskroom"), "Homebrew was not isolated")
    return brew


def check_installation(app, v, assets, recipe):
    token = f"cyberdeliaAI/apps/{app}"
    with tempfile.TemporaryDirectory() as temp:
        root = Path(temp).resolve()
        brew = local_brew(root, app, recipe)
        brew("trust", "--cask", token)
        brew("style", f"Casks/{app}.rb")
        brew("audit", "--cask", "--skip-style", "--arch", "all", token)
        for arch, asset in assets.items():
            options = [] if arch == "universal" else [f"--arch={arch}"]
            brew("fetch", "--cask", *options, token)
            path = Path(brew("--cache", "--cask", *options, token)).resolve(strict=True)
            require(path.is_relative_to(root / "cache"), "Unexpected Homebrew cache")
            verify_file(path, asset)
            if app == "boekblok":
                verify_image(path, v, arch)
            print(f"Verified {asset[0]} ({asset[2]})", flush=True)
        brew("install", "--cask", "--no-ask", f"--appdir={root / 'apps'}", token)
        arches = set(MAC.values()) if app == "tweeblad" else {run("uname", "-m")}
        verify_app(root / "apps" / f"{app.title()}.app", app, v, arches)
        print(f"Verified local installation of {app.title()} {v}", flush=True)


def publish_cask(app, tag, publish=False, artifacts=None):
    require(app in TEMPLATES and not os.getenv("CI") and run("uname") == "Darwin",
            "Run this command on the release Mac")
    repo = f"cyberdeliaAI/{app}-releases"
    path = f"/contents/Casks/{app}.rb"
    meta = api(TAP, "")
    require(meta["id"] == 1415188299 and meta["full_name"] == TAP and not meta["private"]
            and (not publish or meta["permissions"]["push"]), "Check the tap and local GitHub access")
    assets = assets_for(app, tag, api(repo, "/releases/latest"))
    if artifacts is not None:
        for arch, asset in assets.items():
            folder = artifacts if arch == "universal" else artifacts / ("mac-arm64" if arch == "arm" else "mac-x64")
            verify_file(folder / asset[0], asset)
    original = api(TAP, path + "?ref=main")
    require(original["type"] == "file" and original["encoding"] == "base64", "Expected a cask file")
    current = base64.b64decode(original["content"]).decode()
    recipe = candidate(app, current, tag[1:], assets)
    check_installation(app, tag[1:], assets, recipe)
    require(assets_for(app, tag, api(repo, "/releases/latest")) == assets, "Release changed during testing")
    if not publish:
        print("Checks passed. No changes published.")
        return
    if recipe != current:
        # The original blob SHA makes concurrent edits fail instead of overwriting them.
        api(TAP, path, "-X", "PUT", "-f", "branch=main", "-f", "sha=" + original["sha"],
            "-f", f"message=Update {app.title()} to {tag[1:]}",
            "-f", "content=" + base64.b64encode(recipe.encode()).decode())
    require(base64.b64decode(api(TAP, path + "?ref=main")["content"]).decode() == recipe,
            "Check the published cask")
    print(f"Homebrew verified on main for {app} {tag}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("app", choices=sorted(TEMPLATES))
    parser.add_argument("tag", help="Latest stable public tag, e.g. v1.2.3")
    parser.add_argument("--artifacts", type=Path, help="Compare the original local release files as well")
    parser.add_argument("--publish", action="store_true", help="Update the cask after verification")
    args = parser.parse_args()
    publish_cask(args.app, args.tag, args.publish, args.artifacts)
