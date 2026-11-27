# iOS / App Store: early notes

This is not a full skill yet. It is what we learned while preparing an iOS version of a WebView game without owning a Mac or an iPhone, plus the first wall we hit. Contributions welcome.

## The first wall: paying the enrollment fee

Our first problem was not code. **The Apple Developer Program fee would not go through**, and ordinary customer service could not fix it. The only route left was a developer support ticket, and answers came back very slowly (days to weeks per reply).

What we'd do differently:

- **Start enrollment weeks before you need it.** Treat payment and identity verification as the long pole, not the build.
- Before paying, make sure the card is enabled for **international and online payments** and for the currency Apple charges; ask the bank whether they block Apple's merchant.
- Try the other path: if web enrollment fails, try the **Apple Developer app** (on iPhone/iPad) which uses the Apple ID's payment method, or vice versa. A different card is also worth a try.
- When you open a ticket, include the enrollment ID, the exact error text, the date and time of each attempt and the card type (never the card number). Keep everything in one thread; new tickets restart the queue.
- Note each contact in the release log and set a reminder to follow up, so the wait doesn't silently stretch.

## No Mac, no iPhone

- Building and signing need Xcode, which runs only on macOS. **Cloud macOS** works: Codemagic (has a free quota, supports Capacitor/Cordova) or GitHub Actions macOS runners. Signing can be automated with an App Store Connect API key (the human creates it and stores it in the CI's secret store).
- iPhone screenshots can come from the iPhone simulator in CI (the largest required size, e.g. 6.9").
- Real-device testing: TestFlight on an iPad, and invites to friends with iPhones.

## Account and declarations

- Individual enrollment is possible; the developer's legal name appears on the store.
- Identity verification may ask for an ID photo and a face scan through the Apple Developer app.
- **EU trader status** (Digital Services Act): if you earn money (including ads) you are likely a trader, and your address, phone and email become public in the EU storefront. Decide early: business address/virtual office, or skip the EU.
- Tax and banking forms are needed for paid apps or in-app purchases; a free app with ads may only need the free apps agreement (ad network tax info is separate). Check the current agreements page.

## Review rules to read first

- **4.2 Minimum functionality**: a wrapper that just shows a website is rejected. A complete offline game inside the app is fine; adding small native touches (haptics, Game Center) helps.
- **5.3 Gaming, gambling**: simulated gambling is allowed with an appropriate age rating, no real money, no real prizes. Put a review note: "Simulated casino uses in-game currency only; no real money, no purchases."
- **5.1 Privacy**: App Tracking Transparency prompt before any ad identifier use, a Privacy Manifest, correct privacy labels.
- **2.3 Metadata**: screenshots must show real gameplay.

## Countries

Start narrow. Exclude markets that need a separate game licence or rating (for example China; South Korea for some content) and those that restrict simulated gambling. Align with whatever Google Play already refused.
