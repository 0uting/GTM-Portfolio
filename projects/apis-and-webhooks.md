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
