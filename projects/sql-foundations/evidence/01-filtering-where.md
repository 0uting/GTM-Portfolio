# SQL lesson 1: Filtering with WHERE

Date: 18 Dec 2026

## Concepts

- SELECT chooses columns
- FROM chooses the table
- WHERE filters rows
- AND combines conditions
- Text values go in single quotes

## Example

```sql
SELECT first_name, last_name, lifecycle_stage
FROM contacts
WHERE lifecycle_stage = 'customer'
  AND business_unit = 'Unit B';
```

## Notes

A typo in a text value returns zero rows rather than an error, so check spelling when results are empty.
