# Enriching a CRM practice table in Clay, scoring it and writing back to HubSpot

![Clay enrichment table, 25 synthetic contacts enriched against public company domains](clay-crm-enrichment-build/evidence/shot-1-clay-table.svg)

## Problem
CRM records often have a company domain and little else. I wanted to see, on a small controlled data set, how far a Clay enrichment can be trusted: what comes back, how much of it is missing, where it disagrees with the input, and whether the result can be turned into a score, a route and a field in HubSpot.

## Build
The data was a 25-row synthetic contact table. The people and email addresses are invented (`.example` addresses). Each row carries a real public company domain, held in an Enrichment Domain column. The table has 16 unique companies, so 9 rows repeat a company already present.

1. **Enrichment.** One Enrich company column reads Enrichment Domain and returns Name, Website and Employee Count. I ran one row first, then all 25.
2. **Domain check.** I compared the input domain with the returned website on all 25 rows and marked each true or false.
3. **Size band.** One formula column turns Employee Count into a band:
   `!{{Employee Count}} ? "" : {{Employee Count}} > 5000 ? "Enterprise" : {{Employee Count}} > 1000 ? "Mid-market" : "SMB"`
   A blank count gives a blank band, so a missing value is never scored as zero.
4. **Routing.** A second formula reads the band and assigns an owner (dummy names): Enterprise goes to Owner A, SMB goes to Owner B, and anything else goes to "unassigned".
5. **Write-back.** I pushed the numbers-only fields (Employee Count and Size Band) to one synthetic contact in a free-tier dummy HubSpot portal. Company names stay in Clay; only the numbers go to HubSpot.

## Results and data-quality findings
- **Fill rate.** Name and Website were filled on 25 of 25 rows. Employee Count was filled on 22 of 25 (88%). Rows 3, 4 and 10 were blank. Rows 3 and 4 are the same company (I confirmed it was the intended one) and row 10 is a different company, so the blanks look like gaps in the enrichment source, not wrong matches.
- **Domain match.** 23 of 25 rows matched under a lenient rule (same company counts as a match; subdomain, path, locale or careers-page differences are noted). Rows 21 and 23 did not match, and in both the company was right:
  - Row 21 returned a recruitment-site domain, not the main site.
  - Row 23 returned the corporate site, not the local one.
  A strict exact-domain rule would also fail rows that matched with a note: rows 3 and 4 (a subdomain), row 10 (a path), rows 11, 12, 14 and 15 (careers pages) and rows 13, 19, 20 and 22 (path, locale or subdomain differences). I chose the lenient rule and kept the notes.
- **Careers pages.** Five rows (11, 12, 14, 15, 21) returned a careers page as the website. This is easy to miss if you only count matches.
- **Planted duplicate.** Row 25 repeats row 1 (same person and company, different email capitalisation and a shorter job title). I left it in on purpose for dedupe practice later.
- **Size band counts.** 19 Enterprise, 3 SMB and 3 blank. **No row fell in the Mid-market band, so that branch of the formula is untested.** I spot-checked 5 rows (1, 5, 11, 13, 16) against the rule and all agreed.
- **Routing counts.** Owner A 19 rows, Owner B 3 rows, unassigned 3 rows (the same three blank rows, 3, 4 and 10). Total 25. The 3 unassigned rows are the missing-data rows, which is the behaviour I wanted. The Owner A and Owner B counts equal the Enterprise and SMB counts.
- **Write-back.** The first attempt failed with "Object not found. objectId are usually numeric." because I put the contact's email in the Object ID field. Using the numeric HubSpot record ID fixed it. The contact then showed Employee Count 8,181 and Size Band Enterprise, matching the Clay row. This is a one-contact test on a free-tier dummy portal. I have not tested other contacts or a bulk push.

## What I learned
- Measure fill rate and match rate as separate things. A column can be fully filled and still point at the wrong site.
- Decide the match rule before counting. Lenient gave 23 of 25; a strict rule would have failed many more rows for harmless reasons.
- Keep blanks as blanks. The formula returns "" for a missing count, and the router sends that to "unassigned", so gaps show up instead of being scored as small companies.
- A formula branch with no test rows is not tested. Mid-market is in the formula but nothing exercised it.
- HubSpot's update-by-ID needs the numeric record ID, not the email, and the error message says so.
- Run one row before the full table, so a wrong setup costs one row, not 25.

## Stack
Clay (enrichment and formula columns), a free-tier HubSpot portal with synthetic data, and CSV exports of the table at each step.

## Evidence

The exports behind the numbers above are in [`clay-crm-enrichment-build/evidence/`](clay-crm-enrichment-build/evidence/). Contact names and emails are synthetic (`.example`); company names, domains and employee counts are public information returned by enrichment.

- [Enrichment export](clay-crm-enrichment-build/evidence/01-enrichment-export.csv) — 25 rows, Name/Website/Employee Count as returned
- [Domain-check export](clay-crm-enrichment-build/evidence/02-domain-check-export.csv) — match result and notes per row
- [Scoring export](clay-crm-enrichment-build/evidence/03-scoring-export.csv) — size band per row
- [Routing export](clay-crm-enrichment-build/evidence/04-routing-export.csv) — owner per row (Owner A 19, Owner B 3, unassigned 3)

- [Clay table screenshot](clay-crm-enrichment-build/evidence/shot-1-clay-table.svg) — the 25-row table as enriched
- [HubSpot write-back screenshot](clay-crm-enrichment-build/evidence/shot-2-hubspot-writeback.svg) — Employee Count 8,181 and Size Band Enterprise on the synthetic contact
