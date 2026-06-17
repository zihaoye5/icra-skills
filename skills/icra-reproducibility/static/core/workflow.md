# ICRA reproducibility workflow and output format

## Workflow

1. Identify target venue, paper stage, and whether the user needs statement
   drafting, artifact audit, supplement planning, or repository planning.
2. Inventory every artifact supporting the main and supplementary claims: raw
   runs, configs, logs, processed tables, figure scripts, figures, checkpoints,
   models, videos/snapshots, source code, third-party data, and citations.
3. Classify each artifact route: `public repository`, `supplement`,
   `internal provenance`, `third-party restricted`, `request-only`,
   `not available yet`, or `not applicable`.
4. Choose a repository/identifier strategy before drafting text.
5. Draft concise code/data/artifact availability text with explicit mapping.
6. Add provenance notes for validation selection, held-out reporting, and
   checkpoint freeze points when relevant.
7. Run the artifact audit before finalizing.
8. Return ready-to-paste text plus unresolved fields the author must confirm.

## Output format

```text
Reproducibility / artifact statement
[ready-to-paste statement]

Artifact inventory actions
| Artifact | Supports | Route | Needed action | Missing fields |
|---|---|---|---|---|

Missing information / risk flags
- [specific flags or "None"]

中文核对
- [用中文列出作者需要确认的字段或 "无"]
```

When auditing an existing statement, lead with blocking issues first, then
provide a revised version.
