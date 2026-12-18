---
name: portfolio-drift-monitoring
description: Monitor accounts for drift, cash, concentration, and tax-loss opportunities and alert advisors.
---

# Portfolio Monitoring & Alerts

**Type:** operations

## When to use
Monitor accounts for drift, cash, concentration, and tax-loss opportunities and alert advisors.

## Inputs
- Custodian and portfolio data
- Model targets
- Tolerance bands

## Steps
1. Compare holdings to target allocations.
2. Flag drift, excess cash, and concentration.
3. Identify possible tax-loss harvesting candidates.
4. Send an alert with data and context.

## Output
- Alert report

## Guardrails
- Prepare and draft; a named human approves before anything is final.
- Use least-privilege access. No trading authority and no money movement.
- Log inputs, outputs, and actions for books-and-records.
- Escalate anything unusual, risky, or out of scope to a human.
- Alerts only. No trading authority. Advisor decides.
