# Steam store page

Official docs win over everything here: partner.steamgames.com/doc/store

## Where things live

- **Edit Store Page** tabs: Basic Info (genres, features, languages, links, tags), Description (short description + About This Game), Graphical Assets (capsules, screenshots, library art), Trailers, Localization, Publish.
- **Tag Wizard**: from Basic Info. It has its own Publish step, separate from the store page.
- **Publish tab**: compare → Prepare for Publishing → Publish. A red banner at the top means unpublished changes exist.
- The game's name cannot change after the first review.

## Tags

- Up to 20 count. The **first 5 describe the game** (shown on capsule hover) — put the most specific ones first. Generic tags (Indie, Casual, Singleplayer, Action) do not belong in the top 5.
- Method: look at the 5–10 most similar games' top tags; tags shared by most of them are mandatory. Then reorder until "Similarly tagged games" shows those games.
- Re-run the wizard every 2–3 months; player-applied tags shift the weights.
- Never tag what the game doesn't have. A wrong tag brings the wrong audience and bad reviews.
- A wrong tag can be removed in the wizard, or on the store page via the tag "+" → flag.

## Text

- **Short description**: a few hundred characters of plain text, no line breaks, nothing time-bound ("Out now!"). Lead with what makes the game different, then the genre.
- **About This Game**: bold headers, short paragraphs, a visual next to each feature. No links, no QR codes, nothing that imitates Steam UI (fake buy buttons, prices), no ads for other games. Quotes and awards belong in the separate Accolades area.
- BBCode: `[h2]`, `[p]`, `[b]`, `[list][*]…[/list]`, and images as `[img src="{STEAM_APP_IMAGE}/extras/<group_name>"][/img]` (group name without extension).
- Per-language text is stored in fields named like `app[content][about][<language>]` and `app[content][short_description][<language>]`. When the visual editor does not save a language switch, filling those fields directly and pressing Save works.
- Describe only what exists today. No roadmap promises on the store page.

## Images in the description

- Accepted: PNG, JPG, GIF (Steam converts GIF to video itself). In our experience the description uploader rejected MP4 and animated WebP even though docs mention video; **GIF worked**.
- Recommended width 1170 px; < 5 MB per file; loops ≤ 12 s; keep the page total modest.
- **File name language suffix decides the language**: `loop_arena_english.gif` → English. Without a suffix the dashboard may assign your *interface* language, and only visitors of that language will see it.
- After choosing files there is a separate **Upload** button. Selecting without uploading leaves a broken image on the live page. Always open the live page and look.

## Capsules and library art (sizes valid since Aug 2024)

| Asset | Size |
|---|---|
| Header capsule | 920×430 |
| Small capsule | 462×174 (logo should nearly fill it) |
| Main capsule | 1232×706 |
| Vertical capsule | 748×896 |
| Page background (optional) | 1438×810 |
| Library capsule | 600×900 |
| Library header | 920×430 |
| Library hero | 3840×1240, **no text**, safe area 860×380 centred |
| Library logo | transparent PNG, 1280 wide and/or 720 tall |
| Event cover / header | 800×450 / 1920×622 |

**Capsule content rule**: game art + game name (+ official subtitle) only. No scores, awards, "% off", "New!", update banners. Violations reduce visibility and block seasonal sale features. A demo capsule must not add the word "Demo" — Steam adds its own ribbon. Temporary text (for example "Major Update") is allowed only via **Artwork Override**, for up to a month, translated into every supported language.

## Screenshots

- At least 5 (8–10 recommended), 1920×1080 or larger, 16:9, **gameplay only** (no concept art, no marketing text).
- Mark at least 4 as suitable for all ages, or they won't appear in front-page previews.
- The first 3 are what curators see in Curator Connect. Put the strongest first.
- Language-specific screenshots: suffix the file name (`shot_turkish.jpg`) and drop it on the existing screenshot.
- New uploads are appended at the end; drag to reorder (automation of the reorder may not stick — ask the human).

## Trailers

1920×1080, 30/60 fps, H.264 + AAC, high bitrate. The first trailer should be gameplay and work with sound off; viewers decide in under 10 seconds.

## Languages

Only tick languages that are really in the game (Interface / Subtitles / Full Audio separately). Each real language widens search visibility.
