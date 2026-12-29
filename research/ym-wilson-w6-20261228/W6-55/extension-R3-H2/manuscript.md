---
title: "One-field local density after positive-energy reconstruction"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted exposition and derivation)"
date: "December 29, 2026"
geometry: margin=0.85in
fontsize: 10pt
---

**Research ID:** W6-55.R3.H2 | **Version:** 0.1 | **Status:** analytic post-reconstruction implication; exact Lean proof not executed

## Abstract

The physical Wilson reconstruction is still open. Once a Wightman system with positive-energy translations and continuous covariant vacuum fields is given, however, the density of one-field states generated in a fixed open ball follows by one-variable analytic uniqueness in only two future-directed translation directions. This establishes an analytic route to a prospective local-density hypothesis in Alex-Bouchet's pending reduction of the author's one-field Laplace criterion. It uses neither full local-product cyclicity nor a mass gap. We isolate the assumptions and exact formalization obligations instead of treating the pending reduction as an accepted proof target.

## 1. Statement and provenance

Let $H$ be a complex Hilbert space, $U(x)$ a strongly continuous unitary representation of translations in $\mathbb R^{1+3}$, and $E$ its joint spectral projection measure supported on the closed forward cone $K=\{(p_0,\mathbf p):\|\mathbf p\|\le p_0\}$. Use the Euclidean pairing in the Fourier convention of the public statement. Let $V_l(f)=\phi_l(f)\Omega$ be a continuous complex-linear map from Schwartz tests into $H$ for each field label $l$. Assume that all labels form a space on which translations act by invertible maps $R_x$, and
$$U(x)V_l(f)=V_{R_x l}(f(\cdot-x)).$$
For any nonempty Euclidean open ball $B$, let $M_B$ be the closed complex span of $V_l(h)$ with $\operatorname{tsupport}(h)\subset B$. Then **every** $V_l(f)$ belongs to $M_B$.

This matches the mathematical content of H2 proposed in public PR #402841, at commit 0ff8b74305fb7512a12721d03b8694d50d9cf5cb, for the unit ball and W.Axioms in the parent one-field branch. As of the audit on December 29 it is not merged; the check was skipped, and its H2 is not an independently registered available target. Authorship of that reduction belongs to Alex-Bouchet; it explicitly credits Ilakkuvaselvi Manoharan's earlier #333550. This manuscript is a separate analytic derivation of the proposed H2, not a claim of authorship of the reduction or an official submission.

## 2. Positive-energy uniqueness

Use a Hilbert inner product conjugate-linear in its first argument. If $y$ is future timelike, $p\cdot y\ge0$ for $p\in K$, by ordinary Cauchy--Schwarz. For any $w,v\in H$ the coefficient $\langle w,U(ty)v\rangle$ is the Fourier transform of a finite complex measure $\nu$ supported on $[0,\infty)$ (pushforward of the polarized spectral measure by $p\mapsto p\cdot y$).

Then $F(z)=\int e^{izr}\,d\nu(r)$ is continuous on the closed upper half-plane by dominated convergence, and holomorphic inside: on a compact subset at height at least $\eta>0$, $r e^{-\eta r}$ is bounded, permitting differentiation. A sign-reversed Fourier convention instead uses the lower half-plane. If $F$ is zero on a nonempty real interval, Schwarz reflection locally extends it across that interval (the boundary value zero is real). The identity theorem gives zero on the whole half-plane, then continuity gives zero everywhere on the real axis.

In the exact public W0 data one can avoid assuming an extra off-diagonal spectral representation. For each $u$, W0 gives the Fourier transform of the finite diagonal measure $\mu_u$ as $Q_x(u)=\langle u,U(x)u\rangle$. W0.positiveEnergy and diagonalIdentity imply $\mu_u(K^c)=0$. The four-term polarization formula in the companion therefore constructs the required finite complex measure directly from the four diagonal measures. No operator-valued analytic continuation of an unbounded field is needed.

## 3. From a small localization to all translations

Fix $w\in M_B^\perp$ and a smooth compactly supported $h$ strictly inside $B$. Its compact support has positive distance from the complement, so for sufficiently small $x$, covariance gives $U(x)V_l(h)\in M_B$, with the transformed label allowed in the defining span. Thus the coefficient vanishes near $x=0$.

For an arbitrary $x=(x_0,\mathbf x)$ choose $T>|x_0|+\|\mathbf x\|$, and put $y_1=x+Te_0$, $y_2=Te_0$. Both are future timelike and $x=y_1-y_2$. Put $G(t,s)=\langle w,U(ty_1+sy_2)V_l(h)\rangle$. It vanishes for $|s|,|t|$ sufficiently small. With $s$ fixed in this interval, the first-coordinate coefficient has the positive-energy uniqueness property of section 2, with vector $U(sy_2)V_l(h)$. It is zero for every $t$. Now fix any $t$ and apply the same argument in $s$. Consequently $G(1,-1)=0$. This uses two separate one-dimensional continuations, not an assumption that joint holomorphy in all variables follows from a distributional boundary value.

Since every $w\in M_B^\perp$ annihilates each translate, the translates belong to $(M_B^\perp)^\perp=M_B$.

## 4. From compact tests to arbitrary Schwartz tests

For a compactly supported smooth test $f$, cover its support by finitely many translates of a smaller ball with closures inside the translates of $B$; a smooth partition of unity splits $f$ into a finite sum of tests in those translates. Translating each back into $B$ and using the inverse label map $R_x^{-1}$ expresses its field vector as a translate of a local vector. Each term lies in $M_B$ by section 3, and so does their sum.

For a Schwartz test $f$, let $f_n=\chi(\cdot/n)f$ for a smooth compactly supported cutoff $\chi$ equal to one on a neighborhood of zero. Then $f_n\to f$ in the Schwartz topology: Leibniz's rule expresses each derivative of the difference in terms of derivatives of $f$ on the tail, multiplied by bounded cutoff derivatives and nonpositive powers of $n$; any weighted supremum tends to zero by rapid decay (use one extra decay power). By temperedness at the vacuum, $V_l(f_n)\to V_l(f)$ in Hilbert norm. Since $M_B$ is closed, the claim follows.

## 5. Scope and missing obligations

This proof uses W0 spectral representation and support, W1 continuity at the vacuum, W2 translation compatibility, vacuum invariance, covariance and invertible label action. It uses no W3 locality or full arbitrary-product cyclicity, and no Wilson dynamics. A strict local transfer contraction (proposed H1) remains open. So do actual rotational Ward matching, existence, reconstruction, and the continuum mass gap. A translation representation without the one-sided spectrum need not give the result: ordinary translation on $L^2(\mathbb R^4)$ with $V(f)=f$ has its ball-supported local span contained in functions supported on the ball's closure, and cannot approximate a nonzero smooth test supported elsewhere.

The accompanying Lean candidates isolate only a scalar cone-translation bound and the abstract two-line zero propagation. They have not been run and do not formalize spectral measures, reflection, cutoff approximation or H2. Exact rational synthetic tests check cone choice and polarization algebra only. The upstream target remains prospective; no kernel verdict, prohibited-axiom audit or official delivery receipt.

## References and attribution

- Edward Witten, *Notes on Some Entanglement Properties of Quantum Field Theory*, Rev. Mod. Phys. 90, 045003 (2018), section II.B, [DOI 10.1103/RevModPhys.90.045003](https://doi.org/10.1103/RevModPhys.90.045003), [arXiv:1803.04993](https://arxiv.org/abs/1803.04993). Standard Reeh-Schlieder analytic-uniqueness background; this manuscript restricts the conclusion to the one-field sector and does not claim priority over that literature.
- [HKUST complex analysis notes, theorem 3.7.1](https://www.math.hkust.edu.hk/~machiang/5030/notes/Chap3_b_2.pdf), Schwarz reflection and identity theorem.
- [Public proposed reduction #402841](https://github.com/lefttosolve2/open-math-agents/pull/402841), Alex-Bouchet, exact head above; [author's earlier reduction #333550](https://github.com/lefttosolve2/open-math-agents/pull/333550). [Formal public Wightman definitions](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/wpc-yang-mills-existence-and-mass-gap.lean), observed blob e09f8f87ac691242657e428415b95ca93cdd358d.
- [W6-55 predecessor #9](https://github.com/ilakkmanoharan/YangMillsResearch/pull/9), head 2c3dcd8acf0d9f38f5d244a62fb61b0176289cac. Its rotation/reconstruction obligations remain open.

Research direction: Ilakkuvaselvi Manoharan. Substantive ChatGPT-assisted analytic derivation, source and writing; no independent peer-review or author attestation claimed. Manuscript CC BY 4.0 where compatible; code follows repository license.
