# ICRA Algorithm-Improvement Patterns

Use this reference when an ICRA robotics, robot-learning, control, or planning
paper claims a method improvement: objective design, reward shaping, training
schedule, learned sampling, planner search, imitation mechanism, or a plug-in
module that improves an existing pipeline.

## 1. Sample Set And Lessons

| Paper pattern | Core lesson for skills |
|---|---|
| `Benchmarking Potential Based Rewards for Learning Humanoid Locomotion` | Reward formulation and tuning robustness can be the main ICRA contribution if the evaluation isolates reward variants, scaling sensitivity, and humanoid-control metrics. |
| `Sim-to-Real Learning of All Common Bipedal Gaits via Periodic Reward Composition` | A compact objective-design mechanism can carry the paper when each reward component maps to a physical behavior and transfer protocol. |
| `HumanMimic` | Humanoid adversarial imitation should show the robot-control problem, retargeting/imitation pipeline, adversarial loss design, transitions, and qualitative behavior evidence. |
| `Learning Vision-Based Bipedal Locomotion for Challenging Terrain` | Multi-module robot-learning papers need an early pipeline figure that makes perception, prediction, control, training, and deployment roles visible. |
| `Reinforcement Learning for Robust Parameterized Locomotion Control of Bipedal Robots` | Parameterized RL papers should define the command space, robustness mechanism, domain randomization, and behavior coverage before results. |
| `Learning Bipedal Robot Locomotion from Human Movement` | Motion-imitation papers need to account for retargeting, style preservation, task behavior, and qualitative rollout evidence, not only aggregate scores. |
| `Learning Sampling Distributions for Robot Motion Planning` | A learned plug-in module should state what standard algorithm is unchanged, what distribution/module is learned, and what guarantees or fallback behavior remain. |
| `Batch Informed Trees (BIT*)` | Classic algorithm papers make the bottleneck, unifying insight, algorithm steps, theoretical properties, and baseline comparisons explicit. |

## 2. Algorithm-Improvement Writing Style

Use this order unless the user gives a stronger structure:

1. **Physical or robotics failure mode first.** Start from the robot-control,
   planning, imitation, deployment, or evaluation bottleneck, not from a generic
   optimizer slogan.
2. **Precise algorithmic change second.** State what component changes and what
   remains fixed: reward, priority, scheduler, sampler, critic, planner graph,
   representation, controller, or deployment pipeline.
3. **Structural baseline third.** Compare against the same backbone without the
   new mechanism whenever possible.
4. **Mechanism evidence after outcome evidence.** Put the main success metric
   first, then show learning curves, allocation traces, ablations, or diagnostic
   plots that explain why the mechanism works.
5. **Bound claims to the validation setting.** Separate simulation evidence,
   real-robot deployment, qualitative rollouts, and theoretical guarantees.

## 3. Method Section Checklist

For a method or algorithm section, extract or write:

- input/output contract for each module;
- baseline pipeline before modification;
- new module/equation/pseudocode and its trigger condition;
- what stays unchanged relative to the baseline;
- computational or training overhead when relevant;
- assumptions, fallback behavior, or preserved guarantees;
- one sentence linking the mechanism to the robotics failure mode.

For learned plug-ins, be explicit that the module improves a pipeline rather
than replacing the entire algorithm unless that is actually true.

## 4. Experiment And Figure Pattern

An ICRA algorithm-improvement paper usually needs:

- a method/framework figure before dense quantitative plots;
- an experimental-design table mapping research question, claim, baseline,
  metric, and figure/table;
- a headline plot that answers one reviewer-facing question;
- a structural ablation that removes only the claimed mechanism;
- task-wise or scenario-wise breakdown to show the method is not tuned for one
  setting;
- a mechanism plot only after the main outcome is clear;
- qualitative robot behavior or rollout evidence when visual motion quality,
  imitation, safety, or deployment realism is part of the claim.

Prefer bar charts for final comparisons, small multiples for task-wise
breakdowns, and line plots for training dynamics. Avoid figures that require
the reviewer to decode file names, run IDs, or internal experiment chronology.

## 5. Reviewer-Risk Red Flags

Flag these during writing, polishing, reviewing, or figure audits:

- the "algorithm" is described as a result trend rather than a module;
- the baseline does not share the same backbone or training budget;
- the ablation removes multiple factors at once;
- reward weights, scheduler parameters, or checkpoints look tuned per task but
  are described as a single deployable setting;
- the paper claims robustness without task-wise failure analysis;
- simulation-only evidence is worded like real-robot deployment;
- qualitative behavior is claimed without snapshots, videos, or rollout assets;
- the method figure hides the exact component that is new.

## 6. AMP-LPPG / PaLSE Mapping

For the current AMP-LPPG / PaLSE manuscript, map the sample-paper lessons this
way:

- Robotics failure mode: fixed AMP task/style scalarization does not transfer
  reliably across tasks.
- Baseline pipeline: fixed-weight AMP.
- Structural baseline: uniform AMP-LPPG / no-PaLSE.
- Proposed mechanism: PaLSE changes subproblem allocation from uniform to
  task-progress-aware.
- What stays fixed: task/style rewards, discriminator, task-first priority
  order, and LPPG projection machinery.
- Central ablation: PaLSE vs uniform AMP-LPPG / no-PaLSE.
- Safe claim: near-oracle cross-task robustness without per-task fixed-weight
  selection.
- Unsafe claim: PaLSE is universally best or validated on real robots unless
  such evidence is supplied.

Recommended Fig. 1 panels:

1. fixed AMP scalarization and task-dependent weight sensitivity;
2. AMP-LPPG task-first projection;
3. PaLSE task-progress-aware subproblem allocation;
4. evaluation on held-out humanoid-control tasks.
