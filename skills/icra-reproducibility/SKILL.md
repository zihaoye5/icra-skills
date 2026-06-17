---
name: icra-reproducibility
description: Prepare, audit, or revise ICRA-style reproducibility, code availability, data availability, artifact, experiment-provenance, and supplemental-material statements for robotics, robot-learning, control, and algorithm papers. Use for repository plans, source-data tables, run manifests, checkpoint-selection provenance, code/data sharing sections, limitations, simulation-only evidence boundaries, and Chinese requests such as 代码可用性、数据可用性、复现声明、artifact checklist、实验可复现、补充材料规划.
---

# ICRA Reproducibility / Artifact Router

Use this skill to make evidence, code, data, and experiment provenance auditable
for an ICRA-style robotics or algorithm paper. It is adapted from `nature-data`,
but the default target is conference reproducibility rather than Nature data
availability.

## Routing Protocol

1. Read [manifest.yaml](manifest.yaml).
2. Read every file listed under `always_load`.
3. Inventory all claim-supporting artifacts: raw runs, processed tables,
   figures, scripts, checkpoints, configs, videos/snapshots, repositories, and
   third-party data.
4. Classify each artifact route: public repo, supplemental package, internal
   provenance only, third-party restricted, request-only, or not available.
5. Draft concise availability/provenance text and a missing-field checklist.
6. Do not invent URLs, DOIs, licenses, accession numbers, commit hashes, run IDs,
   or repository names.

## ICRA-Specific Rules

- Separate code, trained models/checkpoints, generated data, processed tables,
  figure scripts, and qualitative media.
- For AMP-LPPG / PaLSE, keep validation-selected / held-out reporting provenance
  explicit.
- Do not claim qualitative rollout media exists unless actual rendered images or
  videos are supplied.
- Treat simulation-only scope as a limitation, not a defect to hide.
- Preserve private paths in internal notes, but avoid exposing secrets or VM
  credentials in generated artifacts.

## Output

Return ready-to-paste statement text, artifact inventory actions, missing fields,
and a Chinese confirmation block when useful.
