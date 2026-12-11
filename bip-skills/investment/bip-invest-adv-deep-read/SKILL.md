---
name: bip-invest-adv-deep-read
version: 2026.12
description: >
  How the BIP Capital Regulatory & SEC Filings Analyst reads a target RIA's
  Form ADV in depth: Part 1A items (AUM, clients, compensation, custody,
  affiliations, disciplinary), Schedule D (offices, private funds in 7.B,
  separately managed accounts, custodians), amendment history and trends, the
  Part 2A brochure (services, fees, conflicts, disciplinary, custody), Part 2B
  supplements, and Form CRS, with a checklist output into the
  regulatory-report document. Use for "read the ADV," "brochure review,"
  "what does the ADV say," "Form CRS," "fee schedule from the brochure,"
  "AUM history," or Preliminary DD regulatory work. Load
  bip-invest-thesis-criteria first.
---

# BIP Capital: Form ADV Deep Read

Pull the documents with `bip-invest-edgar-search` first. This skill turns them
into facts with citations. Disclosure details go to
`bip-invest-disciplinary-check`; owners and affiliates go to
`bip-invest-ownership-structure`. Note them here and hand them over.

Cite every fact as `ADV Part 1A Item 5.F, filed YYYY-MM-DD` or
`Part 2A Item 5, brochure dated YYYY-MM-DD`.

## Part 1A — what to extract

| Item | Extract | Why it matters |
| --- | --- | --- |
| 1 | Legal and business names, prior names, main office, other offices count, website, fiscal year end | Name variants for searches; footprint |
| 2 | SEC registration basis; state notice filings | Registration status and states |
| 3 | Organization form, state, fiscal year | Deal structure (LLC vs corporation) |
| 4 | Successions | Prior acquisitions or reorganizations |
| 5.A–B | Employees; how many perform advisory functions, are registered reps, insurance agents | Team size; dual-registration intensity |
| 5.C–D | Client counts and AUM by client type | Client mix vs thesis |
| 5.E | Compensation types (percentage of AUM, hourly, fixed, commissions, performance) | Revenue model |
| 5.F | Regulatory AUM, discretionary vs non-discretionary, accounts; non-US client AUM | Core size metric |
| 5.G–H | Advisory services offered; approximate client count range | Service mix |
| 5.I–M | Wrap programs, selection of other advisers, client-type flags | Business model detail |
| 6 | Other business activities (BD, insurance, accounting, legal, real estate) | Revenue outside advisory fees |
| 7.A | Financial industry affiliations | To ownership skill |
| 7.B | Private funds advised | Fund business; Schedule D 7.B |
| 8 | Participation in client transactions (principal trades, soft dollars, referral compensation, directed brokerage) | Conflicts and compliance exposure |
| 9 | Custody (direct, related person, amounts, qualified custodians, surprise exams) | Custody-rule exposure |
| 10 | Control persons | To ownership skill |
| 11 | Disciplinary yes/no answers | To disciplinary skill |
| 12 | Small business status (if applicable) | — |

## Schedule D — what to extract

- **Section 1.F:** every office (address, employees, activities). Map the footprint.
- **Section 5.K:** separately managed account asset allocation and
  borrowings/derivatives.
- **Section 5.K(3) / custodians:** the custodians holding 10% or more of SMA
  assets and the amounts. Custodian mix drives integration planning.
- **Section 7.A:** each affiliated financial-industry entity.
- **Section 7.B.(1):** each private fund — name, type, gross assets, number of
  beneficial owners, minimum investment, auditor, prime broker, custodian,
  administrator, and the Form D file number. Cross-check against Form D.
- **Section 9.C:** independent public accountant for surprise exams or audits.

## Amendment history and trends

1. List every annual updating amendment and other-than-annual amendment for
   the last five years (IAPD shows filing history).
2. Build a trend table from the annual amendments: regulatory AUM,
   discretionary AUM, accounts, clients by type, employees, IARs.
3. Note other-than-annual amendments filed between annual updates and what
   changed (often ownership, disciplinary answers, or offices). A cluster of
   amendments before a sale process is a signal worth noting.
4. Compute AUM CAGR and client-count CAGR. Do not claim organic growth here;
   Financial DD separates market movement from flows.

## Part 2A brochure — what to extract

| Item | Extract |
| --- | --- |
| 4 | Services, AUM figure and date (compare with Part 1A) |
| 5 | **Fee schedule**: breakpoints, minimums, billing frequency, advance or arrears, planning fees, negotiability, other costs clients bear |
| 6 | Performance-based fees and side-by-side management |
| 7 | Types of clients and account minimums |
| 8 | Investment strategies and risks |
| 9 | **Disciplinary information** (to disciplinary skill) |
| 10 | Other financial industry activities and affiliations |
| 11 | Code of ethics, personal trading, participation in client transactions |
| 12 | Brokerage practices: custodian recommendations, soft dollars, best execution, trade aggregation |
| 13 | Review of accounts: frequency, who reviews |
| 14 | Client referrals and other compensation (custodian support, solicitor arrangements) |
| 15 | **Custody** (fee deduction, standing letters of authorization, related-person custody) |
| 16 | Investment discretion |
| 17 | Voting client securities |
| 18 | Financial information (prepayment of fees, financial condition) |

Also note the "Material Changes" section (Item 2): it summarizes what changed
since the last annual update.

## Part 2B and Form CRS

- **Part 2B:** for each supervised person with a public supplement: education,
  designations (CFP, CFA, CPA), business experience, disciplinary items, other
  business activities, additional compensation, supervisor. Feed the
  person list to `bip-invest-disciplinary-check` and
  `bip-invest-key-person-risk`.
- **Form CRS:** services, fees, conflicts, and the "Do you or your financial
  professionals have legal or disciplinary history?" answer. Check it is
  consistent with Part 1A Item 11 and Part 2A Item 9. Inconsistency is a
  finding.

## Consistency checks

Flag each as a finding if it fails:

- Part 2A Item 4 AUM within a reasonable range of Part 1A Item 5.F (state the gap)
- Compensation types in Item 5.E match the Part 2A fee description
- Disciplinary answers agree across Part 1A, Part 2A, Part 2B, and CRS
- Custody answers in Item 9 match Part 2A Item 15
- Private funds in Schedule D 7.B match Form D filings
- Brochure dated within the last annual update window

## Output: `regulatory-report` — ADV section

Write these subsections in the `regulatory-report` document:

1. **Firm facts** (table, all cited)
2. **AUM and client trend** (five-year table, CAGRs)
3. **Fee schedule** (as published, with breakpoints)
4. **Services and business model** (one paragraph)
5. **Conflicts of interest** (bullets from Items 8, 10, 11, 12, 14)
6. **Custody** (summary and exposure)
7. **Private funds** (table, if any)
8. **Offices and custodians**
9. **Consistency check results** (pass/fail per check)
10. **Handoffs**: items sent to disciplinary, ownership, Financial DD, and Ops
    & Compliance DD
11. **Open questions** for the data room
