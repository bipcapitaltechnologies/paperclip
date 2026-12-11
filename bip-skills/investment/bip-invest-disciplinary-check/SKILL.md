---
name: bip-invest-disciplinary-check
version: 2026.12
description: >
  How the BIP Capital Regulatory & SEC Filings Analyst checks the regulatory
  and disciplinary record of a target RIA and its people: Form ADV Item 11
  and disclosure reporting pages (DRPs), Part 2A Item 9 and Part 2B, IAPD and
  FINRA BrokerCheck for every control person and investment adviser
  representative, SEC litigation releases and administrative proceedings,
  FINRA and state actions, and a severity rubric tied to the thesis automatic
  holds. Use for "disciplinary history," "any red flags," "background check
  the principals," "BrokerCheck," "enforcement actions," "DRPs," or
  "regulatory record." Load bip-invest-thesis-criteria first.
---

# BIP Capital: Disciplinary and Enforcement Check

The goal is a complete, cited record of every regulatory, disciplinary, and
customer-complaint event for the firm, its affiliates, and its people, rated
by severity. Use public sources only (see
`bip-invest-edgar-search/references/sec-data-sources.md`).

## Who to check

1. **The firm** (by CRD and every prior name)
2. **Affiliated firms** from ADV Item 7.A and Schedule D 7.A, especially any
   broker-dealer
3. **Control persons** from Schedule A, Schedule B, and Item 10
4. **Every IAR** listed on IAPD for the firm, and every Part 2B supervised
   person
5. **Former principals** who left in the last five years (from amendment
   history), since disclosures can follow the firm

Build the person list in a table: name, CRD, role, registrations (IA, RR,
insurance), years at firm.

## Sources and steps

1. **Form ADV Part 1A Item 11 and the DRPs.** Each "yes" answer has a DRP
   (Criminal, Regulatory Action, Civil Judicial Action). Record each DRP: who,
   what, which authority, date, status, sanctions.
2. **Part 2A Item 9 and Part 2B Item 3.** Material disciplinary events for the
   last ten years. Compare with the DRPs.
3. **Form CRS** disciplinary answer. Must agree with the above.
4. **IAPD individual pages** for each person: disclosures, employment history,
   exam history, registrations.
5. **FINRA BrokerCheck** for each person with a current or past broker
   registration, and for affiliated broker-dealers: customer disputes
   (pending, settled, denied), terminations, regulatory events, financial
   disclosures (bankruptcy, judgments, liens).
6. **SEC enforcement:** search litigation releases, administrative
   proceedings, and SALI by firm names and each control person. Use EDGAR
   full-text search for the firm name in enforcement-related filings.
7. **FINRA disciplinary actions** for the BD affiliate and reps.
8. **State regulators** for the firm's main-office state and each state with
   five or more IARs (via NASAA contacts and state enforcement pages).
9. **Litigation:** note public court cases surfaced in the above. PACER
   searches cost money; ask the CIO first.

Record every search, including the ones with no results, in a search log.

## Employment-history signals

Even without disclosures, flag:

- Frequent moves (three or more firms in ten years) for a control person
- Prior employment at a firm that was expelled or had its registration revoked
- Gaps in registration history longer than a year
- A recent U5 termination marked "discharged" or "permitted to resign"

## Severity rubric

| Severity | Examples | Effect |
| --- | --- | --- |
| **Critical — automatic hold** | Any open SEC, FINRA, or state action against the firm or a control person; any criminal disclosure (felony, or misdemeanor involving investments, fraud, or theft) for a control person; any enforcement action finding a custody-rule violation; a bar or suspension of a control person | Stop. Notify the CIO the same day per `bip-invest-thesis-criteria` automatic holds. |
| **High** | Settled regulatory action against the firm in the last 10 years with a finding of fraud, misappropriation, or fiduciary breach; three or more customer complaints for one person in five years; a termination for cause of a current principal | CIO decision required before advancing |
| **Medium** | Settled regulatory action for books-and-records, filing, or marketing deficiencies; one or two settled customer disputes; inconsistent disclosure across ADV, 2B, and CRS | Advance with an open item for the data room |
| **Low** | Old (10+ years), resolved, minor events; denied complaints; personal financial events resolved | Note only |

When in doubt between two levels, choose the higher and explain.

## Output: `regulatory-report` — disciplinary section

1. **Summary line:** overall rating (Clean / Low / Medium / High / Critical)
   and the count of events by severity
2. **Event table:** party, CRD, source, date, authority, allegation, status,
   sanction, severity, citation
3. **Person table:** each control person and IAR with a disclosure count and
   highest severity
4. **Consistency findings** across ADV, 2A, 2B, CRS, IAPD, and BrokerCheck
5. **Employment-history flags**
6. **Search log** (source, query, date, result count)
7. **Data-room requests:** exam deficiency letters and responses (not public),
   pending complaints, regulatory correspondence, E&O and D&O claims

If any event is Critical, also post a comment on the deal issue mentioning the
CIO, stating only the fact and the citation.
