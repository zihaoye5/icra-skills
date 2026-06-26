---
name: icra-reviewer
description: Simulate strict ICRA, robotics, robot-learning, control, or algorithm-paper reviewer assessments from the referee perspective. Use for pre-submission review, reviewer-risk audit, novelty/technical-soundness/baseline/ablation/reproducibility critique, ICRA readiness checks, mock reviews, and Chinese requests such as ICRA审稿人视角、机器人论文预审、模拟审稿、论文风险检查、baseline审查、消融审查. Ground the review only in supplied manuscript/material and local project evidence.
---

# ICRA Reviewer Assessment Skill

Use this skill to produce reviewer-style assessment, not author rebuttal. If the
user wants point-by-point replies after receiving reviews, use `icra-response`.

## Default Stance

- Assess as ICRA/robotics reviewers, not Nature journal editors.
- Ground the assessment only in the manuscript, notes, figures, tables, code
  evidence, and local project artifacts supplied or explicitly read.
- Focus on `technical novelty`, `algorithm clarity`, `baseline fairness`,
  `ablation completeness`, `experimental protocol`, `metric validity`,
  `reproducibility`, and `paper clarity`.
- Return three reviewer reports plus a cross-review synthesis unless the user
  asks for a shorter audit.
- Do not invent reviewer identities, institutions, citations, experiments,
  line numbers, or figure details.

## Workflow

1. Identify input scope and assessment boundary.
2. Extract the shared fact base: task, method, main claim, baselines, ablations,
   metrics, experiments, visible limitations, and missing materials.
3. Check the ICRA baseline chain. For AMP-LPPG / PaLSE, verify
   `fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`.
4. If the manuscript is an algorithm-improvement paper, audit it against the
   pattern in `../_shared/core/icra-algorithm-improvement-patterns.md`: concrete
   robotics failure mode, precise module change, structural baseline, isolated
   ablation, simple headline figure, and bounded claims.
5. Evaluate evidence support and reviewer risk.
6. Generate three reports with different emphasis:
   - Reviewer 1: novelty and positioning.
   - Reviewer 2: method correctness and reproducibility.
   - Reviewer 3: experiments, baselines, ablations, metrics, and clarity.
7. Generate a cross-review synthesis with accept/reject risk, strongest fixes,
   and what must not be overclaimed.
8. Run a groundedness QA pass.

## Output Format

```text
Review setup
- Input scope:
- Assessment boundary:
- Shared claim summary:
- Visible evidence base:
- Missing materials affecting confidence:

Reviewer 1
- Overall assessment:
- Strengths:
- Major concerns:
- Technical questions:
- Baseline/ablation concerns:
- Recommendation posture:

Reviewer 2
[Same structure]

Reviewer 3
[Same structure]

Cross-review synthesis
- Consensus strengths:
- Consensus risks:
- Highest-leverage fixes:
- Claims to soften or remove:
- ICRA readiness readout:
```

## ICRA Red Lines

- Do not treat simulation-only results as real-robot validation.
- Do not promote exploratory `runs_smoke` evidence into formal ablations.
- Do not say PaLSE is always best when the supported claim is near-oracle
  cross-task robustness.
- Do not ask for impossible experiments without distinguishing must-fix,
  nice-to-have, and limitation-only items.

## Related Files

- Read `../_shared/core/icra-robotics-algorithm-baseline.md` for the default
  ICRA robotics/algorithm baseline and AMP-LPPG / PaLSE anchor.
- Read `../_shared/core/icra-algorithm-improvement-patterns.md` when judging
  reward-design, training-schedule, imitation, planning, learned plug-in module,
  or PaLSE-style algorithm-improvement papers.
- Use the existing `references/qa-checklist.md` only as a generic groundedness
  check; ignore Nature-specific editorial-fit criteria unless the user asks for
  a Nature-style review.
