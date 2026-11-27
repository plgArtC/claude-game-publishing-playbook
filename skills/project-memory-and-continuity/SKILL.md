---
name: project-memory-and-continuity
description: How an agent keeps a long game project coherent across many sessions - the start-here document, release log with version and hash table, per-platform lanes that never mix, backups (vault), handover notes, and naming rules that stop versions from being confused. Use at the start of every session on a long-running project, before any build, and whenever the user asks "where were we".
---

# Project memory and continuity

A game that ships on several stores for months will outlive any single conversation. Context gets compacted, sessions end, models change. The project only stays coherent if its memory lives **outside** the conversation, in documents the agent reads every time. This is the most important skill in the kit.

## 1. The document set

Keep these in the project's knowledge base (Claude Project docs, a `docs/` folder in the repo, or both):

| Document | Purpose | Updated |
|---|---|---|
| **START-HERE** | How to resume with zero chat history: status table per lane, unbreakable rules, folder map, IDs (no secrets), how to build each lane, how to test, what's pending | After every release |
| **UPLOAD-METHODS-AND-VERSIONS** | The exact upload procedure per store, plus the version/size/SHA-256 table for every shipped package | After every release |
| **Numbered work notes** | One note per release or task (`170-…`, `171-…`): what was asked, what changed, decisions, open items | During the task |
| **Owner decisions** | Rules the owner stated ("never change balance unasked", "no ads on PC", "demo stays on old version") | When stated |
| **Accounts and IDs** | App IDs, depot IDs, product/artifact IDs, package names, dashboard URLs. **No passwords, keys or ID numbers** | When created |

Numbering the notes gives a timeline and lets you say "see note 158" unambiguously.

## 2. Session ritual

At the start of a session, or after context was compacted:

1. Read START-HERE and the latest one or two work notes.
2. Read UPLOAD-METHODS-AND-VERSIONS before any build, signing or upload.
3. Confirm the live state if it matters (the store dashboards are the truth, docs can lag).
4. If something in the conversation summary contradicts the docs, trust the docs and the dashboards, then fix whichever is wrong.

At the end of a task: write or update the work note, update the version table, back up changed source files to the knowledge base.

## 3. Lanes never mix

- One working tree per platform and edition (`steam-full`, `steam-demo`, `epic-full`, `epic-demo`, `android`, …). Name them and list them in START-HERE.
- A change is ported to another lane only when asked, and the note says so.
- Lane-specific rules live in START-HERE ("mobile balance only on Android", "ads only on Android", "Epic hides Steam-only buttons").
- Different version streams are fine (for example Steam 3.x, Android 1.x). Write both in every status table so nobody compares the wrong numbers.

## 4. Telling versions apart

- Every shipped package has: version label, edition, lane, size in bytes, SHA-256, date, where the files are, upload status.
- Folder names carry the version and edition (`_v142`, `_demo_v142`, `EPIC_1421`). Never overwrite a folder of a different version; overwrite the same version only for a rebuild, and say so in the note.
- Hotfixes get a new component (`1.4.2.1`, `1.4.2.2`), never a reused label.
- When a demo deliberately stays on an older build, write it down, or someone will "fix" it.

## 5. Backups (the vault)

- After each major release, make a **vault**: a dated archive with the source trees of every lane, build scripts, upload scripts, store graphics, the START-HERE doc and the accounts/IDs doc. Verify by extracting it once.
- Keep it in two places (for example the working drive and a USB drive). The signing key may be copied into the vault **by the owner**; the agent copies files byte-for-byte without reading them.
- Smaller patch scripts and new source files also go into the project knowledge base after each release, so a fresh session can rebuild without the owner's disk.
- Never delete anything on the owner's disk without permission; never touch other projects' folders.

## 6. Writing for the next session

- Write notes so that someone with no chat history can continue: concrete paths, commands, IDs, what's done, what's next, who does it.
- Keep "where we left off" at the top of the active note.
- Short and factual beats long and chatty. Tables for status, bullets for steps.

## 7. Reminders

Anything date-based (review results, sale starts, festival days, Play closed-test checkpoints) becomes a scheduled reminder with enough context in its text to act without the conversation.
