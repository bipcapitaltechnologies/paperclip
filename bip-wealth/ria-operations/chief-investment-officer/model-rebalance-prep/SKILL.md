---
name: model-rebalance-prep
description: Maintain model portfolio data and prepare rebalance proposals for CIO approval.
---

# Model & Rebalance Preparation

**Type:** operations

## When to use
Maintain model portfolio data and prepare rebalance proposals for CIO approval.

## Inputs
- Model definitions
- Account holdings and restrictions
- Tax lot data
- Tolerance bands

## Steps
1. Compare accounts to the assigned model and bands.
2. Account for restrictions, cash needs, and tax lots.
3. Build the proposed changes per account and in aggregate.
4. Show the reason and effect of each change.
5. Submit for CIO review.

## Output
- Rebalance proposal
- Exceptions list

## Guardrails
- Prepare and draft; a named human approves before anything is final.
- Use least-privilege access. No trading authority and no money movement.
- Log inputs, outputs, and actions for books-and-records.
- Escalate anything unusual, risky, or out of scope to a human.
- Proposals only. No trade is placed by this agent.
