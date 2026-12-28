---
title: "CSBAD-04B: Directed Information Boundaries, Mesh-Scale Horizon Cuts, and Recovery Obstructions"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | ORCID 0009-0008-8073-5416"
geometry: margin=0.85in
fontsize: 11pt
---

# Abstract

A prescribed null cut in the CSBAD-03B causal lattice yields a forward-closed region and a rigorous finite-resolution boundary estimate. We separate causal accessibility from recoverability of a coarse observation, and construct an explicit reversible microscopic example with an information-losing observation. Eight supporting statements are Lean checked. The results apply to planar null cuts of a flat benchmark, not the formation or information paradox of a black hole.

# 1. Research questions and setting

Q1: When does a cut prohibit escape and permit entry? Q2: Can an approximating graph locate a prescribed null boundary accurately? Q3: Does loss of access imply deletion of the underlying state? Q4 (open): Can a graph derived from gravitational dynamics recover a genuine global event horizon and operational quantum observables?

Use the integer null-coordinate lattice, coordinatewise future order, and unit null steps from CSBAD-03B. For integer cutoff $k$, define $I_k=\{(i,j):i\geq k\}$. This is a mathematically specified one-way cut. In physical units $u=hi$, a null line $u=\theta$ is specified in advance; its half-space is not necessarily a black-hole horizon. Rindler horizons depend on the observer's causal access even in flat spacetime. A black-hole event horizon instead is defined globally relative to future null infinity in an appropriate asymptotically flat spacetime.

# 2. Reductions and proofs

**R04B.01 (forward closure).** If $p\in I_k$ and $p\leadsto q$, CSBAD-03B soundness gives $i_p\leq i_q$. Transitivity of integer/natural order gives $q\in I_k$. Lean: `cut_forward_closed`.

**R04B.02 (no escape and entry).** If $q\notin I_k$, a path from an inside event to $q$ contradicts closure. Conversely, if $p=(i,j)$ with $i\leq k$, then $(k,j)$ is reachable by $k-i$ unit steps; the endpoint is inside. Lean: `no_escape`, `enter_cut`. Closure supplies no sink, particle destruction or deletion mechanism.

**R04B.03 (boundary approximation).** Let $h>0$ and $k=\lfloor\theta/h\rfloor$ (integer). Then

$$0\leq \theta-kh<h.$$

Proof: multiply the defining floor inequalities by $h$. Every point of the line $u=\theta$ has a matching point on $u=kh$ at the same $v$ within $h$ in the coordinate sup norm, and conversely. On a rectangle spanning both lines, the Hausdorff distance in that coordinate norm is $\theta-kh$. This is an exact mesh bound, not a Lorentzian distance between null surfaces or a dynamical horizon convergence result. Lean: `bracket_error` proves the scaled-integer implication from bracketing inequalities, including positivity of $h$. Rational instances reduce by a common positive denominator. The real floor existence and Hausdorff bound are analytical.

**R04B.04 (postprocessing cannot separate collisions).** For state space $S$, representation $E:S\to A$ and postprocessing $P:A\to B$, if $E(x)=E(y)$ then $P(E(x))=P(E(y))$. Direct application of a function to an equality proves it. Lean: `collision_persists`.

**R04B.05 (exact recovery obstruction).** If $x\neq y$ but $E(x)=E(y)$, no $D:B\to S$ has $D\circ P\circ E=\mathrm{id}_S$: applying $D$ to the equal images forces $x=y$. Lean: `no_exact_recovery`.

**R04B.06 (reversible counterexample).** Let full states be bits and evolution be negation. It is an involution, so the full state is recovered by applying negation again. The observation constant to a unit value makes the two evolved states indistinguishable but the evolved states differ. Lean: `swap_involution`, `coarse_swap_collision`. Therefore non-injective observation does not prove microscopic destruction.

**R04B.07 (finite distinguishability; analytical).** If $S$ is finite, $|P(E(S))|\leq|E(S)|$ since $P$ is a function on $E(S)$. If $E$ has a collision, $|E(S)|<|S|$. For any random prior on $S$, $H(E(X))\geq H(P(E(X)))$ for finite Shannon entropy by the exact chain rule $H(Y)=H(P(Y))+H(Y\mid P(Y))$, nonnegative conditional entropy. These bounds concern classical deterministic observed information, not von Neumann entropy or Hawking-radiation dynamics. No Lean claim for entropy itself.

# 3. Experiments and limitations

Finite breadth-first reachability on a 6 by 6 grid was checked across six cuts and every event pair (7,776 cases, including entry checks); 1,220 rational cut-bracketing cases included negative threshold coordinates as arithmetic only; and 288 finite collision/postprocessing cases were checked. Total 9,284 cases. All passed. This is synthetic evidence plus analytical and Lean-checked results; no physical black-hole data, causal structure inference or empirical information recovery was performed.

Reproduce from packet root using `bash tests/verify.sh` (Lean 4.19.0, Python 3). The module imports CSBAD03B, which must be compiled first; final and initial failure logs are preserved.

# 4. Open hypotheses

H04B.1: Define a sequence of graph approximations to a specified curved spacetime with a controlled causal abstraction; prove convergence of a globally defined event horizon rather than a prescribed cut. Global future completeness and asymptotic conditions must be explicit. H04B.2: Extend recovery obstruction to quantum channels with a precise operational metric and quantified distinguishability; prove compatibility with unitarity where relevant. H04B.3: Specify an empirical observable differentiating the proposed computational boundary model from established black-hole physics. No claim is made that black holes are garbage collectors or that physical persons' particles are universally transported to them.

# References and disclosure

MIT OpenCourseWare, *8.033 Introduction to Relativity and Spacetime Physics* (Fall 2024): <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/>.

NASA, *Black Holes*: <https://science.nasa.gov/universe/black-holes/>.

Prior CSBAD v1.0, DOI <https://doi.org/10.5281/zenodo.25704476>, and CSBAD-03B in this packet.

Author-origin conceptual research questions: Ilakkuvaselvi Manoharan. ChatGPT assisted with mathematical modeling, proofs, literature discovery, drafting, Lean and synthetic tests. No independent author-only experimental or mathematical verification or external peer review is asserted. Draft preprint, CC BY 4.0 preference when eligible. Standard information inequalities are included as background/reductions, not claimed as original discoveries.
