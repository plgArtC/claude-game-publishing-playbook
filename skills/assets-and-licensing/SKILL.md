---
name: assets-and-licensing
description: Using art, audio, fonts, code libraries and AI-generated material in a commercial game safely - asset inventory with provenance, license checks, AI content disclosure on stores, store media rules. Use before adding any third-party or AI-made asset and before filling store content questionnaires.
---

# Assets and licensing

Not legal advice. When money or a dispute is involved, ask a lawyer.

## 1. Keep an asset inventory from day one

One table (sheet or markdown) with a row per asset or pack:

| Asset | Where used | Source (URL / store / tool) | License | Proof (receipt, license file, prompt log) | Attribution needed? |
|---|---|---|---|---|---|

- Purchased packs: keep the receipt and the license text as it was on the day of purchase.
- Free assets: record the exact license (CC0, CC-BY 4.0, OFL, MIT…) and the page it came from. CC-BY needs credit; NC ("non-commercial") licenses **cannot** be used in a paid game.
- Fonts: OFL fonts can be bundled; many "free for personal use" fonts cannot ship in a commercial game.
- Code libraries: note the license; GPL code inside a closed game is a problem, MIT/BSD/Apache are usually fine with attribution.
- Music and SFX: check whether the license covers streaming and trailers too, not just in-game use.

This inventory is what you show a store, a publisher or a lawyer if anyone asks where something came from. A short "IP provenance" document summarising who made what (you, contractors, AI tools, licensed packs) is worth writing once.

## 2. AI-generated content

- **Steam** asks in its content survey whether the game uses AI-generated content (pre-generated and/or live-generated) and shows your disclosure on the store page. Answer accurately and describe how AI was used and what guardrails exist.
- Be consistent everywhere (store pages, press emails, other stores). Inconsistency looks worse than the AI use itself.
- Some festivals and showcases exclude AI-assisted games; check before applying.
- Don't generate art "in the style of" a specific living artist or recreate known characters, logos or brand assets.

## 3. Store media

- Screenshots and trailers must show the actual game. Concept art and marketing text don't belong in screenshot slots.
- Capsules: game name and art only (see `steam-publishing`).
- Don't use other games' names, logos or footage in your store page or ads.
- If the game contains simulated gambling, keep casino imagery out of offer images where an age-rating rule would be violated (for example low-age-rated store tiles).

## 4. Agent rules for assets

- Never pull images of real people or brands from the web into game or store art.
- Record every asset the agent creates or downloads in the inventory in the same task.
- Prefer generating original assets or using clearly licensed packs the owner bought.
