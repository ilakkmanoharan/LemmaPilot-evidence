# LemmaPilot P versus NP research claims

Ilakkuvaselvi Manoharan · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Independent Researcher, Naperville, Illinois, USA · December 6, 2026

P versus NP remains open. This write-up indexes 23 principal research claims. Lean-proved means Lean checked the stated result in its specified model. Lean-proved, conditional marks a verified implication with hypotheses that remain relevant. Computational check marks an executable observation. Open marks a claim still to be established.

[SciLayer paper](https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register) · [Project write-up](https://ilakk-manoharan.vercel.app/projects/lemmapilot/p-versus-np#claim-register) · [Lean and research files](https://github.com/ilakkmanoharan/LemmaPilot/tree/976fa28bb0f7f5009b1f2be19f96544b46733d45/research)

## The route to P = NP

1. **Lean-proved · Exact search rules.** Boolean splitting, unit propagation, disjoint-component solving, sign-preserving renaming, and certified clause additions preserve SAT semantics under their stated conditions.
2. **Lean-proved · TM2 verifier adapter.** The adapter checks the original polynomial witness bound, rejects overlong witnesses, forwards the exact verifier payload on acceptance, and handles empty input.
3. **Lean-proved, conditional · Cook–Levin bridge.** A polynomial-time dense-tableau-to-canonical-3-SAT converter and a polynomial-time canonical 3-SAT decider imply P = NP in the pinned Lean model. Both hypotheses remain open in this development.
4. **Open · General solver.** The proposed neural-guided solver still needs end-to-end correctness and termination, a polynomial bound on search events, and a polynomial bound on total charged work for arbitrary 3-SAT.

## Splitting, caching, and work

5. **Lean-proved · Parallel exhaustive search.** A fully expanded depth-n binary search has 2^n leaves. If a worker checks at most one leaf per round, W workers and T rounds satisfy WT ≥ 2^n.
6. **Lean-proved, conditional · Fixed-order caching.** A supplied order with boundary size b over m rounds generates at most 1 + 2m·2^b tasks under the stated frontier rules.
7. **Lean-proved · Explicit CNF projection.** A selector projection has a linear-size shared circuit, while an equivalent CNF over just the retained variables needs at least 2^m clauses in the checked family. Dependent constraints must share the same hidden assignment.
8. **Lean-proved · Learning and cache reuse.** Entailed clauses preserve models. Mutual subsumption after sound learning certifies a merge. Resolution exposes implication paths hidden by ternary padding. Exact semantic comparison with an empty-clause formula decides UNSAT.
9. **Lean-proved, conditional · Supplied decomposition.** The checker and table solver are correct under the supplied-certificate interface. For T nodes and maximum bag size w, the checked work models bound scan joins by 4T·2^(2w) and trie joins by 6T·2^w. Separate RAM bounds cover parts of the execution.
10. **Lean-proved, conditional · Scheduling and cache work.** With K possible keys and local, comparison, and scheduling costs L, C, and S, the abstract run costs at most (1 + 2K)(L + KC + S). The stated quadratic premises yield 6c(n+1)^6.
11. **Lean-proved · Connected labelled-key lower bound.** A 3n+4-clause family forces at least 2^n exact labelled keys for the specified selector-first policy with unit propagation and component decomposition.
12. **Lean-proved · Renaming collapse and repair.** The original family's 2^n final labelled residuals share one key under sign-preserving renaming. Asymmetric tags restore at least 2^n keys with adaptive choice among selectors and arbitrary clause and literal reordering.
13. **Lean-proved · Core-first bypass.** The width-three pigeonhole replacement is unsatisfiable. Assigning just the core variables exposes a conflict. A depth-k core-first binary request tree has at most 2^(k+1) − 1 requests, independent of selector padding.

## Resolution, RUP, and DRAT

14. **Lean-proved · Guarded proof replay.** The checked compilation, slicing, and trimming preserve the refutation within the budget A + (M + 1)·2^s. The lower-bound transfer concerns the combined budget.
15. **Lean-proved · Pigeonhole DAG resolution.** Repeated restrictions preserve the required derivation structure. Unary pigeonhole formulas require at least 2^m inference lines when m ≥ 1 and 144m ≤ n. The development also checks extensions to specified bounded-fan-in semantic rules.
16. **Lean-proved · RUP additions with fresh variables.** For a additions, the checked projection yields 2^m ≤ a·n(n+1) under the stated conditions, and a ≥ 2^⌊n/288⌋ for n ≥ 9216.
17. **Lean-proved · RAT and DRAT.** RAT pivot repair preserves satisfiability. Fixing a fresh pivot can invalidate RAT projection. The same unary pigeonhole family has a checked Cook-style DRAT refutation with at most 12n^4 additions.

## Tseitin cores and adaptive search

18. **Lean-proved · Odd cores and charge collisions.** Odd total charge makes the Tseitin CNF unsatisfiable. Cubic incidence gives width-three clauses. For a fixed deleted edge set, equal labelled charges correspond to even-incidence disagreement. Two checked histories on the 32-vertex fixture reach the same labelled residual.
19. **Lean-proved, conditional · Surviving histories and alignments.** Expansion and bridge accounting bound the surviving histories under the partition hypotheses. For a fixed labelled residual, alignments to a key inject into its charge-preserving automorphisms. A rigid residual has at most one alignment per labelled pattern.
20. **Lean-proved, conditional · Forest rank and contraction.** With m assigned edges, n contracted buckets, c components, and known bucket totals, a fixed alignment has at most 2^(m−n+c) histories. Contracted nullity equals the nullity after augmenting the original deleted-edge graph with a spanning tree in each contracted bucket.
21. **Lean-proved, conditional · Conditional key count.** With b guaranteed forks, at most 2^a alignment classes per key, and nullity at most q, there are at least 2^(b−a−q) keys if a+q ≤ b. Under the deletion bookkeeping, the exponent equals r−a−g, where r is forest rank and g counts bridge steps.
22. **Computational check · Benchmarks and finite census.** CPU simulations measured scheduling, cache costs, and branching-order effects. On the 32-vertex fixture, all 17,296 three-edge deletion patterns had distinct surviving graph structures, one structural alignment each, and zero forest nullity.
23. **Open · Every adaptive splitter.** A growing expander family with a positive linear r−a−g margin for every adaptive splitter with decomposition and renaming has yet to be established. P versus NP remains open.
