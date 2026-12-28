---
title: "Exact Parity Cylinders and Mechanical-Word Complexity: A Kernel-Checked AR-E6 Supplement"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "27 December 2026 (CT) | AR-E6-FORMAL v0.2"
geometry: margin=0.85in
fontsize: 10pt
---

AI-assisted mathematical research preprint; not peer reviewed. This supplement preserves the original AR-E6 paper and narrows the boundary between analytical proofs and verified declarations. It does not claim to solve Collatz or assert priority for classical parity-cylinder or mechanical-word facts.

# Abstract

For the actual shortcut Collatz function, we formalize finite parity cylinder uniqueness, congruence of endpoints, constructive growth estimates, finite pigeonhole collision, eventual periodicity from periodic parity, rational lower mechanical-periodicity, and the nested-threshold factor-count reduction. Thirty discrete Lean declarations are checked with core Lean 4.19.0. The finite label hypothesis of at most $L+1$ distinguishable factors forces an exact repeated integer state, with explicit length $L=6(n+1)$. We connect this result to the full analytic mechanical-word argument and identify which real-analysis and symbolic cycle obligations are not yet checked.

# 1. Definitions and research questions

Define $S(n)=n/2$ if $n$ is even, and $(3n+1)/2$ otherwise; $x_j=S^j(n)$ for $n>0$. Let $e_j=x_j\bmod 2$. A length-$L$ factor at $i$ consists of $e_i,\ldots,e_{i+L-1}$. Its complexity $p(L)$ is the number of different factors occurring over all $i\ge0$.

1. AR-E6-F01: Can parity-prefix uniqueness be proved for actual integer iterates, not an abstract affine proxy?
2. AR-E6-F02: Can fixed-seed growth and finite factor collisions be established constructively?
3. AR-E6-F03: Can rational periodicity and phase threshold counting be separated into checked combinatorial lemmas?
4. AR-E6-F04: Which parts of the cyclic balanced-word argument, asymptotic complexity estimate and global cycle exclusion remain outside the formal development?
5. CIRAC-08/09: Can rotation arc recurrence be coupled to integer cylinders strongly enough to exclude an arbitrary injective orbit? This remains open.

# 2. Exact cylinders (F01)

If starts $x\le y$ share the first $k$ parity bits, let $o$ count their ones. Induction on $k$ using the even and odd formulas preserves order and gives

$$2^k(S^k(y)-S^k(x))=3^o(y-x).$$

As powers of 2 and 3 are coprime, $2^k\mid y-x$ and $3^o\mid S^k(y)-S^k(x)$. In particular, a given length-$k$ parity factor identifies at most one integer start in $[0,2^k)$. This applies to two iterates of the same orbit, without assuming independence or nonoverlapping factors. The whole chain is Lean-checked for actual natural-number iterates. Distinct colliding starts outside the interval are not ruled out.

# 3. Fixed-seed growth and finite factor collision (F02)

For every natural number $x$, $2(S(x)+1)\le3(x+1)$. Iteration implies

$$2^j(x_j+1)\le3^j(n+1).$$

If $3^J(n+1)<2^{L+J}$, then for every $0\le j\le J$, $x_j<2^L$, by multiplying the growth bound by $2^{J-j}\le3^{J-j}$. If the $J+1$ factors starting there can be labeled by fewer than $J+1$ labels (equal labels must imply equal factors), finite pigeonhole and F01 yield two equal integer states.

**Constructive cutoff.** Take $k=2(n+1)$ and $L=3k$. Since $2\cdot3^3=54\le64=4^3$, induction proves $2^k3^L\le4^L$. Also $2^k\ge k+1$, so $3(n+1)<2\cdot2^k$. Multiplication yields

$$3^{L+1}(n+1)<2\cdot4^L=2^{L+(L+1)}.$$

With $J=L+1$, at most $L+1$ labels for length-$L$ factors suffice to force a repeat among the first $L+2$ states. Thus any orbit satisfying $p(L)\le L+1$ for every $L$ repeats. In fact it suffices at the explicit length above. The bound is intentionally coarse and not a numerical performance claim. All statements in this section are kernel-checked.

When $x_i=x_j$ and $i<j$, determinism gives $x_{i+t}=x_{j+t}$ for every $t$. If the entire parity tail has period $q$, the starts $x_0,x_q$ share every finite prefix. Taking any $L$ with both below $2^L$ yields $x_q=x_0$ by F01. Both statements are formalized.

# 4. Mechanical-word phase bound (F03)

For $0\le\alpha\le1$ and real $\rho$, a lower mechanical tail has bits $b_j=\lfloor(j+1)\alpha+\rho\rfloor-\lfloor j\alpha+\rho\rfloor$. For a starting phase $t=\{i\alpha+\rho\}$ and indices $1\le j\le L$, define threshold indicators $u_t(j)=1$ if $t+\{j\alpha\}\ge1$, else 0. The cumulative count up to $j$ equals $\lfloor j\alpha\rfloor+u_t(j)$, and the factor is obtained by successive differences starting with count 0.

All such threshold vectors are nested coordinatewise by phase order. Their number of true indicators lies in $0,\ldots,L$. Two nested vectors with equal counts coincide in every coordinate: any strict extra true coordinate would increase the count. Therefore each count labels at most one factor and $p(L)\le L+1$; duplicates and boundary phases cause no problem. Ceiling words have the corresponding ordered threshold convention, with zero-phase treated via the opposite half-open interval.

The nested-vector count, inclusion monotonicity, equality, label construction, and repeat theorem are kernel-checked. The real-floor formula and its instantiation for arbitrary real phases are analytical here, not checked in Lean. Applying F02 analytically, any mechanical tail repeats. In the irrational case, its limiting frequency is $\alpha$, by telescoping the floors and division by length. An eventually periodic word has rational limiting frequency. Hence it cannot be an eventual irrational mechanical tail.

For the rational slope $p/q$ with integral intercept numerator $r$ and $q>0$, define $A_j=\lfloor(pj+r)/q\rfloor$ and $b_j=A_{j+1}-A_j$. Integer division gives $A_{j+q}=A_j+p$, hence $b_{j+q}=b_j$. Lean checks this exact definition and shows an actual orbit with these bits satisfies $S^q(n)=n$. It checks period, **not** that the orbit reaches 1. For general real intercept with rational slope, the lower convention equals an integral intercept numerator after replacing $q\rho$ by its floor; the analogous upper convention uses a ceiling and endpoint adjustment. These extensions are analytical.

# 5. Asymptotic and cyclic exclusion boundaries (F04)

The same finite inequality yields the original AR-E6B lower bound on the complexity of an injective fixed-seed trajectory: for any $c<\ln2/\ln(3/2)$ take $J=\lfloor cL\rfloor$. For all sufficiently large $L$, the growth condition holds, so $p(L)\ge J+1$. It follows that $\liminf p(L)/L\ge\ln2/\ln(3/2)$. This limiting step remains analytical, while the exact finite inequality is now checked. The subexponential and polynomial growth refinements in AR-E6 likewise remain analytic conditional statements.

For a positive shortcut cycle with a length-$P$ word and $o$ odd steps, its affine denominator is $D=2^P-3^o>0$; each rotation numerator is a multiple of $D$. If two rotations differ only by an adjacent transposition, the numerator difference is $2^a3^b$. Coprimality forces $D=1$. The modulo-eight contradiction excludes $P\ge3$, leaving $1,2$. The 2026-12-25 AR-E6 checks the arithmetic implications from the swap certificate. Its analytic balanced-word proof constructs a rational mechanical word via the prefix discrepancy and adjacent rotations via coprime phases. The new periodicity lemma supplies a reusable step toward formalizing that argument, but the general balanced-to-mechanical representation, coprime rotation construction and full realized-word numerator identity have not yet been kernel-checked end to end.

These results never force arbitrary parity factors to be low-complexity, mechanical or cyclically balanced. A binary sequence can have high complexity; a rational periodic word need not be balanced. Neither unrestricted cycle exclusion nor universal divergence exclusion is proved.

# 6. CIRAC integration and next research questions

The irrational angular recurrence on accelerated odd states, established in CIRAC v0.1, has a state-dependent correction. Under hypothetical divergence, its Fourier estimate and uniform recurrence to fixed logarithmic arcs are necessary conditions. The shortcut parity-cylinder result here is an independent arithmetic obstruction. No statement asserts that rotation recurrence implies low parity complexity: that missing implication would need a genuinely new argument or a different joint arithmetic obstruction.

Next: (i) formalize arbitrary floor and ceiling phase decoding and irrational density, (ii) formalize cyclic balance representation and the coprime adjacent-swap construction for actual parity rotations, (iii) derive the liminf bound in Mathlib, and (iv) seek an unconditional obstruction linking logarithmic arcs and integer residues. A proof of unrestricted Collatz convergence requires both arbitrary competing-cycle and arbitrary divergent-orbit exclusion.

# 7. Reproducibility and publication

Run `lean lean/ARE6Formal.lean` with Lean 4.19.0; thirty printed axiom reports contain only standard Lean foundational axioms (propext, Quot.sound, Classical.choice). No sorry/admit or custom axioms. Run `python3 tests/regression.py` for deterministic finite checks; these are consistency tests, not a universal proof. Exact sources, toolchain, logs, checksums and status register are included. The original AR-E6 manuscript, timestamp and proof CI remain unchanged. This supplement and CIRAC are separate milestone records, with author attribution, AI assistance and publication scope clearly marked. CC BY 4.0 intended for eligible preprints, subject to venue metadata and published-record checks.

# References

1. I. Manoharan, *Multiscale Record-Context Packing and Cyclic Swap Obstructions*, 25 December 2026, AI-assisted preprint. https://ccchallenge.org/#Manoharan2026-12-25p
2. I. Manoharan, *Irrational Rotations, Arithmetic Closure and Conditional Divergence Obstructions for Collatz*, CIRAC v0.1, 27 December 2026.
3. C. Böhm and G. Sontacchi, *On the existence of cycles of given length in integer sequences*, 1978. https://www.bdim.eu/item?id=RLINA_1978_8_64_3_260_0
4. J. Simons and B. de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1-problem*, Acta Arithmetica 117 (2005), 51-70. https://doi.org/10.4064/aa117-1-3
5. J. C. Lagarias and K. Soundararajan, *Benford's Law for the 3x+1 Function*, JLMS 74 (2006), 289-303. https://doi.org/10.1112/S0024610706023131
6. J. López and P. Stoll, *The 3x+1 Conjugacy Map over a Sturmian Word*, Integers 9 (2009), 141-162. https://doi.org/10.1515/INTEG.2009.014
