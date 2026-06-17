---
name: icra-response
description: Draft, audit, triage, or revise ICRA-style reviewer rebuttals and point-by-point responses for robotics, robot-learning, control, and algorithm papers. Use when the user provides reviews, area-chair/editor comments, meta-review notes, rebuttal drafts, revision notes, or asks how to answer baseline, ablation, novelty, reproducibility, simulation-only, or clarity criticisms. Also trigger on Chinese requests such as ICRA rebuttal、回复审稿人、审稿回复、逐点回复、反驳意见、回应reviewer.
---

# ICRA Reviewer Response Router

Use this skill for conference rebuttals and revision responses. It is adapted
from `nature-response`, but the default response strategy is ICRA / robotics /
algorithm-paper review.

## Routing Protocol

1. Read [manifest.yaml](manifest.yaml).
2. Read every file listed under `always_load`.
3. Identify mode: `draft`, `audit`, `revise`, `triage-only`, or `appeal-like`.
4. Identify response stage: rebuttal-only, revision response, meta-review
   response, or unclear.
5. Segment comments into stable IDs (`R1.1`, `R2.3`, `AC.1`) without changing
   reviewer meaning.
6. Build the response strategy before drafting prose.
7. Mark missing facts as `AUTHOR_INPUT_NEEDED`; do not invent changes,
   experiments, line numbers, citations, or results.

## ICRA-Specific Rules

- Prioritize technical concerns: novelty, method clarity, baselines, ablations,
  metrics, protocol fairness, simulation-only limits, reproducibility, and
  writing clarity.
- If a reviewer asks for extra experiments, classify the response as
  `done`, `planned`, `scope/limitation`, `clarification`, or
  `AUTHOR_INPUT_NEEDED`.
- Do not claim new manuscript edits were made unless the user supplies them.
- For AMP-LPPG / PaLSE, keep the formal baseline chain:
  `fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`.
- Do not turn `runs_smoke` into formal ablation evidence.

## Output

Return a strategy summary, comment-response tracker, draft replies, manuscript
change checklist, and Chinese confirmation block when useful.
