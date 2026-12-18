---
name: firm-strategic-assessment
description: Diagnose the wealth advisory firm's current strategic position across financial health, growth engine, client base, service model, talent and succession, operations and technology, brand, and risk, producing a scored baseline and fact base.
---

# Firm Strategic Assessment

**Type:** analysis

## When to use
Use at the start of a strategic planning cycle, an annual refresh, before an acquisition or partnership decision, or whenever leadership asks 'where do we stand?'

## Inputs
- 3 to 5 years of P&L and balance-sheet data (revenue by type, compensation, operating expenses, margin)
- AUM/AUA history and flows by custodian (beginning AUM, net new assets, market movement, ending AUM)
- Household-level CRM extract (AUM, revenue, service tier, advisor, tenure, age, source of referral), to be aggregated
- Headcount, roles, compensation structure, advisor ages and ownership
- Service model, fee schedule, technology stack, Form ADV Part 2A
- Prior plans, client survey or NPS results, and leadership interviews

## Steps
1. **Financial health:** revenue and growth by source (advisory, planning, tax, other); fee yield in basis points (revenue / average AUM); operating margin; compensation as a percentage of revenue; revenue and profit per professional. Show the trend for each.
2. **Growth engine:** split AUM change into market movement and organic growth. Organic growth rate = (new client assets + existing client additions - withdrawals - lost clients) / beginning AUM. Show new clients per year by source and the client retention rate (by count and by AUM).
3. **Client base:** run `client-base-segmentation`, and summarize concentration, profitability by tier, and the age and wealth-transfer exposure.
4. **Service model and value proposition:** what each tier gets, how it compares to the stated promise, capacity (households per lead advisor, per service team), and the evidence on client experience.
5. **Talent and succession:** org chart, roles, advisor age profile, key-person dependencies, the next-generation pipeline, and the equity and ownership structure.
6. **Operations and technology:** core stack (CRM, planning, portfolio management, custodial, billing), integration gaps, manual workload hot spots, and AI readiness. Reuse `workflow-audit` and `ai-readiness-assessment` outputs if they exist.
7. **Brand and market presence:** niche clarity, digital presence, referral and center-of-influence network strength, and thought leadership.
8. **Risk and compliance posture:** open findings, key-person, cyber, vendor concentration, and regulatory change exposure. Get this from the Chief Compliance Officer Agent's reports and do not assess it independently.
9. Score each dimension 1 to 5 against a stated rubric (1 = critical weakness, 3 = adequate, 5 = clear advantage). Give the evidence for each score, and list strengths and weaknesses as inputs to `swot-tows-analysis`.
10. List data gaps and the assumptions you made because of them.

## Output
- Firm Strategic Assessment (deck or memo): executive summary, a scorecard across the 8 dimensions, one exhibit per dimension, a strengths and weaknesses list, and data gaps
- Fact base workbook with every metric, its formula, source, and as-of date

## Quality checks
- Organic growth is separated from market movement
- Metrics are defined once and calculated the same way across years
- No client names or account numbers in the deliverable
- Every score has evidence; no score is based on opinion alone
- Benchmarks are cited with source, year, and peer group definition, or marked 'no benchmark available'

## Guardrails
- Prepare and draft; a named human approves before anything is final or shared outside the strategy team.
- Cite a source and an as-of date for every number. Label estimates and assumptions as estimates and assumptions.
- Use only public or firm-provided information. Never obtain competitor information through deception, pretexting, or a former employee's confidential knowledge.
- No performance promises, guarantees, or client-identifiable data in strategy materials. Aggregate client data before it leaves the analysis.
- Read-only access. No trading authority, no money movement, no outreach to clients, prospects, competitors, or acquisition targets.
- Log inputs, outputs, and sources for books-and-records.
- Escalate anything unusual, risky, confidential, or out of scope to a human.
