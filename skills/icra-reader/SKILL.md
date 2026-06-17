---
name: icra-reader
description: Build source-grounded Chinese-English Markdown readers for ICRA, robotics, robot-learning, control, embodied-AI, and algorithm papers from PDF, DOI, arXiv, publisher HTML, or pasted text. Use for full-paper reading, bilingual translation, figure/table-aware paper notes, algorithm/baseline/ablation extraction, literature reading for Related Work, and Chinese requests such as 精读论文、论文翻译、ICRA论文阅读、机器人论文精读、算法论文解读、图文对应、中英文对照.
---

# ICRA Robotics / Algorithm Paper Reader

Use this skill to build a full-paper bilingual Markdown reader, not a summary.
It is adapted from `nature-reader`, but the default reading lens is robotics and
algorithm-paper structure.

## Routing Protocol

1. Read [manifest.yaml](manifest.yaml).
2. Read every file listed under `always_load`.
3. Detect the source format: `pdf-text`, `scanned-pdf`, `html`, `doi-arxiv`, or
   `pasted-text`.
4. State the detected source format in one short line.
5. Load only the matching source-format fragment.
6. Build `paper.md`, `source_map.json`, `translation_notes.md`, and `assets/`
   when the task requires a full reader.

## ICRA Reading Lens

While translating and anchoring source blocks, preserve a technical ledger for:

- task/environment/robot embodiment;
- method modules and equations;
- baselines and ablations;
- metrics and protocol;
- datasets, simulators, seeds, checkpoints, and evaluation split;
- limitations, real-robot/simulation boundary, and reproducibility clues.

Do not degrade into a summary-only output unless the user explicitly asks for a
summary. If constraints prevent full processing, create a draft reader and mark
missing pages, figures, tables, OCR uncertainty, or copyright limits.
