# Play Console declarations (App content)

Answer every form so it matches the **actual binary**. Inconsistencies found later are a removal reason.

## Privacy policy
Required for every app. A free page is fine (Google Sites, GitHub Pages). It must stay reachable. Template for an offline game: `templates/privacy-policy-template.md`.

## App access
If nothing needs a login: "All functionality is available without special access."

## Ads
Declare honestly whether the app contains ads. If you later add an ad SDK, update this, Data safety and the manifest (`AD_ID`) in the same release.

## Content rating (IARC questionnaire)
- Category: Game.
- Violence: fantasy violence against non-realistic creatures, no blood or gore → say exactly that.
- **Simulated gambling** (slots, poker, card games with in-game currency): **yes**. Real money wagering: no. Real-world prizes: no. In-game currency purchasable with real money: answer truthfully.
- Random rewards (chests, wheels): disclose; say whether they can be bought with real money.
- Expect a higher age rating with simulated gambling (often 12–18 depending on region).

## Target audience and content
With simulated gambling, choose **18+** and answer "No" to "could appeal to children" unless it really does. Avoid childish mascots in store art if the target is adult.

## Data safety
For an offline game with no SDKs: "No data collected, no data shared". Only valid if the build really makes no network calls and contains no analytics or crash-reporting SDKs. If an "update check" uses the network but sends no personal data, keep it that way and document it.

## Government apps, financial features, health
Usually "No" for games; read each question.

## Release notes
Keep a short line per language. Players read them in the Play Store's "What's new".
