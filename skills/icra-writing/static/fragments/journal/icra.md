# ICRA Conference Writing Fragment

Use this fragment when drafting ICRA, robotics, robot-learning, control, or
algorithm-paper sections.

## Venue Stance

- Write for expert robotics reviewers who care about technical novelty,
  reproducibility, fair comparison, ablation design, and whether the method
  solves a real robotics bottleneck.
- Prefer compact claims and explicit experiment design over broad impact prose.
- Keep page budget in mind. Avoid long journal-style motivation chains.

## Section Defaults

- Abstract: problem, gap, method mechanism, evidence headline, boundary.
- Introduction: robotics setting, bottleneck, why prior baselines are
  insufficient, method idea, contribution bullets, and evidence preview.
- Related Work: organize by technical lineage, not by broad scientific field.
- Method: define notation, objectives, algorithm module, pseudocode, and what
  changes relative to the baseline.
- Experiments: state tasks, baselines, ablations, metrics, seeds/checkpoints,
  and evaluation protocol before results.
- Results and Analysis: answer claim blocks, not chronological experiments.

## Baseline Language

Use `baseline -> ablation -> proposed method` language precisely:

- A baseline is a competing or established method.
- An ablation removes one claimed mechanism while keeping the rest comparable.
- An oracle/tuned reference is not a deployable method unless it would be
  available before evaluation.

For AMP-LPPG / PaLSE work, keep the chain:

`fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`.

## Claim Boundaries

- Avoid "first" unless the literature review supports it.
- Avoid "outperforms all baselines" when the real claim is robustness,
  reduced regret, or less tuning.
- Separate simulation results, rendered rollout evidence, and real-robot
  validation.
