---
name: google-play-publishing
description: Ship an Android game on Google Play - building and signing an AAB, uploading through Play Console, the closed test requirement for new personal accounts (12 testers, 14 days), production access application, data safety, content rating, ads declaration, target audience, staged rollout. Use for any Google Play or Play Console task.
---

# Google Play publishing

Read `publishing-agent-rules` first. Open `reference/closed-testing-and-production.md` when a new personal account needs production access, and `reference/declarations.md` for the policy forms.

## Signing: the human holds the key

- Use **Play App Signing**. You sign with an **upload key**; Google re-signs. A lost upload key can be reset through Play support; a lost app signing key cannot.
- The keystore and its password stay with the human. The agent produces an **unsigned** AAB plus a small script that calls `jarsigner` (or `apksigner`) and asks for the password interactively. The human runs it.
- Never read the keystore or password file, even to "check the alias".

## Building

- Any toolchain works (Gradle/Android Studio, Capacitor, or a minimal aapt2 + bundletool pipeline for a WebView game). Requirements to watch: current **targetSdk** demanded by Play, increasing **versionCode** every upload, a human-readable **versionName**.
- **Diff the merged manifest every release.** Libraries silently add permissions (for example `com.google.android.gms.permission.AD_ID`, `INTERNET`). Every permission must match what you declared in Data safety and Ads. Remove unwanted ones with `tools:node="remove"`.
- For an offline WebView game: serve files from inside the APK (for example via `WebViewAssetLoader` on `https://appassets.androidplatform.net/`), bundle fonts locally so the game makes no network requests, handle the back button, pause audio and save on background.
- Produce a phone-test APK alongside the AAB for quick sideload checks.

## Uploading through Play Console

1. Testing or Production track → Create new release → upload the signed AAB.
2. Release name like `12 (1.4.2)`; release notes in each language you support.
3. Save → Review release → fix any errors/warnings → **Send for review** (approval gate). Managed publishing, if on, holds the release until you press publish.
4. Production: use a **staged rollout** (for example 20% → 50% → 100% while watching Android vitals).

Browser-automation tip: if your tool can only attach files up to a small size, split the AAB into chunks, attach each chunk to a hidden `<input type=file>` you inject, reassemble them into a `Blob` in the page, check its SHA-256 with `crypto.subtle.digest` against the signed file's hash, then place it into Play's own file input with a `DataTransfer` and dispatch `change`. Details in `docs/browser-automation-tips.md`.

## Store listing

- Icon 512×512, feature graphic 1024×500, phone screenshots from the real build.
- Changing the icon or listing triggers its own review; do it before, not during, critical submissions.
- Translations of title, short and full description can be added per language.

## Regions

Some countries' rating boards refuse certain content (simulated gambling is a common one). Exclude those countries rather than risk removal.
