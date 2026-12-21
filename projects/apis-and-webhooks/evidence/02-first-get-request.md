# APIs 02 — First GET request & auth (18 Dec 2026)

## Setup that worked
- VS Code + REST Client extension (Huachao Mao): requests live in `apis/requests.http`, click **Send Request**, response opens beside it.
- Auth: HubSpot **service key** (private apps are now "legacy apps"; service keys replaced them for this). Dummy portal only. Scopes: `crm.objects.contacts.read`, `crm.objects.companies.read` — read-only while learning.
- Key stored in `.env` (repo root) as `HUBSPOT_TOKEN=...`; `.gitignore` contains `.env` so Git never commits it. Request reads it via `{{$dotenv HUBSPOT_TOKEN}}`.
- Rule learned: an exposed key is a dead key — rotate it, update `.env`. Never screenshot `.env`.

## Request anatomy
A request is a verb + URL, plus headers underneath:

```http
GET https://api.hubapi.com/crm/v3/objects/contacts?limit=3&properties=firstname,email,lifecyclestage
Authorization: Bearer {{$dotenv HUBSPOT_TOKEN}}
```

- Verb: `GET` = read-only. Siblings: `POST` create, `PATCH` update, `DELETE` delete.
- Path: `/crm/v3/objects/{objectType}` — swap `contacts` for `companies` etc.
- Query parameters after `?`, joined with `&`: `limit` = how many records; `properties` = comma-separated internal property names to return (HubSpot returns only a small default set otherwise).
- Header: `Authorization: Bearer <token>` proves who you are. Without it: `401 Unauthorized`.
- Separate multiple requests in one `.http` file with a `###` line.

## What I ran
1. Contacts request above → `HTTP/1.1 200 OK`, first contact Dasi (sample data).
2. Written by me from the template — changed object type, limit, properties:

```http
GET https://api.hubapi.com/crm/v3/objects/companies?limit=5&properties=name,industry
Authorization: Bearer {{$dotenv HUBSPOT_TOKEN}}
```

→ first company: HubSpot (the sample company in every portal).

## Status codes so far
- `200 OK` — worked.
- `401 Unauthorized` — missing/bad token.
