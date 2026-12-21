# Clay: First enrichment table

Completed 19 Dec 2026. Tracker step 13 (18 of 39).

## Goal

Prove Clay is not just a searchable database: bring your own list, chain
enrichment and formula columns on top.

## Build

- Workbook: **Company Enrichment Practice**
- Blank table: **Company Enrichment** (Sources = Clay's database; Blank table
  = your data)
- One input column, **Domain**, five rows:
  - monzo.com
  - octopus.energy
  - gymshark.com
  - deliveroo.co.uk
  - babylonhealth.com

## Enrich company column

- Add column → Add enrichment → **Enrich company** ("Get firmographics from a
  company's professional profile or domain")
- Input mapping auto-detected: reads from the **Domain** column. Enrichment
  columns read from another column — that mapping is the setup.
- Cost: **0.5 credits/row x 5 rows = 2.5 credits**. Check cost/row x rows
  before running, every time.
- **Auto-run was ON**: saving the column runs it immediately on all rows, and
  on any new row added later. That's how credits leak if you're not watching.
- Output toggles choose which fields become columns. Kept: Name, Employee
  Count, Industry, Country, Founded. Dropped Clay company ID and Website
  (Domain already in the table).

## Results

| Domain | Name | Employee Count | Industry | Country | Founded |
|---|---|---|---|---|---|
| monzo.com | Monzo | 5,672 | Financial Services | GB | — |
| octopus.energy | Octopus Energy | 5,757 | Utilities | GB | — |
| gymshark.com | Gymshark | 2,693 | Retail | GB | 2012 |
| deliveroo.co.uk | Deliveroo | 11,545 | Software Development | GB | 2013 |
| babylonhealth.com | Babylon Healthcare | 177 | Wellness and Fitness Services | GB | — |

## Data-quality notes

Enrichment is not truth, again:

- **Founded blank for 3 of 5** (Monzo, Octopus Energy, Babylon).
- Deliveroo industry = "Software Development" — debatable at best.
- Babylon Health shows 177 employees; Babylon collapsed in 2023. Stale data,
  confidently presented.

Validate what comes back. Same silent-failure rule as SQL/API work.

## Formula column: Company Size Segment

Add column → Formula. Formulas are free to run and can be described in plain
English (use `/` to insert a column reference):

> If Employee Count is over 5000 return "Enterprise", if over 1000 return
> "Mid-market", otherwise return "SMB"

Results correct: Monzo Enterprise, Octopus Energy Enterprise, Gymshark
Mid-market, Deliveroo Enterprise, Babylon SMB.

Check the generated formula's logic before saving, same as checking any
generated code.

## Clay vs Inven

Josh's observation: Clay feels like a copy of Inven. Fair for the surface
seen so far — Find People / Find companies is a big searchable database with
filters, same as Inven (AI deal-sourcing for M&A), Apollo, ZoomInfo.

The differentiator is what happens after the list:

- **Inven:** closed database, their data, their search, targets out. Built
  for M&A deal sourcing.
- **Clay:** a spreadsheet where every column can be a different provider, an
  AI research agent, a formula, or an HTTP API call, chained together. Bring
  your own list (e.g. from HubSpot), waterfall providers until one hits,
  score with your own rules, write back to the CRM. The database is just one
  possible starting point.

This lesson was the first taste: own domains in, enrichment column, formula
column scoring on own rules.

## Key takeaways

- Workbook holds tables; Blank table = your data, Sources = Clay's database.
- Enrichment column = input mapping (reads a column) + output toggles (fields
  that become columns) + cost per row.
- Auto-run ON means save = run, including future rows. Watch it.
- Formula columns are free, plain-English generated, and score on your rules.
- Enriched != true: blanks, debatable industries, stale companies.
