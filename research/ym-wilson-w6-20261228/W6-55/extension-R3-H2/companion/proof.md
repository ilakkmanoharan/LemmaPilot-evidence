---
title: "W6-55.R3.H2: two timelike directions and one-field local density"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "December 29, 2026"
geometry: margin=0.85in
fontsize: 10pt
---

**Atomic companion | Analytic proof, no exact kernel verdict**

## Precise conditional proposition

Suppose a reconstructed Wightman system has strongly continuous unitary spacetime translations, positive joint momentum support in $K=\{p_0\ge\|\mathbf p\|\}$, diagonal spectral representation, continuous Schwartz-to-Hilbert vacuum fields, and translation covariance with invertible label maps and invariant vacuum. For every unit-ball-localized closed one-field span $M$, every global one-field vector is in $M$. This is the mathematical claim of prospective H2 in Alex-Bouchet's public PR #402841 on the one-field branch; the reduction was not merged when inspected. No physical Wilson hypotheses are discharged.

## Polarization without extra off-diagonal axioms

For $B_x(w,v)=\langle w,U(x)v\rangle$ (linear in the second entry), put $Q_x(u)=B_x(u,u)$. Direct expansion, not Hermiticity of $B_x$, gives
$$4B_x(w,v)=Q_x(w+v)-Q_x(w-v)-iQ_x(w+iv)+iQ_x(w-iv).$$
The same linear combination of W0's four finite diagonal measures, divided by four, is a finite complex measure whose Fourier transform is $B_x(w,v)$; all four measures vanish on $K^c$. Push forward by $p\mapsto p\cdot y$ with future timelike $y$; then $p\cdot y\ge p_0(y_0-\|\mathbf y\|)\ge0$. The upper-half-plane transform is continuous on the boundary, holomorphic in the interior by the bounded derivative integrand on compact strips. A real open zero interval extends by Schwarz reflection; the identity theorem and boundary continuity imply vanishing for all real arguments.

## Two-line extension

Fix $w\perp M$ and $v=V_l(h)$ with compact support inside the ball. Covariance implies $\langle w,U(z)v\rangle=0$ for all sufficiently small real translations $z$. For any $x$, choose $T>|x_0|+\|\mathbf x\|$ and write $x=y_1-y_2$ where $y_1=x+Te_0$ and $y_2=Te_0$ are future timelike. The function $G(t,s)=\langle w,U(ty_1+sy_2)v\rangle$ vanishes on a small real rectangle. First extend each horizontal line with $s$ small to all $t$ by positive-energy uniqueness, then each vertical line with arbitrary $t$ to all $s$. Thus $G(1,-1)=0$ and $U(x)v\in M$ by orthogonal-complement closure.

A compactly supported smooth global test is a finite sum supported in translates of the ball. Inverting the transformed label in the covariance formula sends each term into one of these translated local vectors. Smooth cutoffs tending to one in the Schwartz multiplier sense approximate each Schwartz test in Schwartz topology; W1 continuity passes to the closed span. Hence $V_l(f)\in M$. The same argument works for any nonempty open ball. It is not a density statement for the full Hilbert space unless additional assumptions identify that space with the one-field sector.

## Verification gate

The two isolated candidate declarations in LocalDensity.lean cover only (i) choosing $T$ so both time components dominate spatial norm, and (ii) propagation of a rectangle of zeros given line-uniqueness premises. Neither premise is introduced as an axiom, and their analytic proof is not a Lean declaration here. No Lean/lake or trusted pinned runner was available, so both candidates remain unexecuted; no printed axioms were observed. Tests are synthetic finite exact algebra and not an empirical or kernel proof.

## Provenance and references

- Alex-Bouchet, [#402841](https://github.com/lefttosolve2/open-math-agents/pull/402841), head 0ff8b74305fb7512a12721d03b8694d50d9cf5cb, proposed H2. Explicit credit to Manoharan #333550 is in its reduction source.
- E. Witten, *Notes on Some Entanglement Properties of Quantum Field Theory*, section II.B, [arXiv:1803.04993](https://arxiv.org/abs/1803.04993), and [complex analysis reflection theorem 3.7.1](https://www.math.hkust.edu.hk/~machiang/5030/notes/Chap3_b_2.pdf). Classical technique; no independent novelty claim.
- W6-55 #9 predecessor at 2c3dcd8acf0d9f38f5d244a62fb61b0176289cac; actual rotational/reconstruction and local contraction remain open. Research direction by Ilakkuvaselvi Manoharan; analytic derivation and writing substantially ChatGPT-assisted. CC BY 4.0 where compatible.
