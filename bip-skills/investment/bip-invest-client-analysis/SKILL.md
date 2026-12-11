---
name: bip-invest-client-analysis
version: 2026.12
description: >
  Analyzes an RIA target's client base for BIP Capital: revenue concentration
  (top 10 and top 20 households), household tenure, client age distribution,
  retention and attrition, AUM per household, next-generation relationships,
  and organic growth decomposed into net new assets versus market movement.
  Uses public Form ADV data in Preliminary DD and client and billing files in
  Full DD. Use for "client analysis," "concentration," "retention,"
  "attrition," "organic growth," "client demographics," "household analysis,"
  or the client section of the financial-dd document. Load
  bip-invest-thesis-criteria first.
---

# BIP Capital: Client Analysis

The question this skill answers: how durable and how concentrated is the
client base, and is the firm actually growing or just riding the market?

Read `bip-invest-thesis-criteria` and the thesis profile first. Write results
into the **Client analysis** section of the `financial-dd` document.

## Client data privacy

Client-level data from the data room is confidential and may include personal
information. Work only with what the analysis needs:

- Refer to households by an anonymized ID (H-001, H-002), never by name.
- Do not copy account numbers, Social Security numbers, addresses, or contact
  details into any Paperclip document.
- Report ages as bands, not dates of birth.
- If the data room provides unredacted client files, tell the CIO and ask for
  a redacted extract.

## Preliminary DD (public data only)

Form ADV Part 1A gives a limited picture. Label derived figures as
**Estimate**.

| Metric | Source |
| --- | --- |
| Number of clients by type | Item 5.D |
| RAUM by client type | Item 5.D |
| Accounts | Item 5.F |
| AUM per client and per account | Item 5.F ÷ Item 5.C / 5.F |
| Client count change | Item 5.C across the last 3–5 annual amendments |
| RAUM change | Item 5.F across the same filings |

**Organic growth estimate (public):** change in RAUM minus an assumed market
return, using the firm's apparent allocation (default: 60/40 benchmark).
State the benchmark and return. This is rough; say so.

Concentration, tenure, and age are **not available** from public data. List
them as data-room questions.

## Full DD (data room)

Request (through the CIO): a household-level revenue and AUM file for the last
three years, household inception dates, primary-client and spouse age bands,
lost-household list with reason codes, and new-household list with source.

### Concentration

| Measure | Value | Flag if |
| --- | --- | --- |
| Top household % of revenue | | > 5% |
| Top 10 households % of revenue | | > 25% |
| Top 20 households % of revenue | | > 40% |
| Households producing 80% of revenue | | — |

Also check concentration by adviser: what share of revenue each adviser
serves (feeds `bip-invest-key-person-risk`).

### AUM per household

Distribution by band: < $500K, $500K–$1M, $1M–$3M, $3M–$10M, > $10M — count,
AUM, and revenue in each. Compare to the target segment in the thesis profile.

### Tenure

Distribution of household tenure (< 3, 3–5, 5–10, 10–20, > 20 years) by
count and revenue.

### Client age

Revenue by primary-client age band (< 50, 50–59, 60–69, 70–79, 80+). Flag
when more than 40% of revenue is from clients 70 or older. That revenue is
exposed to wealth transfer and decumulation.

### Next-generation relationships

Share of 70+ households where the firm has a documented relationship with
heirs (accounts, meetings, or planning engagement). Low coverage on an older
book is a retention risk.

### Retention and attrition

- Household retention = 1 − (households lost ÷ households at start), per year.
- Revenue retention = 1 − (revenue of lost households ÷ revenue at start).
- Separate lost-by-death and lost-to-competitor where reason codes exist.
- Industry reference point: annual revenue retention around 97% is typical
  for established RIAs. Cite the source if you use a specific benchmark
  figure.

### Organic growth decomposition

For each year:

```
Ending AUM = Beginning AUM + New-client assets + Existing-client contributions
             − Withdrawals − Lost-client assets + Market movement
Net new assets (NNA) = New-client assets + Contributions − Withdrawals − Lost-client assets
Organic growth rate = NNA ÷ Beginning AUM
```

Show organic growth separately from market movement. Also report new
households per year and their source (referral, COI, marketing, adviser
recruiting, acquisition). Strip acquired books out of organic growth.

## Output

The **Client analysis** section contains the tables above, a one-paragraph
assessment of durability, the scorecard's organic growth input, and open
questions. Cite every input.
