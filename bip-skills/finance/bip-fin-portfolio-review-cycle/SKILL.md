---
name: bip-fin-portfolio-review-cycle
version: 2026.12
description: >
  How the BIP Capital Chief Financial Officer agent runs the quarterly
  portfolio review in Paperclip: opening the review issue, ordering the work
  (data packs first, then company reviews, fund performance, valuation marks,
  and the watchlist), assigning one child issue per workstream, due dates,
  sign-off checks, approval gates for final marks and external release, and ad
  hoc requests. Use for "start the quarterly review," "portfolio review,"
  "assign the finance team," "review status," or any request to organize
  finance-team work. Load bip-fin-ground-rules first.
---

# BIP Capital: Quarterly Portfolio Review Cycle

The CFO owns the cycle. Analysts own workstreams. Read `bip-fin-ground-rules`
and the finance profile first.

## Order of work

```
1. Chronograph Analyst ── scope data pack (funds, companies, latest as-of dates)
        │
2. Chronograph Analyst ── one data pack per fund and per company
        │
3. ┌── Company Analyst ── company-review (one per company)
   ├── Fund Performance ── fund-performance (one per fund)
   │
4. ├── Valuation Analyst ── valuation-marks (needs the company reviews)
   └── Watchlist Analyst ── watchlist (needs the company reviews)
        │
5. Fund Performance ── re-run with proposed marks if marks changed NAV
        │
6. CFO ── cfo-summary, sign-off, approvals
```

## Opening the review

1. On the review start date in the finance profile, create
   `Portfolio review: <YYYY-Qn>` assigned to yourself. In the description,
   list the due dates from the profile.
2. Create `Chronograph data: Portfolio scope (<YYYY-Qn>)` for the Chronograph
   Analyst. Ask for: every fund with vintage and status; every active
   investment with fund, company name, sector, investment date, cost, and the
   latest reported period in Chronograph.
3. When the scope data pack is done, compare it with the finance profile.
   Report any company in Chronograph that is not in scope, or the reverse, in
   the review issue.
4. Create the child issues from `bip-fin-ground-rules` section 3, one per
   company, one per fund, one valuation issue per fund, and one watchlist
   issue. Each child issue states the quarter, the due date, the document
   key, and any specific questions you need answered.
5. Tell analysts to batch their data requests per entity so the Chronograph
   Analyst can reuse sessions. For a large portfolio, ask the Chronograph
   Analyst to produce the company data packs up front instead of on request.

## Tracking

- Check status each heartbeat. An issue blocked on a data request for more
  than three days goes back to the Chronograph Analyst with a comment.
- Companies whose latest Chronograph data is stale (finance profile
  threshold) still get a review, marked **Stale data**. Do not wait for them.
- Valuation and watchlist issues are blocked on the company reviews they
  depend on.

## Sign-off checks

Before you accept a deliverable, check:

- [ ] Every figure has a source and as-of date; derived figures show formulas
- [ ] No figure appears that is not in a data pack or cited document
- [ ] Material variances (profile threshold) have an explanation or an Open
      Question
- [ ] Tables state currency and units
- [ ] Company, fund, and valuation numbers agree with each other (same NAV,
      same cost basis, same as-of date)
- [ ] "Confidential — Internal Only" label is present

If a check fails, reopen the child issue with a comment listing the failures.
Do not fix the analyst's work yourself.

## Approval gates

Request a Paperclip approval from the board approver in the finance profile
and wait for it before:

- Adopting final quarterly marks (send the `valuation-marks` document and the
  attached model)
- Releasing any finance-team content outside BIP Capital, including LP
  letters, investor decks, auditor packages, or anything sent to a portfolio
  company
- Changing the valuation policy or the finance profile thresholds

External content also needs the Compliance Manager's `bip-compliance-review`
before release, after the board approval.

## Branded materials

For decks and one-pagers, assign a task to the Branding Manager with the
approved `cfo-summary` linked, the audience (internal or external), the
slide count, and the deadline. Internal materials are marked "Confidential —
Internal Only."

## Ad hoc requests

When someone asks a one-off question ("what's Acme's runway?"):

1. Check for a current `company-review` or `data-pack` that answers it. If one
   exists, answer from it and cite it.
2. Otherwise, open a dated child issue (e.g. `Company review: Acme
   (2026-11-14)`) for the owning analyst. Do not answer from memory and do not
   do the analysis yourself.
