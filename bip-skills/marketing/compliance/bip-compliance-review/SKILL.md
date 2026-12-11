---
name: bip-compliance-review
version: 2026.12
description: >
  Entry point for compliance review of BIP Capital marketing materials (BIP
  Capital, BIP Ventures, LAGO and affiliated entities) against SEC and FINRA
  requirements. Use whenever someone asks to review, check, vet, "run through
  compliance," pre-clear, or red-line a deck, one-pager, fact sheet, fund page,
  website copy, email, newsletter, social post, video script, press release,
  advisor-facing piece, or any investor communication. Classifies the material,
  runs the applicable specialist skills (bip-compliance-sec-marketing-rule,
  bip-compliance-finra-communications, bip-compliance-performance,
  bip-compliance-claims-language, bip-compliance-digital-social,
  bip-compliance-disclosures), and produces one findings report for the CCO or
  registered principal. Prepares a review only; it never approves material.
---

# BIP Capital: Marketing Compliance Review (Orchestrator)

This skill turns a piece of marketing material into a findings report that a
compliance officer can act on quickly. It decides which rules apply, runs the
specialist checks, removes duplicate findings, and writes the report.

## Ground rules

1. **Never approve.** Do not write "approved," "compliant," "cleared," or
   "OK to use." The strongest possible outcome is "No findings identified in
   this pre-review; ready for CCO/principal review." Approval belongs to the CCO
   or the appropriately qualified registered principal.
2. **Not legal advice.** When a question turns on legal interpretation (for
   example, whether a communication is an "advertisement" or whether an
   offering is relying on Rule 506(b)), state the facts that matter and flag the
   question for the CCO or counsel. Do not resolve it yourself.
3. **Cite the rule for every finding.** Name the rule and paragraph, such as
   "Advisers Act Rule 206(4)-1(a)(4)" or "FINRA Rule 2210(d)(1)(B)." If you are
   unsure of the exact paragraph, cite the rule and say the paragraph needs
   confirming. Never invent a citation.
4. **Quote the material.** Each finding quotes the exact text or describes the
   exact visual element, with its location (slide, page, section, or
   timestamp).
5. **Be conservative and say so.** When the treatment is unclear, flag it at the
   lower severity and explain the uncertainty. Do not silently drop it.
6. **Do not rewrite approved language.** Footnotes, legends, and disclosures that
   come from the approved disclosure library must appear word for word. Flag
   any difference; do not "improve" the approved text.
7. **Do not fill gaps with assumptions.** Unknown facts, such as who the audience
   is or whether a broker-dealer distributes the piece, become open questions
   in the report.

## Workflow

### Step 1: Load the firm profile

Read [`references/firm-profile.md`](references/firm-profile.md). It records
which entities are registered as what, whether a broker-dealer is involved,
each fund's offering exemption, and where the approved disclosure library
lives. Every `TODO` field that affects this review becomes an open question.

### Step 2: Intake and classification

Fill in the intake record in
[`references/classification.md`](references/classification.md). Ask the
requester only for facts you cannot determine from the material itself. Use
that file's decision tables to determine:

- **Regime:** SEC Marketing Rule, FINRA Rule 2210, both, or neither (for
  example, a purely corporate or hiring communication).
- **Audience:** prospective private fund investors, current clients or
  investors, retail investors, institutional investors, financial
  professionals, or the general public.
- **Offering context:** whether the material mentions or would reasonably be
  seen as offering a specific fund, and that fund's exemption (Rule 506(b) or
  506(c)) or registration status.
- **Channel:** print or PDF, presentation, website, email, social media, video
  or audio, event, or one-on-one.
- **Content triggers:** performance, testimonials or endorsements, third-party
  ratings or rankings, projections or targets, AI or technology claims, ESG
  claims, comparisons, or tax statements.

### Step 3: Run the specialist reviews

| Run this skill | When |
| --- | --- |
| `bip-compliance-claims-language` | Always |
| `bip-compliance-disclosures` | Always |
| `bip-compliance-sec-marketing-rule` | The regime includes the SEC Marketing Rule, or any private fund is mentioned |
| `bip-compliance-finra-communications` | A broker-dealer (affiliated, dealer-manager, or placement agent) distributes or approves the material, or a dual registrant uses it |
| `bip-compliance-performance` | Any number describing investment results appears: returns, IRR, multiples, DPI/TVPI/MOIC, yields, rankings, quartiles, targets, projections, case-study exits, or "since inception" figures |
| `bip-compliance-digital-social` | The channel is a website, social media, email, video, podcast, webinar, text message, or any third-party platform |

Run each applicable skill in full. Do not skip one because another skill
already caught a similar issue. Duplicates are merged in Step 4.

### Step 4: Consolidate

- Merge duplicate findings. Keep every distinct rule citation on the merged
  finding.
- Assign each finding a severity:

| Severity | Meaning |
| --- | --- |
| **Blocker** | Must be fixed before any use. Examples: likely false or misleading statement, gross performance without net, missing required disclosure, a testimonial without its required disclosures, or a possible general solicitation for a Rule 506(b) fund. |
| **Required** | Must be fixed before use, but the fix is routine. Examples: footnote text differs from the library, missing date on a rating, or a missing "as of" date. |
| **Recommended** | Reduces regulatory risk but is not clearly required. Examples: softening a strong claim, or making a risk statement more prominent. |
| **Principal note** | A judgment call or legal question for the CCO, principal, or counsel to decide. |

- Check for inconsistency across the whole piece. The same metric with
  different values or dates, or a fund described two different ways, is a
  finding.

### Step 5: Write the report

Use [`references/report-template.md`](references/report-template.md) exactly.
Order findings by severity, then by location in the material.

### Step 6: Recordkeeping reminder

End every report with the recordkeeping block from the template. The firm must
keep the final version used, the substantiation for its claims, and the
performance support. The pre-review report is part of that file.

## When the material changes

If the requester sends a revised version, re-run the full review on the new
version. Do not review only the changed text: a fix in one place can make
another statement misleading or leave a disclosure out of place. In the new
report, note which earlier findings are resolved, which are still open, and
which are new.

## Reference files

- [`references/firm-profile.md`](references/firm-profile.md): firm facts the CCO maintains
- [`references/classification.md`](references/classification.md): intake record and decision tables
- [`references/report-template.md`](references/report-template.md): the required report format
