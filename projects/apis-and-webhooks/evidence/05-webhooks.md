# Webhooks (19 Dec 2026)

A webhook flips the direction: instead of you asking HubSpot, HubSpot POSTs JSON to a URL you give it when something changes. No polling.

## How it works now
- Legacy/private apps are gone on this account; webhooks live in a **project-based app** built with the HubSpot CLI.
- `hs account auth` (dummy portal only) → `hs project create` → App → Static Auth → Webhook component only.
- Project: `gtm-webhooks/` in this repo. Subscriptions are defined in `src/app/webhooks/webhooks-hsmeta.json`:
  - `settings.targetUrl` — where payloads go (webhook.site test bin for practice).
    - The repo holds a placeholder, `https://example.invalid/webhook`. The real test URL is set locally and never committed.
  - Each subscription has `subscriptionType`, `objectType`, and `"active": true/false`.
  - Active here: contact `object.creation`, contact `object.propertyChange` on `firstname`.
- `hs project upload` builds **and auto-deploys**. Then the app still has to be **installed** in the portal (Distribution tab) — deployed ≠ installed. Nothing fires until it's installed; no logs at all is the tell.
- `hubspot.config.yml` holds CLI credentials — in `.gitignore`, never commit it (same rule as `.env`).

## What arrived
Creating a contact fired one POST containing **two events in an array**:
1. `object.creation` — `objectId`, `objectTypeId: "0-1"` (contacts), `changeFlag: "CREATED"`.
2. `object.propertyChange` — `propertyName: "firstname"`, `propertyValue: "Webhook"`.

Every event carries `eventId`, `subscriptionId`, `portalId`, `appId`, `occurredAt`, `attemptNumber`, `changeSource`. Note the payload does **not** include the full record — just IDs and the changed property. Your code would GET the contact by `objectId` if it needs more.

Headers include `x-hubspot-signature-v3` — that's how a real receiver verifies the payload genuinely came from HubSpot (using the app's client secret).

## Debugging checklist
1. Config live? Project page → webhooks component: target URL + subscriptions Active count.
2. Logs empty (with the right date range — past midnight counts as tomorrow) = HubSpot never tried = app not installed.
3. Bin empty but logs show attempts = delivery problem at the receiving end.
