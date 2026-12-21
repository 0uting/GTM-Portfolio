# APIs and data plumbing

**Problem:** GTM tools only become a system when data moves between them.
I wanted the mechanics — requests, auth, payloads, errors — first-hand.

**Build:** worked through JSON structure, GET requests against a dummy
HubSpot portal, private-app auth, POST/PATCH record updates, webhook
subscriptions (see the webhook app write-up), and error/rate-limit
handling. Closed with a scored quiz: 7/8.

**What I learned:**
- Auth is where integrations actually break: scopes, install state and
  token handling matter more than the happy-path request.
- Webhook payloads carry IDs, not records — always follow up with a GET
  by objectId.
- Rate limits and error shapes are part of the design, not an afterthought:
  read the error body before retrying anything.

**Stack:** REST APIs, HubSpot private apps and CLI, JSON, webhooks.

## Evidence

Working notes and artefacts behind this write-up:

- [01-reading-json.md](apis-and-webhooks/evidence/01-reading-json.md)
- [02-first-get-request.md](apis-and-webhooks/evidence/02-first-get-request.md)
- [03-post-patch.md](apis-and-webhooks/evidence/03-post-patch.md)
- [05-webhooks.md](apis-and-webhooks/evidence/05-webhooks.md)
- [06-errors-rate-limits.md](apis-and-webhooks/evidence/06-errors-rate-limits.md)
- [requests.http](apis-and-webhooks/evidence/requests.http)
