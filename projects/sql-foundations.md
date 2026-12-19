# SQL foundations for GTM data work

**Problem:** GTM work lives in tables — contacts, companies, deals — and
I wanted to query that shape of data directly instead of exporting to
spreadsheets.

**Build:** a practice dataset modelled on CRM data (10 contacts, 3
companies) and a progression of queries against it: filtering with
WHERE/AND, ORDER BY, GROUP BY with COUNT and aliases, and joins between
contacts and companies. Finished with an unaided capstone query combining
filtering, joining, grouping and ordering.

**What I learned:**
- Clause order is execution order in disguise: WHERE filters rows before
  GROUP BY aggregates them, ORDER BY sorts last. Getting GROUP BY and
  ORDER BY the wrong way round was my one persistent slip.
- Joins are how CRM questions get answered: "which companies have the
  most contacts, and who are they" is a join plus a group, not a lookup.
- Writing queries by hand, unaided, is what makes the syntax stick.

**Stack:** SQL (SQLite-style practice data), CRM-shaped schema.
