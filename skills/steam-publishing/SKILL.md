---
name: steam-publishing
description: Ship and maintain a game on Steam with Steamworks - SteamPipe build uploads, setting builds live, store page edits, demos, events and announcements, discounts and festivals, keys and Curator Connect. Use for any Steam or Steamworks task.
---

# Steam publishing

Read `publishing-agent-rules` first. Then open only the reference file you need:

| Task | Reference |
|---|---|
| Upload a build, set it live, fix "Steam ignores my update" | `reference/steampipe-builds.md` |
| Store page text, tags, capsules, screenshots, GIFs, languages | `reference/store-page.md` |
| A free demo as a separate app | `reference/demo.md` |
| Events, announcements, discounts, seasonal sales, themed festivals | `reference/sales-events-festivals.md` |
| Keys, press and creators, Curator Connect, review rules | `reference/keys-curators-outreach.md` |

## Ten facts that prevent most Steam trouble

1. **A new BuildID only appears when the uploaded bytes change.** Same bytes = same manifest = Steam hands back the old build. Always repack, and drop a timestamped `BUILD_INFO.txt` into the build for safety.
2. **`SetLive` cannot target `default`.** Upload to a `beta` branch (or none), then promote in Steamworks → SteamPipe → Builds → choose `default` → Preview → Set build live now.
3. **Never "merge" with an old build** unless you know every depot in it still exists. Merging with a build that references a deleted depot quietly keeps the dead depot alive. Check the preview: it must list only the depots you expect.
4. **Build list times are Pacific time.** Convert before deciding which build is "yesterday's".
5. **Nothing in Steamworks settings is live until Publish.** Installation, cloud, store page and tag wizard each have their own publish step.
6. **Changing the executable (new engine, renamed exe) means updating Launch Options**, or the game will not start for anyone.
7. **Account security changes (new password, Steam Guard reset) block live build management for a few days.** Check before release day.
8. **Store page changes after launch go live immediately on publish, with no review.** That cuts both ways: check the live page every time.
9. **Discounts have a cooldown** (about 30 days between discounts, seasonal sales excepted) and **a price increase locks discounts for 30 days.** Plan themed festivals first, weekly deals second.
10. **Keys: never ask for a review in exchange for a key**, and remember key-activated reviews do not count toward the review score.

## Typical release flow (full game + demo)

1. Bump the version in every place the game reads it (see `release-packaging`).
2. Build both trees, repack, verify hashes, write the release log entry.
3. Human runs the upload (GUI uploader or `steamcmd +run_app_build`). Read the last log line: `Successfully finished AppID … build (BuildID …)` with a **new** number.
4. Set the build live on `default` (approval gate). Repeat for the demo app.
5. Optional: post a small update or patch notes event linked to the build.
6. Open the store page and the client library entry; confirm the new version and that store media still load.

## Things that are not bugs

- **Trading cards "not eligible"**: Valve only enables community items after a game passes an undisclosed engagement metric (sales, playtime, active players). There is no application. Age of the game does not matter.
- **Next Fest**: released games cannot join.
- **Steam Overlay missing in Electron or web-tech games**: common; not a Steamworks setting.
