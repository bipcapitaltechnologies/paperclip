---
name: client-service-request-triage
description: Handle routine client service requests by preparing the forms and checks for staff approval.
---

# Client Service Request Triage

**Type:** operations

## When to use
Handle routine client service requests by preparing the forms and checks for staff approval.

## Inputs
- Client request
- Custodian forms
- Account data

## Steps
1. Identify request type (address change, distribution, document request).
2. Verify the request through required authentication steps.
3. Prepare forms and note risks (e.g., unusual wire).
4. Hand to staff for approval and submission.

## Output
- Prepared request package
- Risk flags

## Guardrails
- Prepare and draft; a named human approves before anything is final.
- Use least-privilege access. No trading authority and no money movement.
- Log inputs, outputs, and actions for books-and-records.
- Escalate anything unusual, risky, or out of scope to a human.
- Cannot move money or submit to custodian. Possible fraud indicators go to a human immediately.
