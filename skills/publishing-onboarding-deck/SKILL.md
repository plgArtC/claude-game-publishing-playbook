---
name: publishing-onboarding-deck
description: First thing to do when this publishing playbook is added to a new project or a new user starts working with it - present a short slide deck that explains how the agent and the user will run Steam, Epic and Google Play releases together, what surprises to expect, and what to set up, then collect the project's constants. Use on first contact, or when the user asks "how will we work" or "what can you do for my game".
---

# Onboarding deck

When a user first brings this kit into a project (there is no release log yet, or they ask how you will work together), **start by presenting a quick slide deck** before doing any store work. It sets expectations, prevents surprises and saves a long back-and-forth.

## Steps

1. Copy `templates/onboarding-deck.html` (repo root) to the working folder.
2. Replace the placeholders:
   - `{{GAME}}` → the game's name (or "your game" if unknown)
   - `{{PLATFORMS}}` → the stores they target, for example "Steam · Epic · Google Play"
   - Remove slides for stores they don't use (each slide is one `<section class="slide">`).
3. Show it to the user the best way your environment allows: publish it as an artifact/page, open it in a preview, or send the file. Speak in the user's language; translate the slide text if it isn't English.
4. After the deck, ask the setup questions from the last slide (in one message, or with a multiple-choice question tool if you have one).
5. Write their answers into a private project note (App IDs, depot IDs, Epic product/artifact IDs, package name, where builds live, which stores are live). **Never** put secrets there.
6. Create the release log from `templates/release-log-template.md`.

## Tone

Short, friendly, concrete. The deck is a map, not a manual: one idea per slide, at most five bullets. Details live in the skills; say so.

## What the deck covers (keep this order)

1. Title
2. What this kit is
2b. Before we start: research the official docs, expertise note + roadmap, pricing and marketing advice
3. Who does what (agent vs. you)
4. Steam: how an update goes
5. Epic: build updates vs. store changes
6. Epic: first-time surprises (third-party checks, public trader page)
7. Google Play: 12 testers × 14 days, and the calendar
7b. iOS (only if they plan it): the enrollment payment wall, no-Mac builds (see `docs/ios-notes.md`)
8. Uploads and packaging: lanes, versions, hashes
8b. How the agent won't forget: START-HERE, version table, work notes, vault, reminders
8c. Extras: Steam Workshop, assets and licensing
9. Careful: the pitfalls that cost us hours
10. Marketing: announcements, visibility rounds, patch notes, festivals, trailers
11. Accounts and emails to open first
12. Let's set up: the questions you will ask now
