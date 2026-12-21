# Clay enrichment table

**Problem:** prove enrichment as a workflow — my list in, provider data and
my own scoring logic chained on top — rather than a closed database search.

**Build:** five real UK company domains enriched with firmographics
(employee count, industry, country, founded) at 0.5 credits/row, plus a
free formula column banding companies Enterprise / Mid-market / SMB by
headcount.

**Data-quality findings (the interesting part):**
- Founded year blank for 3 of 5 companies.
- A food-delivery company classified as "Software Development".
- A health company that collapsed in 2023 still showing 177 employees —
  stale data, confidently presented.

**What I learned:**
- Filters before spend; cost is per row × rows, always.
- Auto-run columns are how credits leak — check before saving.
- Enriched is not the same as true. Spot-check results, especially fields
  you plan to score on.

**Stack:** Clay enrichment, formula columns, data-quality validation.

## Evidence

Working notes and artefacts behind this write-up:

- [02-first-enrichment-table.md](clay-enrichment-table/evidence/02-first-enrichment-table.md)
- [01-clay-101.md](clay-enrichment-table/evidence/01-clay-101.md)
