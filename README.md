# ICRA Codex Skills

ICRA / robotics / algorithm-paper Codex skills adapted from
[`Yuan1z0825/nature-skills`](https://github.com/Yuan1z0825/nature-skills.git).

These skills replace the original Nature / biomedical default baselines with
ICRA-oriented writing, review, figure, rebuttal, paper-reading, and
reproducibility workflows.

## Skills

| Skill | Purpose |
|---|---|
| `icra-writing` | Draft and restructure ICRA paper sections, outlines, contributions, baseline and ablation framing. |
| `icra-polishing` | Polish robotics/algorithm prose, LaTeX text, claim boundaries, and baseline wording. |
| `icra-reviewer` | Run strict ICRA-style mock reviews focused on novelty, method, baselines, ablations, metrics, and reproducibility. |
| `icra-figure` | Create or audit ICRA paper figures: framework diagrams, experiments, ablations, training curves, regret/efficiency plots. |
| `icra-reader` | Build bilingual, source-grounded readers for robotics/algorithm papers with method/baseline/ablation extraction. |
| `icra-response` | Draft or audit ICRA rebuttals and point-by-point reviewer responses. |
| `icra-reproducibility` | Draft or audit code/data/artifact/provenance statements and supplement planning. |

## Project Defaults

The shared baseline lives at:

`skills/_shared/core/icra-robotics-algorithm-baseline.md`

For the AMP-LPPG / PaLSE paper, the default evidence chain is:

`fixed-weight AMP -> uniform AMP-LPPG / no-PaLSE -> PaLSE`

Guardrails:

- `uniform AMP-LPPG / no-PaLSE` is the core PaLSE ablation.
- `runs_smoke` remains internal exploratory evidence unless explicitly re-approved.
- The central claim is near-oracle cross-task robustness without per-task fixed-weight tuning, not that PaLSE is always best.
- Simulation-only evidence must not be described as real-robot validation.

## Install Locally

From this repository root:

```bash
bash scripts/install_to_codex_skills.sh
```

Then restart Codex so the skills are picked up.

## Update From Local Codex Skills

If you edit the installed skills under `${CODEX_HOME:-$HOME/.codex}/skills`, sync
them back into this repository:

```bash
bash scripts/sync_from_codex_skills.sh
```

Then validate and commit:

```bash
ruby scripts/validate_skills.rb
git status
git add .
git commit -m "Update ICRA skills"
git push
```

## Validate

```bash
ruby scripts/validate_skills.rb
```

The validator checks:

- every skill has a valid `SKILL.md` frontmatter;
- skill names match folder names;
- manifest `always_load`, axis, and on-demand reference paths exist.

## Source

See [NOTICE.md](NOTICE.md) for source commit and adaptation notes.
