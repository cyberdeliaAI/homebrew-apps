"""Offline release checks. No GitHub writes, apps or installations."""

import base64
import hashlib
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import release_cask as cask


def release(app, tag="v10.22.3"):
    v = tag[1:]
    names = ([f"Tweeblad-{v}-macOS.zip"] if app == "tweeblad" else
             [f"Boekblok_{v}_mac-x64.dmg", f"Boekblok_{v}_mac-arm64.dmg"])
    return dict(tag_name=tag, prerelease=False, draft=False, assets=[
        dict(name=name, state="uploaded", size=1000,
             browser_download_url=f"https://github.com/cyberdeliaAI/{app}-releases/releases/download/{tag}/{name}",
             digest="sha256:" + char * 64) for name, char in zip(names, "ab")])


def recipe(app):
    return (Path(__file__).resolve().parents[1] / "Casks" / (app + ".rb")).read_text()


def blob(text):
    return dict(sha="initial", type="file", encoding="base64",
                content=base64.b64encode(text.encode()).decode())


class LocalRelease(unittest.TestCase):
    def setUp(self):
        self.enterContext(patch.dict(os.environ, CI=""))
        self.enterContext(patch.object(cask, "run", return_value="Darwin"))
        self.api = self.enterContext(patch.object(cask, "api"))
        self.check = self.enterContext(patch.object(cask, "check_installation"))
        self.tap = dict(id=1415188299, full_name=cask.TAP, private=False, permissions=dict(push=True))

    def test_change_only_version_and_hashes_in_the_correct_order(self):
        for app in ("tweeblad", "boekblok"):
            old = recipe(app)
            assets = cask.assets_for(app, "v10.22.3", release(app))
            updated = cask.candidate(app, old, "10.22.3", assets)
            self.assertEqual(cask.FIELDS.sub("", old), cask.FIELDS.sub("", updated))
            self.assertEqual(cask.FIELDS.findall(updated)[0][1], "10.22.3")
            expected = ["a" * 64] if app == "tweeblad" else ["b" * 64, "a" * 64]
            self.assertEqual([x[1] for x in cask.FIELDS.findall(updated)[1:]], expected)
            self.assertEqual(cask.candidate(app, updated, "10.22.3", assets), updated)
            with self.assertRaises(ValueError):
                cask.candidate(app, old + "changed\n", "10.22.3", assets)
            with self.assertRaises(ValueError):
                cask.candidate(app, updated, "9.0.0", assets)
            with self.assertRaises(ValueError):
                cask.candidate(app, updated.replace("a" * 64, "e" * 64), "10.22.3", assets)

    def test_require_the_stable_tag_and_both_official_images(self):
        public = release("boekblok")
        a, b = public["assets"]
        for change in (dict(prerelease=True), dict(draft=True), dict(tag_name="v1.0.1"),
                       dict(assets=[a]), dict(assets=[a, a, b]), dict(assets=[dict(a, digest=None), b]),
                       dict(assets=[dict(a, state="new"), b]), dict(assets=[dict(a, size=0), b]),
                       dict(assets=[dict(a, digest=b["digest"]), b]),
                       dict(assets=[dict(a, browser_download_url="https://example.org/other"), b])):
            with self.assertRaises(ValueError):
                cask.assets_for("boekblok", "v10.22.3", dict(public, **change))
        with self.assertRaises(ValueError):
            cask.assets_for("tweeblad", "v1.0.2-rc", release("tweeblad", "v1.0.2-rc"))

    def test_download_size_and_hash_both_matter(self):
        with tempfile.TemporaryDirectory() as folder:
            p = Path(folder, "file.zip")
            p.write_bytes(b"test")
            expected = (p.name, 4, hashlib.sha256(b"test").hexdigest())
            cask.verify_file(p, expected)
            for data in (b"fail", b"test2"):
                p.write_bytes(data)
                with self.assertRaises(ValueError):
                    cask.verify_file(p, expected)

    def test_no_write_in_dry_run_or_on_retry(self):
        app = "tweeblad"
        public = release(app)
        new = cask.candidate(app, recipe(app), "10.22.3", cask.assets_for(app, "v10.22.3", public))
        self.api.side_effect = [self.tap, public, blob(recipe(app)), public,
                                self.tap, public, blob(new), public, blob(new)]
        cask.publish_cask(app, "v10.22.3")
        cask.publish_cask(app, "v10.22.3", True)
        self.assertEqual(self.check.call_count, 2)
        self.assertFalse(any("-X" in call.args for call in self.api.call_args_list))

    def test_update_only_verified_file_with_concurrent_edit_guard(self):
        for app in ("tweeblad", "boekblok"):
            self.api.reset_mock()
            public = release(app)
            new = cask.candidate(app, recipe(app), "10.22.3", cask.assets_for(app, "v10.22.3", public))
            self.api.side_effect = [self.tap, public, blob(recipe(app)), public, {}, blob(new)]
            cask.publish_cask(app, "v10.22.3", True)
            self.assertEqual(self.check.call_args.args[-1], new)
            writes = [c.args for c in self.api.call_args_list if "-X" in c.args]
            self.assertEqual(len(writes), 1)
            self.assertEqual(writes[0][:4], (cask.TAP, f"/contents/Casks/{app}.rb", "-X", "PUT"))
            self.assertIn("branch=main", writes[0])
            self.assertIn("sha=initial", writes[0])
            self.assertIn("content=" + blob(new)["content"], writes[0])

    def test_no_write_if_the_release_changes_or_installation_fails(self):
        start = [self.tap, release("boekblok"), blob(recipe("boekblok"))]
        self.api.side_effect = [*start, release("boekblok", "v10.22.4")]
        with self.assertRaises(ValueError):
            cask.publish_cask("boekblok", "v10.22.3", True)
        self.api.side_effect = start
        self.check.side_effect = RuntimeError("Gatekeeper")
        with self.assertRaises(RuntimeError):
            cask.publish_cask("boekblok", "v10.22.3", True)
        self.assertFalse(any("-X" in call.args for call in self.api.call_args_list))

    def test_never_in_ci_or_for_another_cask(self):
        with patch.dict(os.environ, CI="true"), self.assertRaises(ValueError):
            cask.publish_cask("tweeblad", "v10.22.3", True)
        with self.assertRaises(ValueError):
            cask.publish_cask("other", "v10.22.3", True)
        self.api.assert_not_called()


if __name__ == "__main__":
    unittest.main()
