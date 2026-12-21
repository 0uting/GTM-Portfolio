# SQL 04 — Joins (+ capstone)

Completed 2026-12-18 in the GTM Training chat, using the SQL Practice Space.

## Key ideas
- `JOIN ... ON` matches rows between tables: `contacts.company_id = companies.id`.
- In the Practice Space, companies columns are `id` and `name`.
- Prefix a column with its table (`companies.name`) when it could be ambiguous.
- Clause order: FROM/JOIN, then WHERE, then GROUP BY, then ORDER BY.
- Text values use single quotes: `'customer'` (double quotes mean column names in standard SQL).
- Ties in ORDER BY need a second sort key, otherwise order is arbitrary.

## Main exercise — every contact with their company, A to Z
```sql
SELECT first_name, companies.name
FROM contacts
JOIN companies
ON contacts.company_id = companies.id
ORDER BY first_name ASC;
```

## Stretch — contacts per company, biggest first
```sql
SELECT companies.name, COUNT(*) AS contact_count
FROM contacts
JOIN companies
ON contacts.company_id = companies.id
GROUP BY name
ORDER BY contact_count DESC, name ASC;
```
Result: Northwind Traders 4, Acme Widgets 3, Globex 3.

## Capstone — customers per company (unaided)
```sql
SELECT companies.name, COUNT(*) AS contact_count
FROM contacts
JOIN companies
ON contacts.company_id = companies.id
WHERE lifecycle_stage = 'customer'
GROUP BY name
ORDER BY contact_count DESC, name ASC;
```
Result: Northwind Traders 3, Globex 2, Acme Widgets 1.

SQL foundations phase complete. Next: APIs & data plumbing — read JSON comfortably.
