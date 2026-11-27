# Upload methods and versions

> The agent reads this before every build, signing, upload or "where were we" question, and updates it after every release.

## 0. Where are we? (date: YYYY-MM-DD)

| Platform | Edition | Version | Status |
|---|---|---|---|
| Steam | Full | x.y.z | Live / waiting for upload / waiting for set-live |
| Steam | Demo | x.y.z | |
| Epic | Full | x.y.z | Live / binary uploaded / in review |
| Epic | Demo | x.y.z | |
| Google Play | — | x.y.z (code N) | Production / closed test / waiting for signature |

**Last done:**
-

**Waiting on the owner:**
-

**Next:**
1.

## 1. Unbreakable rules
- Secrets (keystore, password notes, API secrets) are never opened by the agent.
- The owner types passwords and secrets, signs Android builds, approves every publish/submit/send.
- Lanes never mix: <list lanes>.
- <owner decisions, e.g. "no ads on PC", "demo stays on version X">

## 2. Steam
- Trees: <full tree path>, <demo tree path>
- Version lives in: <file + constant>, <package.json>
- Package: <command> → split into <N> MB parts → join script → output folder `<path>\_vX` / `_demo_vX`
- Upload: owner runs the join script, then SteamPipe (app <APP_ID>, depot <DEPOT_ID>, no merge)
- Set live: Steamworks → SteamPipe → Builds → default

## 3. Epic
- Trees: <paths> (derived from Steam with <script>)
- Upload: owner runs `<upload script>`, enters BPT secret
- Make active (Windows) → Live update (Minor/Bugfix) → publish
- Store changes: Dev → Stage → review → Live

## 4. Google Play
- Tree: <path>; version: versionCode / versionName in <file>
- Build: <command> → unsigned AAB + test APK → owner signs with <script>
- Upload: Play Console → track → new release → notes (languages) → review → send (owner approval)

## 5. Version history

| Platform | Version | Edition | File | Size (bytes) | SHA-256 | Date | Status |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

## 6. Related notes
- <numbered work notes>
