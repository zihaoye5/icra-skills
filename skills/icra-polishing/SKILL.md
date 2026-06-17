---
name: icra-polishing
description: Polish, translate, tighten, or structurally repair ICRA-style robotics, robot-learning, control, or algorithm-paper prose. Use for abstracts, introductions, related work, methods, experiments, results and analysis, discussion/limitations, titles, contribution bullets, LaTeX prose, baseline and ablation wording, reviewer-risk language, and Chinese-to-English academic drafts. Also covers LaTeX layout/typesetting checks for two-column conference papers when the user asks about figure placement, sparse pages, float issues, or final PDF polish.
---

# ICRA Robotics / Algorithm Polishing Router

Use this skill for publication-quality ICRA prose and light structural repair.
It is adapted from `nature-polishing`, but the default venue and evidence logic
are robotics / algorithm conference writing.

## Routing Protocol

1. Read [manifest.yaml](manifest.yaml).
2. Read every file listed under `always_load`, especially
   `../_shared/core/icra-robotics-algorithm-baseline.md`.
3. Detect the manifest axes:
   - `paper_type`: usually `algorithmic` or `research`.
   - `section`: abstract / intro / results / discussion / conclusion / title /
     methods. Skip only for free-floating prose.
   - `language`: `zh-to-en` when the draft is Chinese or Chinese-influenced
     English; otherwise `en`.
   - `journal`: default to `icra` for robotics, robot-learning, control,
     embodied AI, or AMP-LPPG / PaLSE workspace work.
4. State the detected axes in one short line.
5. Load only the matching fragments from the manifest.
6. Polish in this order: section role -> claim/evidence/boundary ->
   baseline/ablation naming -> sentence clarity -> LaTeX safety.

## ICRA-Specific Rules

- Preserve technical terms, equations, citation keys, labels, and LaTeX commands
  unless the user asks to change them.
- Do not inflate claims. "Near-oracle cross-task robustness" is not the same as
  "best on every task".
- Keep `fixed-weight AMP`, `uniform AMP-LPPG / no-PaLSE`, and `PaLSE` naming
  consistent for the current AMP-LPPG paper.
- Mark unsupported claims rather than polishing them into confident prose.
- For layout requests, compile and inspect the rendered PDF when possible; do not
  judge two-column layout from `.tex` alone.

## On-Demand References

Use the `references.on_demand` table in [manifest.yaml](manifest.yaml). Load the
shared ICRA baseline whenever a request touches baseline choice, ablation logic,
reviewer risk, PaLSE paper alignment, or conference framing.
