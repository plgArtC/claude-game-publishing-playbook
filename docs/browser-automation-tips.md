# Browser automation tips for store dashboards

Practical tricks for an agent that drives Steamworks, the Epic Developer Portal and Play Console in the owner's logged-in browser.

## General

- Work in a new tab; don't hijack the owner's open tabs.
- Screenshot after every step that changes something. Zoom into small UI before clicking.
- Prefer element references from an accessibility/DOM query over raw coordinates.
- Never trigger native `alert/confirm` dialogs; they freeze automation. Avoid destructive buttons unless approved.
- Your own safety layer may refuse some clicks (publish, make active, submit). That's fine: tell the owner exactly which button to press and continue.
- File inputs: many automation tools only attach files from a specific local folder. Stage files there first.

## React forms (Steam events, some Epic pages)

Setting `.value` directly doesn't update React state. Use the prototype setter and fire events:

```js
function setReactValue(el, v) {
  const proto = el.tagName === 'TEXTAREA' ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype;
  Object.getOwnPropertyDescriptor(proto, 'value').set.call(el, v);
  el.dispatchEvent(new Event('input', { bubbles: true }));
  el.dispatchEvent(new Event('change', { bubbles: true }));
}
```

## Drag-and-drop only uploaders (Steam screenshots)

Build a `DataTransfer` with your `File` objects and dispatch `dragenter`, `dragover` and `drop` on the drop zone. Reordering by synthetic drag often doesn't persist; ask the owner to drag.

## Large file uploads with a size-limited tool (Play Console AAB)

1. Split the signed file into chunks under the tool's limit (for example 9 MB).
2. Inject a hidden input that collects chunks:
   ```js
   const pin = Object.assign(document.createElement('input'), { type: 'file', id: '__pin', multiple: true, hidden: true });
   window.__parts = [];
   pin.addEventListener('change', () => { for (const f of pin.files) window.__parts.push(f); });
   document.body.appendChild(pin);
   ```
3. Attach each chunk to `#__pin` with the tool's file-upload command, in order.
4. Reassemble and verify:
   ```js
   const blob = new Blob(window.__parts.sort((a,b)=>a.name.localeCompare(b.name, undefined, {numeric:true})));
   const hash = [...new Uint8Array(await crypto.subtle.digest('SHA-256', await blob.arrayBuffer()))]
     .map(b => b.toString(16).padStart(2, '0')).join('');
   // compare with the SHA-256 of the signed file
   ```
5. Hand it to the page's real input:
   ```js
   const file = new File([blob], 'game-release.aab', { type: 'application/octet-stream' });
   const dt = new DataTransfer(); dt.items.add(file);
   const input = document.querySelector('input[type=file][accept*=".aab"]');
   input.files = dt.files; input.dispatchEvent(new Event('change', { bubbles: true }));
   ```
6. Optional: store the blob in IndexedDB so a page reload doesn't lose it.

## Hidden per-language fields (Steam store page)

The description editor keeps per-language content in hidden form fields. When switching languages in the visual editor doesn't save, write into the hidden field for that language and press Save.

## Verifying publishes

After any publish, load the public page (logged out view if possible), check text, images and language variants. A dashboard "saved" message is not proof.

## Time zones

Read timestamps with their zone. Steamworks build lists: Pacific. Sale start/end: fixed Pacific times. Epic: usually the viewer's local time. Write the owner's local time next to every date you report.
