# ICRA response workflow and output format

## Accepted inputs

The skill may receive reviewer reports, meta-review / area-chair comments,
editor notes, rebuttal drafts, manuscript change notes, figure/table lists,
author notes in Chinese or English, and relevant manuscript excerpts.

If reviewer boundaries or comment segmentation are ambiguous, flag the ambiguity
instead of inventing reviewer structure.

## Workflow

1. Identify task mode: `draft`, `audit`, `revise`, `triage-only`, or
   `appeal-like`.
2. Identify response stage: rebuttal-only, revision response, meta-review
   response, or unclear.
3. Extract area-chair/meta-review instructions first (`AC.1`), then reviewer
   comments (`R1.1`, `R1.2`, `R2.1`).
4. Classify each item by topic, severity, action label, missing input, readiness
   state, and risk.
5. Create a response strategy summary before drafting prose.
6. Draft responses using preserved reviewer comments unless the mode is
   `triage-only` or `appeal-like`.
7. Map each claimed change to manuscript section, figure, table, supplement,
   citation, or explicit placeholder.
8. Flag missing author input rather than fabricating details.
9. Run QA for completeness, traceability, factuality, tone, and unresolved risk.
10. Return the package with readiness: `ready_to_submit`,
    `draft_with_placeholders`, `needs_author_input`, or `blocked`.

## Output format

```text
Response strategy summary
- Response stage:
- Overall posture:
- Major risks:
- Suggested ordering:

Comment-response tracker
| ID | Reviewer concern | Topic | Severity | Proposed action | Missing author input |
|---|---|---|---|---|---|

Draft response
[reviewer-readable English response]

Manuscript change checklist
- [specific changes or placeholders]

Missing information / risk flags
- [specific unresolved items or "None"]

中文核对
- [when useful]
```
