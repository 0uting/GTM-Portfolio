# HubSpot webhook app (gtm-webhooks)

**Problem:** understand how HubSpot event subscriptions actually behave —
not from docs, but by watching real payloads arrive.

**Build:** a project-based HubSpot app created and deployed with the HubSpot
CLI (Static Auth), subscribed to contact creation and property-change events,
pointed at a webhook.site bin on a dummy portal.

**Debugging story:** no payloads arrived and the logs were empty. Checked
scopes, config and subscriptions — all looked right. Empty logs meant
HubSpot never attempted delivery, which pointed away from the endpoint and
toward the app itself: it was deployed but not installed on the portal.
Installed via the Distribution tab, retested, and both event types arrived.

**What I learned:**
- Webhook payloads carry IDs and the changed property, not the full record —
  follow up with a GET by objectId.
- Signature header (`x-hubspot-signature-v3`) is how you verify senders.
- "Deployed" and "installed" are different states, and the failure mode is
  silence, not an error.

**Stack:** HubSpot CLI, project-based apps, webhooks, REST API.

## Evidence

Working notes and artefacts behind this write-up:

- [05-webhooks.md](hubspot-webhook-app/evidence/05-webhooks.md)
- [04-hubspot-cli-reference.md](hubspot-webhook-app/evidence/04-hubspot-cli-reference.md)
