# SQL lesson 3: Grouping & counts

Date: 18 Dec 2026

## Concepts

- GROUP BY collapses rows that share a value into one row per group
- COUNT(*) counts the rows in each group
- AS names the count column (an alias)
- Clause order: WHERE, then GROUP BY, then ORDER BY
- ORDER BY can sort by the alias, e.g. biggest group first
- Group by two columns with a comma: one row per combination of values
- Every non-count column in SELECT must appear in GROUP BY

## Example

```sql
SELECT lifecycle_stage, COUNT(*) AS contact_count
FROM contacts
GROUP BY lifecycle_stage
ORDER BY contact_count DESC;
```

## Stretch: two columns

```sql
SELECT business_unit, lifecycle_stage, COUNT(*) AS contact_count
FROM contacts
GROUP BY business_unit, lifecycle_stage
ORDER BY business_unit ASC, lifecycle_stage ASC;
```

## Notes

Without ORDER BY, group order is not guaranteed — customer came first only because it beats lead alphabetically. Sort explicitly when order matters. The order of columns inside GROUP BY does not change the result.
