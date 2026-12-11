---
name: bip-invest-ic-memo
version: 2026.12
description: >
  Writes the BIP Capital investment committee (IC) memo for an RIA acquisition
  or minority-stake target by synthesizing the target profile, regulatory
  report, financial DD, valuation, and ops and compliance DD documents into a
  recommendation. Covers the memo structure, the recommendation and risk
  framing, and the handoff to the Marketing Branding Manager for a branded IC
  deck. Use for "IC memo," "investment memo," "write up the deal,"
  "recommendation," "IC deck," or preparing a board decision. Load
  bip-invest-thesis-criteria first.
---

# BIP Capital: Investment Committee Memo

The IC memo is the CIO's recommendation. It synthesizes the analysts' work; it
does not repeat it. Each section links to the workstream document that
supports it.

## Before you write

Confirm these documents exist on the deal issue and are complete:
`target-profile`, `regulatory-report`, `financial-dd`, `valuation`, and (for
Full DD) `ops-compliance-dd`. If one is missing or has unresolved open
questions, say so in the memo's Open Items section. Do not fill the gap
yourself.

## Structure

Write the memo as the `ic-memo` document on the deal issue. Target four to six
pages.

1. **Header:** firm legal name, CRD, SEC number, stage, date, author, and
   "CONFIDENTIAL — INTERNAL ONLY"
2. **Recommendation (one paragraph):** Proceed / Proceed with conditions /
   Pass, the proposed transaction type, and the valuation range
3. **Firm snapshot (table):** AUM, accounts, clients, AUM per client, client
   mix, employees, advisers, offices, custodians, founded, ownership, scorecard
   total
4. **Investment thesis (3–5 bullets):** why this firm, why now, and how it fits
   BIP Capital's strategy
5. **Financial summary:** revenue, revenue mix, normalized EBITDA and EBOC,
   margins, organic growth, client concentration, retention
6. **Valuation and structure:** range, method, comps used, proposed structure
   (cash, earnout, rollover), and the key sensitivities
7. **Key risks and mitigants (table):** risk, severity (High/Medium/Low),
   evidence, mitigant, and whether it is a condition to close
8. **Regulatory and compliance summary:** disclosures, exam and enforcement
   history, compliance program assessment
9. **Key-person and succession:** who the business depends on and how they are
   retained
10. **Integration considerations:** custodian, technology, brand, staff
11. **Open items and conditions:** what must be resolved before LOI and before
    close
12. **Sources:** links to each workstream document

## Writing rules

- Lead with the recommendation. A board member who reads only section 2
  should know what you want and why.
- State facts with citations and label estimates.
- Present the bear case honestly. If a risk is serious enough to change the
  recommendation, it belongs in section 2.
- No promissory or performance language ("will generate," "guaranteed").
- Use plain language and define acronyms the first time (EBOC, AUM, CRD).

## Board decision

After the memo is complete, request a Paperclip approval from the board
approver with a link to the memo and the exact decision requested. Record the
outcome on the deal issue.

## Handoff to the Marketing Branding Manager

When the board wants an IC deck or a one-pager:

1. Create an issue assigned to the Marketing Branding Manager titled
   `IC deck: <Firm>` that links the `ic-memo` document.
2. State the audience (**internal IC** or **external**), the slide count, and
   the deadline.
3. Specify the sections and the tables and charts to build (snapshot, revenue
   mix, growth chart, valuation range, risk table).
4. For **internal** decks: the Marketing Branding Manager uses
   `bip-capital-pptx-brand` and marks every slide "Confidential — Internal Only."
5. For **external** use (LPs, co-investors, the public): this needs a board
   approval first, and the content must pass `bip-compliance-review` and
   `bip-compliance-sec-marketing-rule` (and `bip-compliance-performance` if any
   performance figure appears). Remove all data-room information the CIO has
   not cleared.
6. Review the draft deck against the memo for accuracy before it goes anywhere.
