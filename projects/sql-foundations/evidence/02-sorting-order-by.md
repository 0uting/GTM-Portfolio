# SQL lesson 2: Sorting with ORDER BY

Date: 18 Dec 2026

## Concepts

- ORDER BY sorts the results and goes last, after WHERE
- ASC sorts A to Z (or smallest to largest) and is the default
- DESC sorts Z to A (or largest to smallest)
- Sort by two columns with a comma: the first groups rows, the second breaks ties inside each group
- Each column gets its own direction

## Example

```sql
SELECT first_name, business_unit
FROM contacts
WHERE lifecycle_stage = 'customer'
ORDER BY business_unit ASC, first_name DESC;
```

## Notes

Sorting by a column you have filtered to a single value does nothing visible — drop the filter if you want to see the grouping. Select the columns you sort by so you can see the order working.
