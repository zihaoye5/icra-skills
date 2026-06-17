# ICRA Conference Polishing Fragment

Use this fragment when polishing ICRA, robotics, robot-learning, control, or
algorithm-paper prose.

## Style Target

- Compact, technical, and reviewer-readable.
- Prefer direct verbs: `formulate`, `derive`, `allocate`, `evaluate`, `ablate`,
  `measure`, `select`, `freeze`, `compare`.
- Avoid journal-style grand significance unless the sentence is tied to a
  concrete robotics bottleneck.
- Keep sentences short enough for two-column IEEE reading, but do not enforce a
  Nature-style 30-word limit mechanically.

## Required Checks

1. Identify the section and claim.
2. Check whether the sentence overstates evidence.
3. Check that baselines and ablations are named consistently.
4. Check that metrics describe what they actually measure.
5. Preserve LaTeX notation and citation keys exactly unless the user asks to
   edit them.

## Baseline And Ablation Wording

- Use `fixed-weight`, `uniform`, `no-PaLSE`, `proposed`, `held-out`, and
  `validation-selected` consistently when those terms appear in the source.
- Do not turn `near-oracle cross-task robustness` into `best on every task`.
- Do not promote exploratory or smoke runs into formal ablation evidence.

## Common Repairs

- Replace broad claims with mechanism-specific claims.
- Replace vague "performance" with the metric: regret, relative efficiency,
  task return, style return, transport efficiency, success, or robustness.
- Move protocol details out of inflated results sentences and into setup or
  provenance prose when appropriate.
