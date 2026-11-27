---
name: release-packaging
description: Versioning, per-platform code lanes, idempotent patch scripts, packaging (Electron asar or similar), splitting large files, SHA-256 verification and the release log for a multi-store game. Use before building or handing over any release package.
---

# Release packaging

## 1. Lanes: one tree per platform

Keep separate working trees (or build targets) per platform and edition, for example: `steam-full`, `steam-demo`, `epic-full`, `epic-demo`, `android`.

- A change is applied to each lane deliberately, never "it's the same code anyway".
- Store-specific text (links, "Steam" wording, achievements, overlay hints) is swapped by a small script that turns one lane into another, so Epic never shows a Steam link and vice versa.
- Platform-only features stay in their lane (mobile-only balance, ads only where the owner wants ads).

## 2. Patch scripts, not hand edits

- Each feature is an install script that patches a tree (adds files, registers them in the loader, edits a few lines).
- **Idempotent**: running it twice must not double-apply. Use marker comments (`/* FEATURE_X */`) and skip if present.
- Fixed install order, written down (for example: core feature → intro → side menus → demo locks).
- Back up every script and its source files somewhere durable (a project knowledge base or repo) after each release.

## 3. Versions

- The version usually lives in more than one place (an `APP_VER` constant, `package.json`, `build.gradle`'s `versionCode`/`versionName`). Bump all of them.
- **Labels must be unique per upload** on Epic (BuildVersion) and versionCode must increase on Google Play. Steam needs changed bytes.
- Hotfix numbering: add a fourth component (`1.4.2.1`) rather than reusing a label.

## 4. Packing and handing over

1. Pack (for Electron: `asar pack <tree> app.asar`).
2. Compute size and SHA-256 and write them into the release log.
3. If the file is too large for the transfer channel, split it into N parts and ship a small join script (`templates/windows/join_and_verify.bat`) that concatenates the parts, checks SHA-256 and only then installs. The human runs it.
4. After writing to the human's disk, **verify the SHA-256 there**, not only where you built it.
5. Upload scripts (SteamCMD, BuildPatchTool, jarsigner) are derived from the previous release's script by replacing only file names, sizes, hashes and version labels.

## 5. Test before shipping

- Load the packed build, not the source tree.
- Click through every menu that changed, in every edition (full and demo), in every orientation/layout you support.
- Screenshot the important screens and show them to the human.
- For demos: confirm every locked item is locked, including back-door paths through sub-menus.

## 6. Release log

After each release update the log (`templates/release-log-template.md`): status table per platform, what changed, package sizes and hashes, where files are, what is waiting on the human, next steps. The agent reads it before every build or "where were we" question.
