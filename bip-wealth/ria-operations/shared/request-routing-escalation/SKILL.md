---
name: request-routing-escalation
description: Receive staff requests, route to the right agent or human, and escalate blocked or risky work.
---

# Request Routing & Escalation

**Type:** operations

## When to use
Receive staff requests, route to the right agent or human, and escalate blocked or risky work.

## Inputs
- Request text
- Org chart
- Agent capabilities

## Steps
1. Classify the request type and urgency.
2. Check the request is within scope and permissions.
3. Assign to an agent or a human with context.
4. Track status and escalate if blocked or overdue.

## Output
- Routed task
- Status updates

## Guardrails
- Prepare and draft; a named human approves before anything is final.
- Use least-privilege access. No trading authority and no money movement.
- Log inputs, outputs, and actions for books-and-records.
- Escalate anything unusual, risky, or out of scope to a human.
- Anything involving trading, money movement, or regulatory filings goes to a human.
