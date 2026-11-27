# Closed testing and production access (new personal accounts)

Source: Play Console Help, "App testing requirements for new personal developer accounts". Re-check the numbers; Google has changed them before.

## The rule

- Personal developer accounts created after mid-November 2023 must run a **closed test with at least 12 testers who stay opted in for at least 14 consecutive days** before they can apply for production.
- What counts is being **opted in**, not daily play. But Google asks how testers engaged, and **low engagement is the second most common rejection reason** (the first is dropping below 12).
- A tester who leaves before 14 days doesn't count; if they rejoin, their 14 days start over.
- Publishing new versions to the closed track during the test is allowed and encouraged. It does not reset the counter.
- You may add more testers at any time; each new tester's clock starts on their own opt-in day.

## How to get through it without surprises

1. **Invite 20+ people**, not 12. Friends, family, players of your other versions, small Discord communities. Expect some to never opt in.
2. Send a short invite: opt-in link (they must use the Google account you added), install from Play, **keep it installed for 14 days**, play a few minutes now and then, report anything odd.
3. **Make a calendar** (the agent can create reminders):
   - Day 0: closed track live, testers invited.
   - Day 2: check the dashboard shows 12+ opted in; chase missing people.
   - Every 3–4 days: check the "at least 12 testers" item is still ticked; ship a small fix to the closed track; collect feedback.
   - Day 14: update the store icon/listing first if needed (separate review), then apply for production.
   - Day 14 + 7: check email for the decision.
4. Keep a feedback log with dates and the version that fixed each item. You will paste from it into the application.

## The application (three sections, no draft saving — fill it in one sitting)

1. **About your closed test**: how hard recruiting was (be honest; "somewhat difficult" is common), how testers engaged (devices, features they covered, session length, how it compares to expected users), summary of feedback and how you collected it.
2. **About your app**: intended audience (be specific), what makes it valuable, expected installs in the first year (realistic range).
3. **Production readiness**: what you changed because of testing (version by version), how you decided it is ready (no crashes/ANRs in vitals and pre-launch report, all reported issues fixed).

Write answers in English, concrete, with version numbers. Generic answers get rejected.

## After approval

- Production and open testing tracks unlock.
- First production release: latest closed build, release notes, countries, **staged rollout**.
- If rejected: the email says why. Keep testing, raise engagement, apply again. A rejection does not reset the tester counter.
