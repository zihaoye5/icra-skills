---
name: icra-figure
description: Create, revise, audit, or polish ICRA-style robotics and algorithm-paper figures in Python or R, including method/framework diagrams, experimental-design schematics, ablation plots, training curves, task-wise comparisons, regret/efficiency bars, robustness plots, and LaTeX-ready SVG/PDF outputs. Use for paper figures, scientific plots, robotics visualization, algorithm diagrams, two-column figure layout, figure legends, and Chinese requests such as ICRA配图、机器人论文图、算法框架图、实验图、消融图、训练曲线、论文作图. If the backend is not explicit, ask "Python or R?" before drawing.
---

# ICRA Robotics / Algorithm Figure Router

Use this skill for paper-facing figures, not exploratory dashboards. It is
adapted from `nature-figure`, but the default visual contract is ICRA-style
robotics / algorithm evidence.

## Routing Protocol

1. Read [manifest.yaml](manifest.yaml).
2. Read every file listed under `always_load`.
3. Resolve the backend as a blocking gate:
   - `python`: matplotlib / seaborn.
   - `r`: ggplot2 / patchwork / ComplexHeatmap.
   - If the user has not chosen and did not ask you to choose, ask exactly:
     `Python or R?`
4. Load only the selected backend fragment.
5. Before plotting, write the figure contract: core conclusion, panels, baseline
   or ablation, metric, dimensions, export format, and review risk.
6. Render, inspect, and export with the selected backend only.

## ICRA-Specific Defaults

- Prefer framework figures, experimental-design summaries, ablation bars,
  task-wise comparisons, regret/efficiency plots, and training curves.
- For AMP-LPPG / PaLSE, keep the comparison chain
  `fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`.
- Do not create qualitative rollout panels unless actual rendered snapshots or
  videos are supplied.
- Export vector graphics for LaTeX whenever possible: SVG/PDF first, PNG/TIFF
  only for previews or raster evidence.
- Check that text remains readable in IEEE two-column width.

## On-Demand References

Use [manifest.yaml](manifest.yaml) to load backend, chart-type, pattern, and QA
references only when needed. Ignore Nature demo galleries unless the user
explicitly asks to inspect legacy source material.
