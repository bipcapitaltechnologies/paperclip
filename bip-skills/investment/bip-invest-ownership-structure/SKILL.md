---
name: bip-invest-ownership-structure
version: 2026.12
description: >
  How the BIP Capital Regulatory & SEC Filings Analyst maps who owns and
  controls a target RIA: Form ADV Schedule A direct owners and executive
  officers, Schedule B indirect owners, Item 10 control persons, Item 7.A and
  Schedule D affiliates, broker-dealer and insurance affiliations, existing
  minority investors and consolidator stakes, and change-of-control
  implications including client consent to assignment under Advisers Act
  Section 205(a)(2). Use for "who owns the firm," "cap table," "ownership
  structure," "control persons," "affiliates," "is it PE-backed," "change of
  control," or "assignment consent." Load bip-invest-thesis-criteria first.
---

# BIP Capital: Ownership and Control Structure

The goal is an ownership chart that shows who must agree to a deal, who
benefits, what affiliations come with the firm, and what a change of control
triggers. Public sources first; the data room confirms exact percentages.

## Step 1: Direct and indirect owners

1. **Schedule A** lists direct owners and executive officers with ownership
   codes. Record each: name, CRD, title, date acquired, ownership code, and
   whether they are a control person.

   | Code | Range |
   | --- | --- |
   | NA | Less than 5% |
   | A | 5% to less than 10% |
   | B | 10% to less than 25% |
   | C | 25% to less than 50% |
   | D | 50% to less than 75% |
   | E | 75% or more |

2. **Schedule B** lists indirect owners (owners of the entities in Schedule A),
   using codes C, D, E, and F ("other general partners"). Trace each chain up
   until you reach an individual or a public company.
3. **Schedule C** shows amendments to A and B. Read it for recent ownership
   changes and their dates.
4. **Item 10** control persons: anyone who controls management or policies
   without appearing in A or B (for example, through voting agreements).
   Record and explain.

## Step 2: Affiliations

1. **Item 7.A and Schedule D Section 7.A:** each related person by type
   (broker-dealer, other adviser, insurance company or agency, bank, CPA firm,
   law firm, pension consultant, real estate, sponsor of limited partnerships).
2. For each affiliate, record: name, CRD or other identifier, relationship
   (common control, parent, subsidiary), whether it shares personnel or
   offices, and whether clients are referred to it.
3. **Broker-dealer affiliation:** check BrokerCheck for the BD's size,
   disclosures, and how many IARs are also registered reps. A hybrid firm
   whose reps carry commission business changes the revenue model and the
   integration.
4. **Insurance affiliation:** note insurance commissions from ADV Item 5.E and
   Part 2A Items 10 and 14. Flag against the thesis exclusions.
5. **Item 6** other business activities by the firm itself.

## Step 3: Outside capital and consolidators

Check whether a consolidator, private equity fund, or strategic already holds
a stake:

- Schedule A/B entries that are funds, holding companies, or known aggregators
- EDGAR full-text search for the firm name in 8-K and press-release exhibits
- Form D filings by a holding entity
- The firm's own announcements (website, press) — note as secondary sources

Any existing outside investor means rights to check in the data room: right
of first refusal, tag- and drag-along, consent rights, and preferred returns.
A PE-controlled firm triggers the thesis exclusion review; escalate to the CIO.

## Step 4: Change-of-control implications

Record these as findings for the CIO and Financial DD:

1. **Assignment of advisory contracts.** Advisers Act Section 205(a)(2)
   requires advisory contracts to provide that the contract may not be
   assigned without client consent. Under Section 202(a)(1), a transfer of a
   controlling block of the adviser's voting securities is an assignment.
   A control-acquiring deal usually requires client consent (often by
   negative consent where contracts and state law allow; data room and
   counsel confirm). Estimate the consent effort from client count and
   account mix.
2. **Registered funds.** If the firm advises a registered investment company,
   Investment Company Act Section 15 requires new board and shareholder
   approval of the advisory contract on assignment. Flag prominently.
3. **Private funds.** Check fund documents (data room) for key-person and
   change-of-control provisions and LP consent rights.
4. **Broker-dealer affiliate.** A change of control of a BD requires a FINRA
   Rule 1017 continuing membership application. Note the timeline effect.
5. **State registrations and custodian agreements** may also need notice or
   consent. List for the data room.
6. **Minority stakes** below control generally do not trigger assignment, but
   the line depends on facts. Flag for counsel; do not conclude.

This skill identifies issues. It does not give legal advice; the CIO routes
these to outside counsel.

## Output: `regulatory-report` — ownership section

1. **Ownership chart** (text or Mermaid diagram) from individuals to the firm,
   with ownership codes
2. **Owner table:** name, CRD, title, code, control person (Y/N), age signal if
   known from public bios (for `bip-invest-key-person-risk`), date acquired
3. **Affiliates table:** entity, type, relationship, shared personnel, referral
   flows
4. **Outside capital:** any existing investor and the rights to confirm
5. **Change-of-control checklist** (each item above: applies / does not apply /
   unknown, with the reason)
6. **Thesis exclusions triggered** (if any)
7. **Data-room requests:** operating agreement, cap table, buy-sell
   agreements, prior transaction documents, sample client agreements
   (assignment clause), fund documents
