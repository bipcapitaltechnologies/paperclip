---
name: bip-invest-pipeline-management
version: 2026.12
description: >
  How the BIP Capital Chief Investment Officer agent runs the RIA deal
  pipeline in Paperclip: stage definitions (Sourced, Screened, Preliminary DD,
  Full DD, IC, LOI, Closed/Passed), entry and exit criteria for each stage,
  creating the deal issue and analyst child issues, approval gates for outreach
  and LOIs, the weekly pipeline report, and recording pass decisions. Use for
  "start DD on," "advance," "pass on," "pipeline status," "what's in the
  pipeline," "weekly pipeline report," or assigning work to the investment
  analysts. Load bip-invest-thesis-criteria first.
---

# BIP Capital: Deal Pipeline Management

The CIO owns the pipeline. Analysts own workstreams. Read
`bip-invest-thesis-criteria` and the thesis profile first.

## Stages

| Stage | Entry criteria | Work in this stage | Exit to next stage |
| --- | --- | --- | --- |
| **Sourced** | Firm appears in a screen | None beyond the screen row | CIO selects it for a profile |
| **Screened** | `target-profile` complete | Sourcing writes the profile | Score ≥ minimum and no automatic hold |
| **Preliminary DD** | CIO opens the deal issue | Regulatory runs the full public-record review; Financial DD estimates revenue and a valuation range from public data | No red flags; CIO decides to seek outreach |
| **Full DD** | Board approved outreach **and** an NDA is signed | All four analysts work the data room | All workstream documents complete |
| **IC** | `ic-memo` drafted | CIO presents to the board | Board decision recorded |
| **LOI** | Board approved LOI terms | Outside counsel and principals negotiate (outside this team) | Signed or abandoned |
| **Closed / Passed** | Final outcome | Record the reason | — |

A firm can move to **Passed** from any stage. Record the stage, the reason,
and the date in the deal issue. Never delete a deal issue; passed deals are
useful when a firm comes back to market.

## Opening a deal

1. Create the deal issue `DD: <Firm legal name> (CRD <number>)` assigned to
   yourself. Put the scorecard total and the stage in the description.
2. Create one child issue per workstream, each assigned to one analyst:
   - `Regulatory review: <Firm>` → Regulatory & SEC Filings Analyst
   - `Financial DD: <Firm>` → Financial DD Analyst
   - `Ops & compliance DD: <Firm>` → Ops & Compliance DD Analyst (Full DD only;
     public-data-only reviews are thin, so open this at Full DD unless the
     thesis profile says otherwise)
3. In each child issue, state the stage, the questions you need answered, the
   due date, and the document key the analyst writes (see the table in
   `bip-invest-thesis-criteria` section 3).
4. Regulatory goes first in Preliminary DD. Financial DD can start in parallel
   but must incorporate the regulatory findings before it finishes.

## Approval gates

Request a Paperclip approval from the board approver in the thesis profile
before any of these. Do not proceed until it is approved.

- Any outreach to a target firm or its people (including through a banker)
- Signing or requesting an NDA
- Sharing BIP Capital's interest, valuation, or terms with anyone outside
- Submitting an LOI or term sheet
- Releasing any investment-team content for external use (route through
  Marketing and the `bip-compliance-*` skills)

The approval request states: the firm, the stage, the scorecard total, the
top three reasons to proceed, the top three risks, and exactly what action is
being approved.

## Weekly pipeline report

Every week, post a `pipeline-report` document on the standing pipeline issue:

1. Count by stage, and change since last week
2. One line per active deal: firm, CRD, AUM, score, stage, days in stage, next
   step, owner, blocker
3. Deals that have been in one stage for more than 30 days, with the reason
4. Passed this week, with reasons
5. Decisions needed from the board

Keep it to one screen. Link deal issues rather than repeating their content.

## Quality checks before advancing a stage

- Every number in the stage's documents has a source citation
- The regulatory review is complete before anything moves past Preliminary DD
- Open questions are listed, not hidden
- Estimates are labeled
