---
name: bip-invest-ebitda-normalization
version: 2026.12
description: >
  Normalizes an RIA target's earnings for BIP Capital: reported EBITDA to
  adjusted EBITDA and EBOC (earnings before owner's compensation), owner
  compensation add-backs and market-rate replacement compensation for
  owner-advisers, one-time items, related-party rent and other non-arm's-length
  costs, and pro forma adjustments for the deal. Includes the standard
  normalization table template. Use for "normalize EBITDA," "EBOC,"
  "add-backs," "quality of earnings," "owner comp," "adjusted earnings," or the
  earnings section of the financial-dd document. Load
  bip-invest-thesis-criteria first.
---

# BIP Capital: EBITDA and EBOC Normalization

The question this skill answers: what does this business earn if the owners
were paid market rates for the work they do, and with one-time noise removed?

Read `bip-invest-thesis-criteria` and the thesis profile first. Write results
into the **Earnings normalization** section of the `financial-dd` document.
The valuation model (`bip-invest-valuation-model`) takes its earnings inputs
from this section.

## Definitions

- **EBITDA:** earnings before interest, taxes, depreciation, and amortization,
  as reported.
- **EBOC (earnings before owner's compensation):** revenue minus all operating
  expenses except compensation, benefits, and distributions paid to owners.
  It is the profit pool available to owners and buyers before anyone is paid
  for advisory work.
- **Adjusted EBITDA:** EBOC minus market-rate replacement compensation for the
  work the owners actually do, with one-time and non-arm's-length items
  normalized.

## Preliminary DD (public data only)

RIAs do not publish financial statements. In Preliminary DD:

1. Start from the revenue estimate in the **Revenue quality** section.
2. Apply an assumed EBOC margin. Default range 35%–45% for an RIA in the
   target AUM band; state the range and label it an **Estimate**.
3. Apply an assumed replacement compensation per owner-adviser (see below)
   for the owners listed in Schedule A.
4. Present low, base, and high adjusted EBITDA. Do not present one number.

## Full DD (data room)

Request (through the CIO): three years of financial statements and the TTM
P&L, the general ledger detail for compensation, rent, travel, and
professional fees, owner compensation and distributions by person, leases,
and any related-party agreements.

### Owner compensation and replacement cost

For each owner, list everything they receive: salary, bonus, distributions,
benefits, retirement contributions, auto, and personal expenses run through
the firm. Add all of it back. Then subtract **market-rate replacement
compensation** for the role the person actually performs after close:

| Role performed | Replacement comp basis |
| --- | --- |
| Lead adviser | Market base + bonus for an adviser with a similar book |
| Managing partner / CEO | Market comp for an RIA president at this size |
| CCO | Market comp for a CCO, or the cost of outsourced compliance |
| Owner leaving at close | Cost of the person who replaces their work |

Cite the compensation benchmark you use (licensed survey per the thesis
profile, or a public industry benchmark study). If none is available, mark the
figure an **Estimate** and give the range.

### One-time and non-operating items

Add back or remove, with evidence for each:

- Legal and settlement costs from a matter that is closed
- Transaction, banker, and recruiting costs for a one-off event
- Technology conversion or office move costs
- Non-operating income (interest on firm cash, gains on investments)
- Personal expenses run through the firm

Do **not** add back recurring costs labeled one-time (for example, annual
"special projects"). If an item recurred in two of three years, it is
recurring.

### Related-party and non-arm's-length items

- **Rent:** if the firm leases from an owner, restate rent to market rate.
- **Services from affiliates:** restate to market cost.
- **Family members on payroll:** restate to market comp for the work done,
  or remove if no work is done.

### Pro forma adjustments

Keep pro forma adjustments in a separate block. They are BIP Capital's
assumptions, not the target's earnings.

- Cost changes BIP Capital would make (for example, shared compliance or
  technology). Only include costs with a specific plan.
- Revenue synergies are **never** included in adjusted EBITDA. Note them in
  the IC memo as upside.

## Normalization table template

| Line | FY-2 | FY-1 | TTM | Source / note |
| --- | --- | --- | --- | --- |
| Revenue | | | | P&L |
| Reported operating expenses | | | | P&L |
| **Reported EBITDA** | | | | |
| + Owner compensation and benefits | | | | GL; per-owner schedule |
| + Owner distributions recorded as expense | | | | |
| **EBOC** | | | | |
| − Replacement comp: <owner A, role> | | | | Benchmark source |
| − Replacement comp: <owner B, role> | | | | Benchmark source |
| ± One-time items (itemize) | | | | Evidence |
| ± Related-party rent to market | | | | Lease; market comp |
| ± Other non-arm's-length items | | | | |
| − Non-operating income | | | | |
| **Adjusted EBITDA** | | | | |
| Adjusted EBITDA margin | | | | |
| ± Pro forma adjustments (itemize) | | | | Plan reference |
| **Pro forma adjusted EBITDA** | | | | |

Every adjustment needs an evidence reference. An adjustment without evidence
goes in Open Questions, not in the table.

## Output

The **Earnings normalization** section contains the completed table, a short
note on each adjustment over 2% of revenue, the EBOC and adjusted EBITDA
margins, and open questions.
