# APIs 01 — Reading JSON

Completed 2026-12-18 in the GTM Training chat (extra session, Josh had energy left).

## Key ideas
- `{ }` object: "key": value pairs. `[ ]` array: ordered list, often of objects.
- Strings in double quotes; numbers, true/false and null unquoted. null = no value.
- Objects nest; path notation: properties.email.
- HubSpot list responses wrap records in "results" and page with paging.next.after.
- Creating a record: send {"properties": {...}} — HubSpot generates id/createdAt.
- Internal values are lowercase ("customer"), not UI labels ("Customer") — wrong case is rejected.

## Written by Josh (validated)
```json
{
  "properties": {
    "firstname": "Tom",
    "email": "tom@example.com",
    "lifecyclestage": "customer"
  }
}
```

Next: Your first GET request — fetch one contact from the dev test account.

## Syntax cheat sheet (added after Josh said reading felt easy, writing syntax less so)
- Every key is in double quotes, then a colon, then the value: "email": "tom@example.com"
- Comma after every pair except the last one in an object. No trailing comma.
- { } wraps an object, [ ] wraps a list. Every opener needs its closer.
- Text values in double quotes; numbers/true/false/null without quotes.
- Indentation is for humans only — HubSpot ignores whitespace.
