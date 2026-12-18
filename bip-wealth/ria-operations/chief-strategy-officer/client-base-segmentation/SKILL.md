---
name: client-base-segmentation
description: Segment the firm's client households by assets, revenue, profitability, life stage, service tier, and source to reveal concentration, ideal-client fit, capacity drag, and wealth-transfer risk.
---

# Client Base Segmentation

**Type:** analysis

## When to use
Use during a firm assessment, when defining an ideal client profile or niche, when re-pricing or re-tiering service, or when sizing capacity.

## Inputs
- Household-level extract from CRM and custodian (AUM, annual revenue, tier, advisor, tenure, primary client age, generation, occupation or niche tag, referral source, services used)
- Fee schedule and service tier definitions
- Time or cost-to-serve estimates by tier, if available

## Steps
1. Clean the extract: one row per household, related accounts merged, and test and closed accounts removed. Reconcile total AUM and revenue to the firm's reported totals within 1%. Report any variance above that.
2. Build AUM bands appropriate to the firm (for example under $500k, $500k to $1M, $1M to $3M, $3M to $10M, $10M+) and show the count, AUM, and revenue share for each band.
3. Concentration: the percentage of revenue from the top 10 and top 20 households, and a Pareto curve.
4. Profitability: revenue per household against an estimated cost-to-serve per tier. Flag below-minimum and unprofitable households.
5. Life stage and wealth transfer: primary client age distribution, the AUM held by clients aged 75+, and the share of households with heirs engaged with the firm (if tracked).
6. Niche and source: share by occupation or niche tag and by acquisition source (referral, center of influence, marketing, acquisition).
7. Define the **ideal client profile**: the segments with the highest revenue per household, best retention, best fit with the firm's expertise, and greatest referral activity.
8. Summarize the implications (capacity freed by re-tiering, growth segments, retention risk segments) for strategy work.

## Output
- Segmentation exhibit pack (tables and charts), aggregated only
- Ideal Client Profile one-pager
- Implications list for the SWOT and the options work

## Quality checks
- Totals reconcile to reported AUM and revenue
- Segment rules are written down so they can be reproduced next year
- Output contains no household-identifiable data
- Small segments (fewer than 5 households) are combined so individual clients can't be identified

## Guardrails
- Prepare and draft; a named human approves before anything is final or shared outside the strategy team.
- Cite a source and an as-of date for every number. Label estimates and assumptions as estimates and assumptions.
- Use only public or firm-provided information. Never obtain competitor information through deception, pretexting, or a former employee's confidential knowledge.
- No performance promises, guarantees, or client-identifiable data in strategy materials. Aggregate client data before it leaves the analysis.
- Read-only access. No trading authority, no money movement, no outreach to clients, prospects, competitors, or acquisition targets.
- Log inputs, outputs, and sources for books-and-records.
- Escalate anything unusual, risky, confidential, or out of scope to a human.
