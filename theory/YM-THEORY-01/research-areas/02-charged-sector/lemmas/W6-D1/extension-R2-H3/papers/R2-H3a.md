---
title: "R2.H3a — Sharp reverse-entropy/common-mass inequality"
author: "Ilakkuvaselvi Manoharan — AI-assisted research draft"
date: "29 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

**ID:** W6-D1.R2.H3a | **Scope:** elementary two-law probability inequality; analytical proof.

Let $P,Q$ be mutually absolutely continuous probability laws, $M=(P+Q)/2$, and $L=dP/dM$, $R=dQ/dM$. Let $t=\min(L,R)$, $\alpha=E_M t$. The pointwise identity $LR=t(2-t)$ uses $L+R=2$. For $f(t)=-\log(t(2-t))$, strict convexity follows from $f''(t)=1/t^2+1/(2-t)^2>0$ on $(0,1]$. Consequently

$$D(M\|P)+D(M\|Q)=E_M f(t)\ge f(\alpha).$$

If either entropy is infinite the lower bound is automatic. The inverse follows by solving $1-(1-\alpha)^2\ge e^{-D_\Sigma}$. At $P=(1-u,u),Q=(u,1-u)$, $0<u\le1/2$, the minimum mixture likelihood is the constant $2u$; equality holds. Hence the lower bound is sharp over this class.

The Lean supporting targets check the factorization, scalar monotonicity and binary product only, not relative entropy or Jensen. See parent evidence. Compare [W6-D1](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11). No claim of general novelty; no independent review or official registered target established. Substantial AI assistance; CC BY 4.0 manuscript.
