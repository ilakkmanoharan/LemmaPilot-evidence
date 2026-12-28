---
title: "Irrational Rotations, Arithmetic Closure and Conditional Divergence Obstructions for Collatz"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "27 December 2026, CT | CIRAC v0.1"
geometry: margin=0.9in
fontsize: 10pt
---

**AI-assisted research preprint; not peer reviewed.** Conceptual motivation: the author's rotating-arm analogy with irrational frequency, supplied on 27 December 2026. This note rederives classical facts and records a restricted conditional argument; priority of the rotation and equidistribution observations is not asserted. No proof of the Collatz conjecture is claimed.

# Abstract

The accelerated odd Collatz map is an irrational circle rotation with a positive state-dependent logarithmic correction. We derive the exact closure equation, an integer affine cycle test, and a sharpened finite cycle inequality using distinct positive odd terms. For a hypothetical divergent orbit, we establish quantitative Fourier averaging and uniform recurrence to every open mantissa arc. These conditions complement arithmetic residue-context restrictions from AR-E6. We prove a fixed-point exclusion and a finite exponent-word census, while explaining why irrationality and equidistribution alone do not exclude divergence. The accompanying Lean 4.19.0 file verifies ten discrete declarations; real logarithms, Fourier sums, and full mechanical-word arguments are analytic only.

# 1. Definitions and questions (CIRAC-01,02)

Let $n_j$ be positive odd integers; write $a_j=v_2(3n_j+1)\ge1$, $n_{j+1}=(3n_j+1)/2^{a_j}$, $\alpha=\log_2 3$, $\epsilon_j=\log_2(1+1/(3n_j))$, and $\theta_j=\log_2 n_j\pmod 1$. Three tasks are (i) exclude nontrivial cycles; (ii) exclude unbounded integer itineraries via simultaneous mantissa and residue restrictions; (iii) formalize every justified dependency without replacing the target by an integer proxy.

If $\alpha=p/q$ for positive integers $p,q$, then $2^p=3^q$, impossible since the left side is even and right side odd. The exact logarithmic recurrence is
$$\log_2 n_{j+1}=\log_2 n_j+\alpha-a_j+\epsilon_j,$$
hence $\theta_{j+1}=\theta_j+\alpha+\epsilon_j\pmod 1$. At $n=1$ the correction closes the rotation: $\alpha+\log_2(4/3)=2$. Irrationality does not itself prohibit Collatz cycles.

# 2. Exact cycle constraints (CIRAC-03,04,05,07)

For a period $k\ge1$ in odd-step time let $A=\sum_{j<k}a_j$, $m=\min n_j$, and $\Delta=A-k\alpha$. Telescoping gives
$$\Delta=\sum_{j<k}\epsilon_j>0,$$
$$m\le\frac{1}{3(2^{\Delta/k}-1)}.$$
This follows from monotonicity of the logarithm and is classical in substance (Crandall; Simons and de Weger). If the cycle is primitive, its $k$ odd states are distinct, so their increasing rearrangement obeys $n_{(i)}\ge m+2i$. Consequently the sharper necessary condition
$$2^A\prod_{i=0}^{k-1}(m+2i)\le\prod_{i=0}^{k-1}(3(m+2i)+1)$$
holds: use $2^A=\prod_j(3+1/n_j)$ and the decreasing factors. This is an exact integer certificate, not a universal bound on $k$.

Let $s_j=\sum_{i<j}a_i$ and $C=\sum_{j<k}3^{k-1-j}2^{s_j}$. Iterating the affine step yields $2^A n_k=3^k n_0+C$. Thus every positive cycle satisfies
$$D=2^A-3^k>0,\qquad Dn_0=C,\qquad D\mid C.$$
This condition and the affine representation are classical; cf. Böhm and Sontacchi. In the one-step case, $2^a n=3n+1$, hence $n\mid1$ and $n=1$; then $a=2$. More generally $2^A=\prod(3+1/n_j)\le4^k$, so $k\le A\le2k$. For each finite $k$ one can enumerate positive compositions of each $A$ in that interval with $2^A>3^k$, check $D\mid C$, and replay every step including exact oddness and division. Our exact census for $k\le10$ returns only repetitions of the fundamental fixed point. This is not an improved known global cycle-length bound.

For the AR-E6 connection, a restricted cyclic adjacent-swap pair forces $D=1$ for the **shortcut parity word** with $p=A$, $o=k$; if $p\ge3$, $2^p=3^o+1$ is impossible modulo 8. The older result covers cyclic balanced words, not arbitrary cyclic words. On the present exact manuscript version, replays check fourteen supporting discrete declarations. Full real and symbolic proof coverage is open.

# 3. Divergence: quantitative circle averages (CIRAC-06A,B)

Let $z_j=e^{2\pi i h\theta_j}$, $\lambda=e^{2\pi i h\alpha}$ for a nonzero integer $h$. Then $z_{j+1}-\lambda z_j=\lambda z_j(e^{2\pi i h\epsilon_j}-1)$. Summing over $j=b,\ldots,b+L-1$ gives the explicit finite bound
$$\left|\frac{1}{L}\sum_{j=b}^{b+L-1}z_j\right|\le
\frac{2+2\pi |h|\sum_{j=b}^{b+L-1}\epsilon_j}{L|1-\lambda|}.$$
The boundary norm is at most 2 and $|e^{it}-1|\le|t|$; no stochastic independence is used. Also $\epsilon_j\le1/(3n_j\ln 2)$. If $n_j\to\infty$, the Cesaro mean of $\epsilon_j$ tends to zero. Since $\lambda\ne1$ for nonzero $h$, the Fourier averages vanish; Weyl's criterion gives equidistribution in base 2 of the odd iterates. The proof also works uniformly on all windows of lengths tending to infinity whose starting indices tend to infinity: bound their average corrections by the supremum on the tail. This is a deterministic conditional statement about odd-step time, not the ordinary-step empirical statement in Lagarias--Soundararajan (2006). The logarithmic rotation formula is independently present in related work; priority is not established.

**Uniform arc-return reduction (CIRAC-06C).** For every nonempty open arc $I$ of the circle, choose a smaller open arc $J$ whose closure is in $I$ and radius $r>0$ so the $r$-neighborhood of $J$ lies in $I$. Compactness and density of irrational rotations give a finite $L$ such that every phase enters $J$ at one of the times $0,\ldots,L-1$: the open translates cover the circle, hence a finite subcover. At sufficiently late starts $b$, each $\epsilon_j<r/L$ for $j\ge b$. The distance between the perturbed and exact rotation after at most $L$ steps is then less than $r$, irrespective of $a_j$. Every block of $L$ odd iterates therefore visits $I$. An eventual avoidance or arbitrarily long late gap in any fixed open arc contradicts divergent integer dynamics. This is a restricted necessary property, not a proof that such orbits cannot exist.

# 4. Arithmetic coupling and barriers (CIRAC-08,09)

For a divergence candidate, the exact logarithmic lift gives
$$\log_2(n_N/n_0)=N\alpha-\sum_{j<N}a_j+\sum_{j<N}\epsilon_j.$$
Thus if $n_N\to\infty$, $\limsup_N N^{-1}\sum_{j<N}a_j\le\alpha$. This excludes any hypothesized divergent orbit with mean valuations persistently above $\alpha$, but it does not bound actual trajectories universally.

The circle variable cancels the integer valuations; hence equidistribution alone cannot imply their frequency or independence. A countermodel on positive reals is $x_{j+1}=(3x_j+1)/2$, with $a_j=1$ chosen by hand. It grows to infinity and satisfies the exact angular recurrence and equidistribution, yet violates the integer valuation constraint. For a genuine all-one finite run, $2^k(x_k+1)=3^k(x_0+1)$; coprimality implies $2^k\mid x_0+1$. No fixed positive integer realizes an infinite all-one run. Finite compatible words alone cannot prove global admissibility.

AR-E6 gives a complementary lower bound on shortcut parity-word factor complexity for injective integer orbits, and excludes eventual mechanical parity tails. A decisive unresolved condition is a joint obstruction: prove that every nonperiodic fixed-seed itinerary either violates the uniform late arc-return lemma or the exact two-ended residue and growth constraints. The hypotheses cannot be assumed merely from the symbolic rotation. This is CIRAC-08; CIRAC-09 is the resulting divergence exclusion.

# 5. Global equivalence (CIRAC-10)

A deterministic sequence of positive integers either repeats a value and is eventually periodic, or has pairwise distinct terms and tends to infinity (every bounded finite set can be visited at most finitely often). Hence universal nontrivial-cycle exclusion plus universal divergence exclusion is equivalent to Collatz convergence. Both remain open. The above proofs are compatible with known cycle and almost-everywhere research and do not resolve either full branch.

# 6. Verification and reproduction

Run `lean lean/CIRAC.lean` with Lean 4.19.0, then inspect the ten printed axiom reports. The definitions use actual positive-odd-step relations and a finite list of exponents; no sorry/admit/custom axioms. The arithmetic inequality supporting log irrationality is checked, not the real-log theorem. The affine identity, cycle denominator/factor/divisibility, fixed-point result, all-one recurrence and repeat propagation are checked. Real Fourier and equidistribution estimates and the AR-E6 full mechanical-word proof are unformalized in this core-only environment. Replay `python experiments/cycle_census.py 10`; compare the exact JSON in evidence. A separately reproduced AR-E6 proof log accompanies the original paper and source. Independent mathematical review and full Mathlib formalization remain open.

# References

1. R. E. Crandall, *On the 3x+1 Problem*, Mathematics of Computation 32 (1978), 1281--1292. https://doi.org/10.2307/2006353
2. C. Böhm and G. Sontacchi, *On the existence of cycles of given length in integer sequences*, 1978. https://www.bdim.eu/item?id=RLINA_1978_8_64_3_260_0
3. J. Simons and B. de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1-problem*, Acta Arithmetica 117 (2005), 51--70. https://doi.org/10.4064/aa117-1-3
4. J. C. Lagarias and K. Soundararajan, *Benford's Law for the 3x+1 Function*, JLMS 74 (2006), 289--303. https://doi.org/10.1112/S0024610706023131
5. J. López and P. Stoll, *The 3x+1 Conjugacy Map over a Sturmian Word*, Integers 9 (2009), 141--162. https://doi.org/10.1515/INTEG.2009.014
6. I. Manoharan, *Multiscale Record-Context Packing and Cyclic Swap Obstructions*, 25 December 2026, AI-assisted preprint. https://ccchallenge.org/#Manoharan2026-12-25p
