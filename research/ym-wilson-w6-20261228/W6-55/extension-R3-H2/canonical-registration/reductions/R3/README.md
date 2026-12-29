# W6-55.R3 — 4. R3: stochastic matching and Ward identity

**Scope:** Analytical statement or conditional implication; not newly kernel-verified.

Original source: [manuscript.md](https://github.com/ilakkmanoharan/YangMillsResearch/blob/64ebfdae786d222891bf1a0c7b9e0f9fafce76c2/theory/YM-THEORY-01/research-areas/06-relativistic-reconstruction/lemmas/W6-55/packet/manuscript.md) (Git blob `a93023ed9259881d9215720566e163e24a904c4a`).

## Original mathematical argument (verbatim)

For random interpolated smooth fields whose sampled links coincide with the Wilson links, if the random consistency constant C has uniformly bounded expectation at fixed physical loop length, the expected error is $O(a)$ by the preceding deterministic bound. Alternatively, for a loop sequence require directly that the sum of L2 norms of actual link mismatches tends to zero; Minkowski and unitarity give the same conclusion for bounded normalized traces. These are explicit sufficient conditions; neither a matching interpolation nor such uniform bounds has been established for actual Wilson configurations. For smeared composite observables and several insertions, control product errors by corresponding moment bounds and ensure compatible renormalization.

At finite cutoff Haar integration by parts for a smooth cylinder F and smooth link vector field Phi gives $E[D_\Phi F]=-E[F(\operatorname{div}\Phi+D_\Phi\log w)]$, with w the positive Wilson density. This is an exact Ward identity (finite compact configuration manifold, no boundary). It does not show that its score equals the infinitesimal coordinate rotation response. The a^{-1} normalization can enlarge local score bounds as a decreases. One needs distributional cancellation against renormalized test observables, including contact terms, not simply pointwise smallness of a classical defect. Yang--Mills gradient flow supplies a relevant renormalization framework at positive flow time; passing to zero flow time with uniform rotation and moment estimates is separate and not proved here. See H. Suzuki, *Energy-momentum tensor from the Yang--Mills gradient flow*, arXiv:1304.0533, and L. Giusti and M. Pepe, *Energy-momentum tensor on the lattice: non-perturbative renormalization in Yang--Mills theory*, arXiv:1503.07042.

## Numbered hypotheses / proof targets

- [R3.H90](hypotheses/R3.H90.md)
- [R3.H1](hypotheses/R3.H1.md)

- [R3.H2 — post-reconstruction local one-field density (conditional analytic proof; Lean candidates unexecuted)](hypotheses/R3.H2.md)
