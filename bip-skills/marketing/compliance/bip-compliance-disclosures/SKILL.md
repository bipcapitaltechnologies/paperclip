---
name: bip-compliance-disclosures
version: 2026.12
description: >
  Checks that BIP Capital marketing materials contain every required disclosure,
  legend, and footnote for their content, that each is clear and prominent and
  placed near the claim it qualifies, and that approved disclosure text
  (including the top-quartile DPI footnote and other performance footnotes)
  appears word for word as in the approved disclosure library. Use on every
  marketing review (always run by bip-compliance-review), or on its own when
  someone asks "what disclosures does this need?" or "is the footer right?".
---

# Disclosures Review

This skill answers three questions about each piece of material:

1. **Completeness:** does the content trigger a disclosure that is missing?
2. **Prominence and placement:** can a reader actually see each disclosure and
   connect it to the claim it qualifies?
3. **Exactness:** does the approved text appear word for word?

## Source of approved text

The approved disclosure library is named in the firm profile
(`bip-compliance-review/references/firm-profile.md`, section 5).

- **If the library is available:** compare every disclosure character by
  character, ignoring only line breaks and the layout changes listed in the
  "Allowed variations" section below.
- **If the library is not available:** check completeness and prominence only.
  Add a **Principal note** stating that exactness could not be checked. Never
  treat text in the material as approved because it looks right.
- **Never write, paraphrase, shorten, or "improve" approved disclosure text.**
  If a disclosure is missing, name the library entry that is needed. If there
  is no library entry for it, say that the CCO needs to supply approved
  language.

## Step 1: Build the trigger list

Use [`references/disclosure-triggers.md`](references/disclosure-triggers.md).
For each trigger found in the material, list the disclosure it requires and
where that disclosure should appear.

## Step 2: Check completeness

For each required disclosure, record whether it is present, missing, or
partial. A missing disclosure that a rule requires is a **Blocker**. A missing
disclosure required by firm policy only is **Required**.

## Step 3: Check prominence and placement

Rules that require "clear and prominent" disclosure (testimonials,
endorsements, third-party ratings, predecessor performance) and the general
balance standards (SEC Rule 206(4)-1(a)(4); FINRA 2210(d)(1)(A) and (C)) mean
that a disclosure does not count if readers cannot reasonably notice it.

Check each disclosure for the following:

- **Proximity:** it is on the same slide, page, or screen as the claim it
  qualifies, not only on a final disclosures page. Testimonial and endorsement
  disclosures belong with the testimonial itself.
- **Legibility:** the type size is readable in the format used (judge printed
  pages, projected slides, and mobile screens separately), with enough
  contrast against the background. Light grey text on a dark brand background
  is a common problem.
- **Linking:** each footnote marker in the body has a matching footnote, and
  each footnote has a marker.
- **Duration (video):** on screen long enough to read, or spoken aloud.
- **Not buried:** a disclosure that contradicts or qualifies the headline must
  not be hidden in dense legal text.

## Step 4: Check exactness

For each disclosure that has a library entry:

- Quote the material's version and the library version.
- Mark every difference: added words, removed words, changed numbers or dates,
  changed defined terms, changed punctuation that changes meaning.
- **Any difference in a performance footnote is Required at minimum.** This
  includes the top-quartile DPI footnote, which the brand guide requires
  "word-for-word as provided." A difference that changes meaning (for example,
  "net" changed to "gross," a changed date, or a removed qualifier) is a
  **Blocker**.

### Allowed variations

Unless the library entry says otherwise, these do not count as differences:

- line breaks and paragraph wrapping;
- font and color, as long as the legibility check passes;
- footnote numbering or symbols; and
- filling in a field the library marks as variable, such as `<as-of date>` or
  `<fund name>`, as long as the filled-in value is correct and consistent with
  the rest of the material.

## Step 5: Check dates and data in disclosures

- Each "as of" date in a disclosure matches the date of the data it refers to.
- Every named fund, provider, benchmark, and vintage in a footnote matches the
  body of the material.
- The rating date and period, and the provider, in a third-party rating
  disclosure match the rating shown.

## Output

Return findings in the format of
`bip-compliance-review/references/report-template.md`. For exactness findings,
show the library text and the material's text side by side, with the
differences marked.
