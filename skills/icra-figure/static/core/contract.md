# ICRA figure contract before plotting

A paper figure is a visual argument. Before generating or editing code, define
the evidence contract below.

## Backend selection is a blocking gate

If the user has not explicitly chosen Python or R in the current request or
provided a clearly language-specific input file/workflow, ask one concise
question: **Python or R?** Then stop and wait for the user's answer. Do not
generate mock data, write scripts, create figures, or choose Python/R by
default.

Only recommend a backend when the user explicitly asks you to choose. State the
reason and proceed with that backend.

## The selected backend is exclusive

Once Python or R is selected, every plotting script, preview image, SVG/PDF/PNG
export, QA render, and visual workaround must be produced by that same backend.
The non-selected language may only be used for non-visual file inspection or
data conversion.

## The seven-point ICRA contract

1. Core conclusion: write the claim the figure must defend.
2. Evidence chain: map each panel to a unique claim, baseline, ablation, or
   protocol point.
3. Figure role: classify as `framework`, `experimental design`, `main result`,
   `ablation`, `training dynamics`, `qualitative evidence`, or `supplement`.
4. Baseline chain: name the methods in reviewer-readable order.
5. Metric semantics: define exactly what the y-axis or table field measures.
6. Paper constraints: set one-column/two-column width, font size, panel labels,
   caption needs, and LaTeX export format.
7. Review risk: state what the figure might overclaim or fail to show.

The chart serves the scientific logic. Aesthetic polish is subordinate to
making the result clear, defensible, and auditable.
