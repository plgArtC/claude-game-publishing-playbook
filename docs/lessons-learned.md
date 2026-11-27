# Lessons learned

Each of these cost real hours. Problem → cause → fix.

## Steam

**"Steam won't take my update."** We spent most of a night on this. Steam returns the existing BuildID when the uploaded bytes are identical. On top of that, every release had been *merged* with an old build that referenced a depot which no longer existed. → Repack for real, add a timestamped file, never merge with old builds, check that the Set Live preview shows only the expected depot.

**"Yesterday's build."** Steamworks build lists show Pacific time. A build uploaded after midnight local time looked like the previous day's. → Always convert.

**Password in a screenshot.** The GUI uploader had "show password" ticked. → Untick it before any screenshot; rotate the password if it ever shows.

**Broken image on the live store page.** A GIF was selected in the description editor but the separate Upload button was never pressed. The page showed a broken image for days. → After every media change, open the live page and look.

**Description image only visible in one language.** Files without a `_english` (or other) suffix were assigned the dashboard's interface language. → Name files with the language suffix.

**Demo capsule rejected.** It had text on it. → Capsules carry only the game name and art; Steam adds the "Demo" ribbon.

**Festival without a discount.** A weekly deal ended 21 days before a themed festival; the 30-day cooldown meant joining the festival without a discount. → Place festivals first, weekly deals after.

**Seasonal sale ineligible.** A price had been raised in one currency within 30 days. → Don't touch prices while sales are planned.

**Event editor saving nothing.** The editor is React; setting `.value` doesn't register. → Native value setter + `input`/`change` events. And opening the editor without an event ID creates a new empty draft.

## Epic

**"Build already exists."** The BuildVersion label was reused for a hotfix. → Unique label for every upload, separate labels for full and demo.

**Stage locked for days.** Store content was submitted; while in review nothing else could be staged. → Batch store changes; schedule a daily review check.

**Personal email shown to strangers.** The EU trader profile on the public store page carried the developer's personal address; an automated marketing pitch arrived there. → Use a business address in trader details from day one.

**Wrong store link shared.** The public slug was not the product name. → Copy the URL from the live page.

**Vendor onboarding stalled.** SMS 2FA codes from the vendor portal never arrived. → Switch to an authenticator app. Payment details are locked once submitted, so check them twice.

## Google Play

**Closed test math.** Testers who leave restart their 14 days; the "12 testers" tick can disappear silently. → Invite 20+, check the dashboard every few days, keep shipping fixes to the closed track.

**Permission creep.** A library added an advertising ID permission that contradicted the Data safety form. → Diff the merged manifest every release.

**Large file upload through automation.** The browser automation tool limited file size. → Chunked upload into a hidden input, reassemble as a Blob, verify SHA-256, hand it to Play's input (see `browser-automation-tips.md`).

## iOS

**Couldn't pay the enrollment fee.** Customer service couldn't help; developer support replied very slowly. → Start weeks early, prepare the card for international online payments, try both web and app enrollment, keep one ticket thread with full details. See `ios-notes.md`.

## Working with an agent

**Context loss between sessions.** Long projects outlive a single conversation. → Keep a release log and a "how we upload" document in the project; the agent reads them before every build. Back up patch scripts after each release.

**Looping on a stuck step.** Retrying the same failing click burns money. → Two tries, then note it, skip it, tell the human.

**Unclear "done".** → Screenshot after each step; verify on the live store.

**Approval fatigue.** → Agree once which actions always need a "yes" and which are covered by standing permission (for example "publish store page edits after I've seen them").
