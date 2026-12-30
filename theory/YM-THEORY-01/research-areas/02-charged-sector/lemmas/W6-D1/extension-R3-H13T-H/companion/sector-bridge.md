# H13T-H R1: Character-resolved neutral Wilson bridge majorization

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416 | 30 December 2026 UTC

AI-assisted finite analytic research; v0.1; CC BY 4.0 manuscript. No independent review or continuum claim.

## Abstract and dependencies

We prove the character convolution and positive neutral-bridge product bound on the actual finite positive Wilson transfer kernel in the setting of H13T and H13T-F. This gives time-block damping and a sufficient path occupation criterion; it does not assert uniform physical bridge occupation. The predecessor H13T-D gives a static row bound that can now be sharpened in time.

## R1.H1: projection identity

Let μ be the invariant finite-lattice ground-state probability on spatial gauge configurations, R_g the measure-preserving center actions of G=(Z/2)^r, and k(x,y)>0 the Markov density, invariant under simultaneous R_g. Define χ: G→{−1,+1} a character, Pχf=|G|⁻¹Σ_g χ(g)f∘R_g, Kχ(x,y)=|G|⁻¹Σ_g χ(g)k(x,R_g y). Multiplying sums, use χ(g+h)=χ(g)χ(h), and count |G| ordered pairs with each sum. This gives Pχ²=Pχ. T commutes with Pχ by simultaneous invariance and invariance of μ. Changing y by R_g in the integral identifies TPχ with Kχ. Thus (TPχ)^m=T^m Pχ and the projected m-step kernel is Kχ^{*m}. In particular H=K0 is positive and stochastic, and K0,m=H^{*m}>0.

## R1.H2: bridge and contrast

Set c=|Kχ|/H≤1. For endpoints x,y, normalized neutral bridge density is ΠH_i/H^{*m}(x,y) relative to μ^(m−1). Applying the triangle inequality to the convolution gives |Kχ,m|/K0,m≤E_bridge Πc_i. This uses actual bridge conditioning rather than a product of independent marginals. Since Kχ transforms by a character under either endpoint twist and H is invariant, c and the bridge product descend to neutral orbit coordinates.

If pairs g,g+h for χ(h)=−1 have weights a,b whose ratio is in [1/K,K], then (K+1)|a−b|≤(K−1)(a+b) by expanding each sign case. Summing pairs gives c≤ρ=(K−1)/(K+1). The neutral bridge bound becomes ρ^m. For the finite Wilson seam of A edges, flipping signs alters the temporal integrand exponent by at most 2βA, so K≤exp(2βA), ρ≤tanh(βA). H13T-D also gives ρ≤ε/(2−ε) whenever its common-mass bound applies. These are actual finite endpoint comparisons.

For η∈(0,1), count N=|{i:c_i≤1−η}|. On N≥ℓ the product is≤(1−η)^ℓ; otherwise≤1. The bound E Πc≤P(N<ℓ)+(1−η)^ℓ follows. Obtaining a small conditional bridge probability in growing cubic weak coupling is the separate open task. The trivial deterministic bound tends to one at physical m~L if βA is large.

## Reproduction / scope

Run python3 experiments/check.py from the packet root (standard-library exact rational synthetic kernels; not physical sampling). See evidence/check.json and formal/BridgeBudget.lean, pair_contrast_scaled and product_majorant. The full projection/convolution and measure-theoretic bridge are analytic, not kernel-formalized. Both named helpers passed the exact audit at https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52697439641/job/163088517132 (Lean 4.19.0, pinned Mathlib, only propext, Classical.choice, Quot.sound). R2 applies these modes to actual neutral-fiber posterior odds; R1 is independently inspectable.

## References

K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Annals of Physics 110 (1978), 440–471, doi:10.1016/0003-4916(78)90039-8.

I. Manoharan, finite Wilson transfer #92, https://github.com/ilakkmanoharan/YangMillsResearch/pull/92; H13T-D #105, https://github.com/ilakkmanoharan/YangMillsResearch/pull/105; H13T-F #111, https://github.com/ilakkmanoharan/YangMillsResearch/pull/111. These are owner research dependencies.


Related distinct preceding batch: H13T-G, https://github.com/ilakkmanoharan/YangMillsResearch/pull/115; current R1/R2 bridge route does not rely on the circle theorem.

Review component: https://github.com/ilakkmanoharan/YangMillsResearch/pull/116 . Integrate once via the H13T-H parent (see its BATCH_REGISTRATION.json).
