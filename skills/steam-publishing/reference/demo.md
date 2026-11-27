# Steam demo

- A demo is a **separate App ID** with its own depot, builds and release checklist. Create it from the main app: *All associated packages, DLC, demos and tools* → **Add Demo**.
- It needs its own review the first time. Later demo builds do not go through review again.
- Store presentation: the usual choice is a "Download Demo" button on the main game page (no separate demo page).
- Capsules: same art as the main game, **no "DEMO" text** — Steam adds the ribbon. A text-on-capsule rejection is the most common first-review failure.
- **Notify wishlisters**: one time only, within about two weeks of the demo going live. Use it deliberately.
- Achievements are disabled for demos.
- The demo can be retired later from the technical tools.

## Designing the limits

Keep the demo the same code tree as the full game plus a small demo-only script that locks content (later levels, extra characters, some modes). Patterns that worked:

- Lock by data (indexes, lists) rather than deleting content, so the full game and demo stay in sync.
- Show locked items **in grayscale with a "Full version" hint** instead of hiding them. It sells the full game.
- Check every entry point. Sub-menus and secondary tabs often open locked modes "through the back door". Test by clicking every tile in the demo build.
- Share the save format with the full game so progress carries over after purchase.
- One-time rewards in a demo (for example "finish the tutorial for bonus currency") must be single-use: store a flag both in the save and in local storage, require visiting every page, and make replays or skipping give nothing.

## Agent checklist per demo release

1. Apply the demo patch to a fresh copy of the full tree; the patch script must be idempotent (safe to run twice).
2. Click through every menu in the demo build: locked = locked, open = works.
3. Bump the demo's version label separately from the full game if the stores require unique labels.
4. Package, hash, log. Human uploads to the **demo** app's depot. Set live on the demo app.
