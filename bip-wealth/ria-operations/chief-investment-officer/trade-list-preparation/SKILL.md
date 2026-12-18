---
name: trade-list-preparation
description: Prepare trade lists for human review, with checks for restrictions, tax impact, and best-execution notes.
---

# Trade List Preparation

**Type:** operations

## When to use
Prepare trade lists for human review, with checks for restrictions, tax impact, and best-execution notes.

## Inputs
- Approved rebalance proposal
- Restrictions
- Tax lots
- Custodian trading rules

## Steps
1. Convert the approved proposal into a draft trade list.
2. Check restricted lists, wash-sale risk, and minimums.
3. Estimate tax impact where applicable.
4. Verify totals and cash balance.
5. Send to the trader or CIO for review and execution.

## Output
- Draft trade list
- Check results

## Guardrails
- Prepare and draft; a named human approves before anything is final.
- Use least-privilege access. No trading authority and no money movement.
- Log inputs, outputs, and actions for books-and-records.
- Escalate anything unusual, risky, or out of scope to a human.
- Never executes or submits trades.
