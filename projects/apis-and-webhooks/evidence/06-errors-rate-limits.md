# Errors & rate limits (19 Dec 2026)

Broke requests on purpose and read what HubSpot sent back:

- Unknown object type (`contactz`) → **400 Bad Request**. Request shape is wrong; fix the request.
- Unknown property in `properties=` → **200**, silently ignored. Check the body, not just the code — same trap as a misspelled SQL text value returning 0 rows.
- PATCH a non-existent contact ID → **404 Not Found**. Request fine, thing doesn't exist; check the ID.
- **401** = missing/bad auth. **403** = authenticated, missing scope. **429** = too many requests. **5xx** = their side.
- Rule: 4xx your fault, 5xx their fault. Error bodies carry `message` + `category` — read them.

## Rate limits (from live response headers, dummy portal)
- `x-hubspot-ratelimit-max: 100` per `interval-milliseconds: 10000` (100 requests / 10 seconds burst)
- `x-hubspot-ratelimit-secondly: 10` (10 / second)
- `x-hubspot-ratelimit-daily: 250000`
- `-remaining` variants show live budget (daily remaining was 249,997).
- Over limit = 429 until window resets. Bulk jobs need pacing + retry with backoff, not a bare loop.

Phase 2 (APIs & data plumbing) complete.
