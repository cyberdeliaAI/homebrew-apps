# Cyberdelia apps for Homebrew

The official publisher-maintained Homebrew tap for Cyberdelia apps. This is a
third-party tap, maintained independently of the Homebrew project.

## Install Cardwright on macOS

```sh
brew install --cask cyberdeliaAI/apps/cardwright
```

Homebrew selects the signed and notarized Apple Silicon or Intel archive from
[Cardwright releases](https://github.com/cyberdeliaAI/Cardwright/releases), verifies
its SHA-256 and installs **Cardwright.app** in Applications. macOS 13 Ventura or
newer is required. Electron and the local server are bundled; no separate Node.js
installation is needed.

Cardwright edits Character Card V2 JSON/PNG cards, embedded lorebooks and AI drafts.
It includes persona presets, configurable placeholders, avatar prompts and a
review/apply workflow for turning pasted reference text into a concept.

The desktop profile is separate from browser autosave. Transfer cards with
JSON/PNG export/import and persona libraries with their JSON backup. The local
desktop profile in `~/Library/Application Support/Cardwright` survives upgrades
and uninstalling; no `zap` cleanup or Gatekeeper bypass is defined.

Quit Cardwright before upgrading:

```sh
brew update
brew upgrade --cask cyberdeliaAI/apps/cardwright
```

If a manually installed Cardwright app already occupies the destination, move it
aside before the first Homebrew installation; do not force an overwrite. Windows
and Linux downloads are available on the same release page.

## Install Tagcast on macOS

With [Homebrew](https://brew.sh/) installed, run:

```sh
brew install --cask cyberdeliaAI/apps/tagcast
```

Homebrew adds this tap, downloads the matching Apple Silicon or Intel build from
[Tagcast's GitHub releases](https://github.com/cyberdeliaAI/tagcast/releases), checks
its SHA-256 and installs `Tagcast.app` into Applications. Python is included;
there are no additional runtime dependencies. The included `tagcast-cli` command
is also linked into Homebrew's bin directory.

Open **Tagcast** from Applications. Since 0.60.0 it opens in its own Electron
desktop window, using the same Python server and editor/player as the browser
version. macOS 13 Ventura or newer is required. No separate browser, Python
or Node.js installation is required. For terminal/browser use:

```sh
tagcast-cli --open
```

Starting with 1.2.0, Tagcast's Apple Silicon and Intel downloads are Developer ID
signed and notarized by Apple. The signature, stapled notarization ticket and
Gatekeeper assessment are verified after extraction before publication. Homebrew
checks the published archive's SHA-256 and retains macOS security checks.

If you already installed Tagcast manually, stop it and move your existing
`/Applications/Tagcast.app` aside before installing with Homebrew. Do not use
`--force` to overwrite an existing app. Settings and sign-in tokens are stored
separately in `~/.tagcast/`, or the directory selected by `TAGCAST_HOME`.

## Install Tagcast Lite on macOS

```sh
brew install --cask cyberdeliaAI/apps/tagcast-lite
```

Homebrew verifies the SHA-256 of the matching Apple Silicon or Intel archive and
installs **Tagcast Lite.app** in Applications. Both downloads are Developer ID
signed and notarized by Apple. See the [installation requirements](https://github.com/cyberdeliaAI/tagcast-lite#download-and-install)
for macOS, Windows and Linux. If you already installed Tagcast Lite manually,
quit it and move the existing app aside before installing with Homebrew.

Quit the app before updating:

```sh
brew upgrade --cask cyberdeliaAI/apps/tagcast-lite
```

## Install Rockbox Library Manager on macOS

```sh
brew install --cask cyberdeliaAI/apps/rockbox-library-manager
```

Homebrew selects the Apple Silicon or Intel archive from
[Rockbox Library Manager releases](https://github.com/cyberdeliaAI/rockbox-library-manager/releases),
verifies its SHA-256 and installs **Rockbox Library Manager.app** in Applications.
Python and Tk are bundled. The included `rockbox-library-manager` CLI is linked
into Homebrew's bin directory:

```sh
rockbox-library-manager --version
rockbox-library-manager artwork --help
```

FFmpeg is optional and separate for audio conversion; scanning and artwork work
without it. Select the FFmpeg executable in the application's Settings when needed.

See the [native build guide](https://github.com/cyberdeliaAI/rockbox-library-manager/blob/main/docs/native-builds.md)
for the signing status of the version you install. Homebrew does not bypass
macOS Gatekeeper checks.

If you installed the app manually, quit it and move the existing
`/Applications/Rockbox Library Manager.app` aside before installing with Homebrew.
Do not use `--force` to overwrite it. Settings, credentials, the library index and
thumbnails keep their existing separate locations.

Stable Rockbox Library Manager releases update this cask automatically after
the native release downloads are published. The application's **Update Homebrew
tap** workflow downloads and verifies both macOS archives and their checksums,
tests the candidate installation and GUI/CLI on both architectures, then commits
the verified version and hashes here. It uses a dedicated tap deploy key only
in the final publishing job; the private key is stored as an Actions secret in
the application repository. Prereleases, downgrades and stale cask edits are
refused. The existing Tagcast release process is unchanged.

Quit the app before updating:

```sh
brew update
brew upgrade --cask cyberdeliaAI/apps/rockbox-library-manager
```

To remove the app and CLI link:

```sh
brew uninstall --cask cyberdeliaAI/apps/rockbox-library-manager
```

Uninstalling preserves settings, credentials, the library index, music files
and backups. No `zap` cleanup is defined.

## Update Tagcast

Quit Tagcast before upgrading, or stop a terminal server with Ctrl+C. Electron
reuses only the matching application version; an older server must be closed first.

```sh
brew update
brew upgrade --cask cyberdeliaAI/apps/tagcast
```

An app release becomes available through Homebrew after its cask version and
checksums have been updated in this tap.

## Uninstall Tagcast

Stop Tagcast, then run:

```sh
brew uninstall --cask cyberdeliaAI/apps/tagcast
```

This removes the app and CLI link. It keeps your settings, tokens, cache and
history. Tagcast does not modify your local music files.

## Install ibfetch

For the standalone Mac app (Apple Silicon or Intel) and bundled `ibfetch-cli`:

```sh
brew install --cask cyberdeliaAI/apps/ibfetch
```

For the Rust browser interface and CLI on macOS or Linux:

```sh
brew install --formula cyberdeliaAI/apps/ibfetch
ibfetch
```

The formula builds the browser and CLI executable `ibfetch` from source.
The cask provides `ibfetch-cli`; both can coexist. Open **ibfetch** from Applications for
the standalone window. Quit it before upgrading with the corresponding
`brew upgrade --cask` or `brew upgrade --formula` command. Uninstall with the
matching flags; music, settings and sign-in records are preserved.

The Mac app is Developer ID signed and notarized by Apple.

For Windows, Linux desktop or standalone Mac downloads, use
[ibfetch releases](https://github.com/cyberdeliaAI/ibfetch/releases/latest).
The [ibfetch README](https://github.com/cyberdeliaAI/ibfetch#readme) explains file
metadata limitations, NAS output, work folders and safe resume.

## Install Kladje on macOS

```sh
brew install --cask cyberdeliaAI/apps/kladje
```

Homebrew verifies the SHA-256 of the universal disk image from
[Kladje releases](https://github.com/cyberdeliaAI/kladje/releases) and installs
**Kladje.app** in Applications. Kladje is a calm Markdown editor for Apple Silicon
and Intel Macs; the app is Developer ID signed and notarized by Apple.

Kladje updates itself: **Check for Updates…** in the Kladje menu downloads,
verifies and installs a new version, so `brew upgrade` leaves it alone. To have
Homebrew replace it anyway, quit Kladje and run:

```sh
brew upgrade --cask --greedy cyberdeliaAI/apps/kladje
```

If you already installed Kladje manually, quit it and move the existing app aside
before installing with Homebrew. Documents stay where you saved them. Settings and
draft recovery in `~/Library/Application Support/app.kladje.editor` are removed
only by `brew uninstall --zap`.

## Install Tweeblad on macOS

```sh
brew install --cask cyberdeliaAI/apps/tweeblad
```

Homebrew verifies the SHA-256 of the universal archive from
[Tweeblad releases](https://github.com/cyberdeliaAI/tweeblad-releases/releases) and
installs **Tweeblad.app** in Applications. Tweeblad is a personal agenda that works
like a paper one: appointments on the left page, tasks and notes on the right. It
runs on macOS 14 Sonoma or newer, on Apple Silicon and Intel, and is Developer ID
signed and notarized by Apple.

Tweeblad updates itself: **Check for Updates…** in the Tweeblad menu downloads,
verifies and installs a new version, so `brew upgrade` leaves it alone. To have
Homebrew replace it anyway, quit Tweeblad and run:

```sh
brew upgrade --cask --greedy cyberdeliaAI/apps/tweeblad
```

If you already installed Tweeblad manually, quit it and move the existing app aside
before installing with Homebrew. Your agenda in
`~/Library/Application Support/app.organizer.desktop` survives upgrades and
uninstalling; no `zap` cleanup is defined.

## Install Sprokkel on macOS

```sh
brew install --cask cyberdeliaAI/apps/sprokkel
```

Homebrew verifies the SHA-256 of the archive from
[Sprokkel releases](https://github.com/cyberdeliaAI/sprokkel-releases/releases) and
installs **Sprokkel.app** in Applications. Sprokkel collects the pictures of a website
in a folder, one careful page at a time. It is a beta. It needs a Mac with Apple
Silicon and macOS 26 Tahoe or newer, and is Developer ID signed and notarized by Apple.

Sprokkel does not look for new versions by itself. Quit it before upgrading:

```sh
brew update
brew upgrade --cask cyberdeliaAI/apps/sprokkel
```

If you already installed Sprokkel manually, quit it and move the existing app aside
before installing with Homebrew. Your projects and rules in
`~/Library/Application Support/Sprokkel` survive upgrades and uninstalling, and
downloaded files stay in their own folders; no `zap` cleanup is defined.

## Install Boekblok on macOS

```sh
brew install --cask cyberdeliaAI/apps/boekblok
```

Homebrew selects the Apple Silicon or Intel disk image from
[Boekblok releases](https://github.com/cyberdeliaAI/boekblok-releases/releases), verifies
its SHA-256 and installs **Boekblok.app** in Applications. Start with Word or Markdown,
or edit an existing EPUB. Preview your book as you work and validate the exported
EPUB with the built-in EPUBCheck. Boekblok is free, requires macOS 14 Sonoma or
later and is signed with Developer ID and notarized by Apple.

From 0.2.0, Boekblok can check for updates. To upgrade with Homebrew, quit
Boekblok first and run the following commands.

```sh
brew update
brew upgrade --cask cyberdeliaAI/apps/boekblok
```

If you already installed Boekblok manually, quit it and move the existing app aside
before installing with Homebrew. Your books stay in the folders you chose. Settings,
themes and shared pages in `~/Library/Application Support/app.boekblok.desktop` survive
upgrades and uninstalling; no `zap` cleanup is defined.

## Install TabFive on macOS

[TabFive](https://tabfive.app/) is a dual-pane file manager with tabs and
keyboard shortcuts. It requires Apple silicon and macOS 12 Monterey or later.

```sh
brew install --cask cyberdeliaAI/apps/tabfive
```

Homebrew verifies the SHA-256 of the disk image from
[TabFive releases](https://github.com/cyberdeliaAI/tabfive-releases/releases)
and installs **TabFive.app** in Applications. If you already installed TabFive
manually, quit it and move the existing copy aside before installing with Homebrew.

To upgrade, quit TabFive and run the following commands.

```sh
brew update
brew upgrade --cask cyberdeliaAI/apps/tabfive
```

## Available apps

| Cask | Description | Platforms |
| --- | --- | --- |
| `ibfetch` | Selective iBroadcast downloader; desktop cask and Rust browser/CLI formula | macOS Apple Silicon/Intel; formula also Linux |
| `tagcast` | Metadata editor and album player for iBroadcast | macOS, Apple Silicon and Intel |
| `tagcast-lite` | Lightweight, read-only iBroadcast player | macOS, Apple Silicon and Intel |
| `cardwright` | Character card editor, lorebooks and AI-assisted drafting | macOS, Apple Silicon and Intel |
| `rockbox-library-manager` | Music library, artwork and tag manager for Rockbox and PodBox | macOS, Apple Silicon and Intel |
| `kladje` | Calm Markdown editor with live preview; updates itself | macOS, universal (Apple Silicon and Intel) |
| `tweeblad` | Personal agenda that works like a paper one; updates itself | macOS, universal (Apple Silicon and Intel) |
| `sprokkel` | Collects the pictures of a website in a folder (beta) | macOS 26 or newer, Apple Silicon |
| `boekblok` | Ebook editor with live preview and EPUB validation | macOS 14 or newer, Apple Silicon and Intel |
| `tabfive` | Dual-pane file manager with tabs and keyboard shortcuts | macOS 12 or later, Apple silicon |

For Windows and Linux, use the standalone downloads for
[Tagcast](https://github.com/cyberdeliaAI/tagcast/releases/latest),
[Tagcast Lite](https://github.com/cyberdeliaAI/tagcast-lite/releases/latest),
[Rockbox Library Manager](https://github.com/cyberdeliaAI/rockbox-library-manager/releases/latest) or
[Kladje](https://github.com/cyberdeliaAI/kladje/releases).

## Maintain this tap

Rockbox Library Manager is handled by its automatic release workflow. For a
retry, run **Update Homebrew tap** on `main` in the application repository;
optionally enter the current latest stable tag. An unchanged manual run still
tests installation and publishing access without creating a release or commit.
See its [publishing guide](https://github.com/cyberdeliaAI/rockbox-library-manager/blob/main/docs/native-builds.md#automatic-homebrew-publishing)
for verification, concurrent-edit protection and deploy-key rotation.

The Kladje maintainer publishes from a local Mac. The release command checks
the public DMG against its SHA-256 digest, audits the cask for both architectures,
and tests installation in a temporary Homebrew environment. It verifies the
signature, notarization and version before updating only the version and
checksum in `Casks/kladje.rb`. Pushes that change only this cask skip the
shared Actions job. To retry, use the Homebrew-only command in the private
release guide. Pull requests and manual tap checks still run as usual.

Sprokkel has one archive, for Apple Silicon. `tools/release.sh` in its own repository
makes the cask of a new version. Its installation is checked in a job of its own,
because it needs macOS 26.

### Tweeblad and Boekblok on the release Mac

After publishing the app downloads, run the matching command on a Mac with
Homebrew, Python 3.11 or newer, Apple command line tools and an authenticated
GitHub CLI. Use the actual public tag in place of the example. Run the command
from a checkout of this tap. Omit `--publish` to test without changing GitHub.

```sh
python3 -B tools/release_cask.py tweeblad v0.4.1 --publish
python3 -B tools/release_cask.py boekblok v0.2.0 --publish
```

With a copy of the script installed as `cyberdelia-homebrew`, use that command
in place of `python3 -B tools/release_cask.py`. To compare the signed build
outputs too, add `--artifacts DIRECTORY`. For Tweeblad the folder contains the
universal ZIP. For Boekblok it contains the `mac-arm64` and `mac-x64` folders.

The command checks the latest stable release, the download URLs, byte counts
and SHA-256 values. It runs Homebrew style and audit checks, verifies the
Tweeblad app and widget for both architectures or checks both Boekblok disk
images and their apps. Homebrew installs in a disposable environment on the
host Mac. The checks include Developer ID, notarization, version and Gatekeeper.
They leave installed apps and user data alone.

The only GitHub write updates the version and matching checksums in one cask.
A repeat with the same version and hashes checks the installation again and
leaves the tap unchanged. A changed recipe needs review before use. After
reviewing any definition changes, update the corresponding fingerprint in
`TEMPLATES` using the cask with the version and hash values blanked by `FIELDS`.
Run `python3 -B tools/test_release_cask.py` for the offline tests.

Pushes limited to the Tweeblad, Boekblok and Kladje casks skip shared CI.
Pull requests and manual workflow runs retain the installation checks.

### Other apps

For Tagcast, Tagcast Lite, Cardwright or a manual recovery after publishing both macOS archives:

1. Download both archives and their published checksums from that release.
   Tagcast Lite publishes the hashes together in `SHA256SUMS.txt`.
2. Verify the actual downloads with `shasum -a 256` against the companion files.
3. Update `version` and both `sha256` values in the corresponding `Casks/<token>.rb`. Keep versioned
   download URLs; never replace the hashes with `:no_check`.
4. Run `brew style Casks/*.rb` and
   `brew audit --cask --skip-style --arch all cyberdeliaAI/apps/<token>`.
5. Test installation and the app/CLI with temporary settings, then commit the
   cask update. CI checks the cask style and definition.

Each cask uses GitHub's latest stable release for `brew livecheck`, except
Kladje and Boekblok, which use their release tags. It does not
silently update its version or checksums, and it never disables Gatekeeper or
removes quarantine attributes.

Add other apps as separate files in `Casks/`, each with its own verified release
downloads. Report Cardwright issues in the
[Cardwright repository](https://github.com/cyberdeliaAI/Cardwright/issues). Report other application issues in the
[Tagcast repository](https://github.com/cyberdeliaAI/tagcast/issues), the
[Tagcast Lite repository](https://github.com/cyberdeliaAI/tagcast-lite/issues), the
[ibfetch repository](https://github.com/cyberdeliaAI/ibfetch/issues), the
[Rockbox Library Manager repository](https://github.com/cyberdeliaAI/rockbox-library-manager/issues) or the
[Kladje repository](https://github.com/cyberdeliaAI/kladje/issues).

## License

The tap definitions and documentation are MIT licensed. Applications retain
their own licenses: Tagcast, Cardwright and ibfetch are MIT licensed; Rockbox Library Manager is
GPL-2.0-only. Application licenses and bundled dependency notices are included
in their downloads.

### Maintain ibfetch

Publish and verify both Mac archives and the tagged Rust source archive before updating
`Casks/ibfetch.rb` and `Formula/ibfetch.rb`. Keep exact SHA-256 values and versioned
URLs. Run `brew style Casks/ibfetch.rb Formula/ibfetch.rb`, audit both definitions,
and test installation with temporary ibfetch settings. Update this tap after each
stable release; no automatic deploy key is configured for ibfetch.
