# ICRA Robotics / Algorithm Paper Baseline

Use this baseline for ICRA-style robotics, robot learning, control, embodied AI,
and algorithm papers. It replaces Nature/biomedical defaults.

## Default Review Target

- Treat the target as a compact conference paper, usually LaTeX-first, with a
  tight main-paper page budget and a reviewer who scans for contribution,
  method clarity, fair baselines, ablations, and reproducibility.
- Prefer technical precision over broad-audience journal drama.
- Keep claims evidence-bounded. Do not infer real-robot validation from
  simulation evidence, and do not imply a method is universally best unless the
  experiments directly support that.

## Default Argument Spine

1. Problem setting: name the robotics task, environment, embodiment, and
   evaluation protocol before introducing the method.
2. Limitation of existing methods: explain the concrete algorithmic or
   deployment bottleneck, such as manual tuning, brittle scalarization,
   missing priority structure, poor cross-task transfer, or weak ablation
   evidence.
3. Proposed mechanism: describe the method module by module, with inputs,
   outputs, equations, pseudocode, and what changes relative to the baseline.
4. Experiments: connect each claim to a baseline, ablation, metric, and stress
   test. Avoid result narratives that only follow file names or chronology.
5. Limits: explicitly state simulation-only scope, missing real-robot evidence,
   limited task families, baseline gaps, and metric approximations when present.

When the task asks to emulate, audit, or learn from ICRA algorithm-improvement
papers, also load `icra-algorithm-improvement-patterns.md`. Use it for reward
design, training-schedule, learned-sampler, planner, imitation, and plug-in
module papers where the contribution is an algorithmic change rather than a
new robot platform.

## Baseline And Ablation Chain

For robotics/algorithm papers, organize evidence around a chain like:

- Established baseline: the widely understood or current deployment approach.
- Structural baseline: the same backbone with the proposed high-level structure
  but without the new adaptive mechanism.
- Proposed method: the final method with the claimed mechanism enabled.
- Oracle or tuned upper reference: optional, used only when it is clearly
  defined and not treated as a deployable method.

The main ablation should remove the claimed contribution while keeping the
backbone and training protocol as comparable as possible.

## AMP-LPPG / PaLSE Project Anchor

When working inside `/Users/a1234/Documents/AMP_LPPG_projects`, use this local
anchor unless the user overrides it:

- Current title: `PaLSE: Progress-Aware Lexicographic Subproblem Exploration
  for Adversarial Motion Prior Learning with Lexicographic Policy Gradients`.
- First-level structure: `Abstract`, `Introduction`, `Related Work`, `Method`,
  `Experimental Evaluation`, and `Results and Analysis`.
- Baseline chain: `fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`.
- Core ablation: `PaLSE vs uniform AMP-LPPG / no-PaLSE`.
- Do not use `runs_smoke` as formal main-paper ablation evidence unless the
  user explicitly re-approves it.
- Central claim: near-oracle cross-task robustness without per-task fixed-weight
  tuning, not "PaLSE is always best".
- Evidence boundary: simulation-only evaluation unless real-robot evidence is
  later supplied; qualitative rollout snapshots/videos must not be claimed if
  only trajectory arrays are available.
- Protocol phrasing: checkpoints are selected on validation and then frozen for
  held-out reporting. Treat this as fairness/provenance unless the user asks to
  elevate it.

## ICRA Figure Defaults

Prioritize:

- A method/framework figure before dense quantitative plots.
- A compact experimental-design table or schematic when tasks, characters,
  seeds, and protocols are otherwise hard to scan.
- Main result plots that answer one claim each: trade-off, task-wise ablation,
  worst regret, training dynamics, or robustness.
- Vector output for LaTeX whenever practical: SVG/PDF first, PNG only for
  raster previews or rendered simulation snapshots.

## Output Discipline

Before drafting or revising, identify:

- section or artifact being produced;
- claim being supported;
- baseline or ablation involved;
- evidence file, figure, table, or missing input;
- boundary that must be stated to avoid overclaiming.
