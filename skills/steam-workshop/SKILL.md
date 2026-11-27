---
name: steam-workshop
description: Add Steam Workshop (user-generated content via ISteamUGC) to a game, including Electron games with steamworks.js - Steamworks settings, cloud quota, legal agreement handling, visibility stages, testing on a beta branch and launch. Use for any Steam Workshop or mod-sharing task.
---

# Steam Workshop

Read `publishing-agent-rules` and `steam-publishing` first. Official reference: Steamworks "Workshop Implementation Guide".

## Steamworks settings (each needs Publish)

1. **Steam Cloud quota**: preview images count against it. A tiny default quota (a few bytes, one file) silently breaks uploads. Raise it to something real (for example hundreds of MB and ~100 files). There may be a "cloud for developers only" toggle; remember to revisit it before going public.
2. **Enable ISteamUGC file transfer.**
3. **Workshop visibility**: start with *Developers only* → then *Customers and developers* (everyone who owns the game) → finally *Public*.
4. Workshop page title, description (every language you can), branding image.
5. Item type: *Community* (players upload, everyone downloads) for mods; set tags that match your content types.

Going **Public** requires title, description, branding image and **at least one public item**. Ship a good example item yourself.

## The legal agreement

An item stays hidden until its author accepts the Steam Workshop Legal Agreement. The game should:

- show a link to the agreement next to its "Publish" button;
- if create/update returns `needsToAcceptAgreement`, tell the player and open the item page (`steam://url/CommunityFilePage/<id>`) after publishing.

## Electron with steamworks.js

- The native `.node` module must live **outside the asar** (for example `resources/steamworks/`).
- Put `steam_api64.dll` next to the `.node` file **and** next to the executable.
- Some PCs lack the Visual C++ runtime, so the module fails to load. Make the game start anyway and show "can't connect to Steam" inside the Workshop panel. Tick the Visual C++ 2015–2022 x64 redistributable under Installation → Redistributables if players report it.
- Hide Workshop buttons in non-Steam builds (Epic, mobile) and keep file import/export working there.

## Rollout order that worked

1. Settings above, published.
2. Upload the build to a **beta branch**, not default.
3. Owner tests on the beta branch: open mods → share to Workshop → subscribe on the Workshop page → apply in game.
4. Agent makes an example mod, a before/after GIF, translations, Workshop page text and an announcement.
5. Visibility to *Customers and developers*, publish the example item, then *Public*.
6. Build to default, publish the announcement, tick "Steam Workshop" in the store's supported features.
