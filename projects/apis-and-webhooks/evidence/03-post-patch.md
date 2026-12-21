# APIs 03 — Create & update with POST/PATCH (18 Dec 2026)

## POST = create
Same collection URL as the GET, verb changes, no query parameters, JSON body after a blank line. Extra header `Content-Type: application/json`.

```http
POST https://api.hubapi.com/crm/v3/objects/contacts
Authorization: Bearer {{$dotenv HUBSPOT_TOKEN}}
Content-Type: application/json

{
  "properties": {
    "firstname": "GTM",
    "lastname": "Test",
    "email": "gtmtest@example.com",
    "lifecyclestage": "lead"
  }
}
```

- Needed `crm.objects.contacts.write` added to the service key (read scopes alone cannot write). Key was rotated first — never add write scope to an exposed key.
- Response: `201 Created` (201 = new thing made; 200 = here is the thing you asked for). Body includes the new record `id`: 958017148131.
- HubSpot auto-associated an example.com company from the email domain. Contact source shows the service key name (GTM-Training-VSC).

## PATCH = partial update
URL gains the record id; body contains only what changes.

```http
PATCH https://api.hubapi.com/crm/v3/objects/contacts/958017148131
Authorization: Bearer {{$dotenv HUBSPOT_TOKEN}}
Content-Type: application/json

{
  "properties": {
    "lifecyclestage": "customer"
  }
}
```

- Response: `200 OK`. Lifecycle stage flipped Lead -> Customer in the UI; other properties untouched.
- First attempt returned `401 Unauthorized` while POST with the same token had just worked — that pattern points at the request block (header line placement), not the key. Fixed and resent successfully.

## Status codes so far
- `200 OK` — worked (GET, PATCH).
- `201 Created` — new record made (POST).
- `401 Unauthorized` — missing/bad auth on that request.
