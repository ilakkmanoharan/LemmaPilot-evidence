# H13T-G — Physical winding posterior concentration
Finite analytic results, genuine lower-dimensional uniform Wilson criterion, six exact scoped Lean declarations accepted. Four-dimensional physical estimates remain open.
- Editable manuscripts: manuscript.md and companion/*.md; PDFs under pdf/.
- Run `python3 experiments/check.py` (Python 3 with scipy; tested scipy 1.17.0); expected evidence/check.json. Exact rational checks distinguished from floating diagnostics.
- Run Lean at the exact toolchain/mathlib pin with `lake update; lake exe cache get; lake env lean formal/PosteriorBudget.lean`. Actual recorded audit in evidence/KERNEL_RECEIPT.json.
- `sha256sum -c SHA256SUMS` verifies the immutable packet. Rendering sources provided.
- Dependencies: H13T-F #111, H13T-A #95, H13T-B #98; original W6-D1 #11.
