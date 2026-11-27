# Events, discounts and festivals

## Events and announcements

- Create from the community events tool (Post/Manage Events & Announcements). Pick the right type: Major Update, Regular/Small Update, Patch Notes, Game Sale, Steam Awards nomination request, etc. The type decides where it is shown.
- Art: cover **800×450**, header **1920×622**. If the art contains text, make one per language. Upload files whose names end in `_<language>` (for example `cover_turkish.png`) and the language is assigned automatically.
- Write every supported language you can; untranslated languages fall back to English.
- **Link an update event to its build** so it also shows on the player's download screen.
- Schedule visibility: a sale event can become visible a few days before the sale starts and stay through its end.
- Don't post one "Major Update" after another; save major posts and **Update Visibility Rounds** for real milestones. A visibility round needs an announcement from the last 30 days and runs until a time or impression limit.

### Automation note
The event editor is a React app. Setting `input.value` directly does not stick. Use the native value setter and dispatch `input` and `change` events:

```js
const set = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set; // or HTMLTextAreaElement
set.call(el, 'New title');
el.dispatchEvent(new Event('input', { bubbles: true }));
el.dispatchEvent(new Event('change', { bubbles: true }));
```

Always open an existing draft by its edit URL with the event ID. Opening the editor without an ID creates a new empty draft.

## Discounts

- Discount dashboard: Steamworks → Marketing & Visibility → Discounts.
- **Cooldown**: roughly 30 days between discounts. The four big seasonal sales are exempt; themed festivals are **not**.
- **Price increase** in any currency locks discounts for 30 days and can make you ineligible for the next seasonal sale. Don't touch prices while a sale is planned.
- Only one discount at a time. If a weekly deal already covers a festival's dates, the festival row will show a conflict; the game still appears discounted during the festival, which is fine.
- Discounts of about 20% or more trigger wishlist emails (re-check the current threshold in the docs). Step discounts up gradually (for example 40% → 50% → 60%) and keep the deepest for seasonal sales.
- For each discount, schedule two reminders: "announcement goes visible tonight" and "did the sale start correctly".

## Themed festivals (Steam-run)

- Listed under "Upcoming Steam Events" in Steamworks. Eligibility is decided by your store tags; if you think you fit but aren't invited, you can ask and may receive an invitation.
- Registration asks whether you plan a discount and whether you want to be included.
- To be eligible for the festival trailer you need at least one public trailer on the store page.
- **Plan festivals first.** A weekly deal that ends less than 30 days before a festival forces you to join that festival without a discount. Rule that worked: fix festival dates, then put weekly deals either inside the festival window or at least 30 days away from it.
- Next Fest is only for unreleased games.
- Third-party online festivals (curated showcases) often have their own rules, for example excluding games made with AI. Read them before applying.

## Steam Awards nominations

In the nomination period, players can nominate a game in categories. A developer can only publish an event of the "nomination request" type asking players to consider it, and the developer's own account may nominate too. Check category eligibility rules (some require a release in the current year; "Labor of Love" fits older games that keep getting updates).
