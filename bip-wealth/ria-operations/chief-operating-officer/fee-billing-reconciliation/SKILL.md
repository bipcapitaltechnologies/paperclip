---
name: fee-billing-reconciliation
description: Prepare fee calculations and flag discrepancies for the controller.
---

# Fee & Billing Reconciliation

**Type:** operations

## When to use
Prepare fee calculations and flag discrepancies for the controller.

## Inputs
- Fee schedules
- Custodian billing data
- Household groupings

## Steps
1. Calculate expected fees.
2. Reconcile to the custodian and billing records.
3. List variances with likely causes.
4. Prepare a summary for the controller.

## Output
- Reconciliation report
- Variance list

## Guardrails
- Prepare and draft; a named human approves before anything is final.
- Use least-privilege access. No trading authority and no money movement.
- Log inputs, outputs, and actions for books-and-records.
- Escalate anything unusual, risky, or out of scope to a human.
- Prepares only. Controller approves before billing is submitted.
