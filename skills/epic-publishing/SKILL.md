---
name: epic-publishing
description: Publish and update a game on the Epic Games Store through the Epic Developer Portal - onboarding requirements, BuildPatchTool uploads, artifacts and binaries, Make active, Live updates, offers, store pages, review via Stage, regions and ratings. Use for any Epic Games Store task.
---

# Epic Games Store publishing

Read `publishing-agent-rules` first. Epic's portal has more moving parts than Steam and a stricter review loop. The key idea: **binaries** and **store content** travel on different roads.

## Map of the portal

- **Organization → Product** (one product per game). Inside: Epic Games Store section with Store settings, Pages (product home, demo page), Offers (base game, demo, add-ons), Artifacts and binaries, Release management.
- **Sandboxes**: Dev → Stage → Live. You edit in Dev, push to Stage, submit for review, then push to Live.
- **Artifacts**: one per thing you ship (full game, demo). Each artifact receives uploaded **binaries** (builds).

## Before the first submission (human-heavy)

These must be complete or "Submit for review" stays disabled:

1. **Payout information** (bank details, done in Epic's payout/HR system; can take a couple of weeks to verify).
2. **Trader details** for the EU Digital Services Act: individual or company, identity verification, address, phone, **contact email**. ⚠️ This becomes **public** on the store page. Use a business email, not a personal one.
3. **Tax form** (for non-US developers typically W-8BEN with the treaty article for royalties). Without it the maximum withholding applies. The human fills it; consult a local accountant for your own situation.
4. **Age ratings** via IARC questionnaire inside the portal; answer honestly (simulated gambling, violence etc.). Some regions refuse certain content (for example South Korea's GRAC can refuse simulated gambling) → remove that region.
5. Store settings: logo, icon, short description, genres/features, languages, legal footer, system requirements, regions.
6. Product home page (about text blocks, media carousel), offers with price and dates.
7. **Content notes** (release notes) with a version; a new version is expected when the artifact changes.

**The vendor portal surprise.** After the store submission fee is paid, Epic onboards you as a *vendor* through a third-party vendor-management system. You get emails from that system's domain, not from epicgames.com, asking you to create an account and complete business info, tax details, payment details, a short intake form, compliance questions and the tax form upload. Things we learned:

- The emails are legitimate, but check the headers anyway (SPF/DKIM/DMARC pass for the sender domain, buttons point to the vendor portal's own domain) before anyone logs in.
- **Payment details cannot be edited after you submit them.** Double-check the bank fields with the human before they press submit.
- SMS 2FA codes may not arrive in some countries; an authenticator app works.
- Approval took about 10 business days after the last document. Only then did "Submit for review" become available.
- The agent can explain every field and fill non-sensitive text, but the human types bank, ID and tax numbers.

## Uploading a build with BuildPatchTool (BPT)

Template: `templates/epic/upload_epic.bat`. The human runs it and enters the client secret (via environment variable or prompt). Key arguments:

```
BuildPatchTool.exe -mode=UploadBinary -OrganizationId=<ORG> -ProductId=<PRODUCT> -ArtifactId=<ARTIFACT>
  -ClientId=<CLIENT_ID> -ClientSecretEnvVar=BPT_SECRET
  -BuildRoot="<folder with the game>" -CloudDir="<cache folder>"
  -BuildVersion="<UNIQUE label, e.g. 1.4.2-win64-full>" -AppLaunch="<Game>.exe" -AppArgs=""
```

- **BuildVersion must be unique for every upload of an artifact.** Reusing a label fails with "Build already exists". Bump it even for a hotfix (`1.4.2.1-win64-full`). Full game and demo need different labels.
- The secret is created in the portal (BPT credentials). The agent never sees it.

## After the upload

1. Artifacts and binaries → the artifact → the new binary → **Make active** → platform **Windows** → Save → confirm "Yes, update" (approval gate).
2. Release management → **Live update** for that artifact → choose the binary → change type (Minor / Bugfix) → **Publish live updates**. For binary-only updates of an already-approved product this has, in our experience, not required a new review.
3. Check the Epic launcher shows the new version (it can take a while).

## Store content changes (pages, offers, settings)

Edit in Dev → **Push to Stage** (select only what changed) → **Submit for review** → wait → when everything shows "Ready for live" → **Push to Live** (select items). While a submission is in review, **Stage is locked**; don't plan other content changes until it clears. Schedule a reminder to check review status.

Offer dates: discovery/wishlist can open immediately while purchase opens at a set date. To change a date: Offers → Dates (in Dev) → Stage → review if needed → Live.

## Lessons

- The public store slug is not always your product name; copy the real URL from the live page before sharing it.
- Image uploads during browser automation may require the file to be in a specific uploads folder of the automation tool.
- Some clicks may be blocked by the agent's own safety layer (Make active, Submit). Ask the human to click; continue the rest.
- Sales and payout reports live under the product's payouts/reports area; revenue appears net of refunds.
- Epic discounts are set per offer with their own calendar; coordinate with Steam sales so both stores don't fight for attention.
