---
name: icra-writing
description: Draft, restructure, or plan ICRA-style robotics, robot-learning, control, or algorithm-paper sections from claims, results, figures, notes, LaTeX snippets, or Chinese drafts. Use for abstracts, introductions, related work, methods, experimental evaluation, results and analysis, titles, contribution bullets, full manuscript outlines, baseline/ablation framing, and reviewer-risk self-review. Also trigger on Chinese requests such as ICRA论文写作、机器人论文写作、算法论文写作、写摘要、写引言、写方法、实验部分、论文框架、消融逻辑、baseline设计.
---

# ICRA Robotics / Algorithm Writing Router

Use this skill for argument construction, not just sentence polishing. It is
adapted from the router structure of `nature-writing`, but the default baseline
is ICRA / robotics / algorithm-paper writing.

## Routing Protocol

1. Read [manifest.yaml](manifest.yaml).
2. Read every file listed under `always_load`, especially
   `../_shared/core/icra-robotics-algorithm-baseline.md`.
3. Detect the manifest axes:
   - `paper_type`: default to `algorithmic` for robot-learning/control methods
     and `research` for broader empirical robotics papers.
   - `section`: abstract / intro / related-work / method / experiments /
     discussion / conclusion / title. Load only the requested section fragments.
   - `language`: `zh-to-en` for Chinese or mixed Chinese-English notes,
     otherwise `en`.
   - `journal`: default to `icra` for robotics, robot-learning, control,
     embodied AI, or AMP-LPPG / PaLSE workspace work.
4. State the detected axes in one short line before drafting.
5. Load only the matching fragments from the manifest. Do not load every file in
   `static/` or `references/`.
6. Draft through the ICRA evidence chain: claim -> baseline/ablation -> metric
   or figure -> boundary.

## ICRA-Specific Rules

- Keep the default baseline chain explicit. For AMP-LPPG / PaLSE, use
  `fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`.
- Treat `uniform AMP-LPPG / no-PaLSE` as the core PaLSE ablation unless the user
  changes the paper direction.
- Do not use `runs_smoke` as formal main-paper evidence unless the user
  explicitly re-approves it.
- Write simulation-only claims as simulation-only claims. Do not imply real-robot
  validation from simulated locomotion, plots, or trajectory arrays.
- For sections, prefer ICRA-style compactness over Nature-style broad framing.

## On-Demand References

Use the `references.on_demand` table in [manifest.yaml](manifest.yaml). Load the
shared ICRA baseline whenever a request touches baseline choice, ablation logic,
reviewer risk, PaLSE paper alignment, or conference framing.
