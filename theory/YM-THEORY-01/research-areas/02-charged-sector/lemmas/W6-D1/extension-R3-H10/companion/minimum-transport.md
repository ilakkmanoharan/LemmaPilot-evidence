---
title: "Minimum sheet support and deterministic Wilson likelihood bounds"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "29 December 2026"
---

**W6-D1.R3.H10.R1.H1-v0.1.** Analytic finite result using R1. The hypotheses and scalar Lean candidates do not establish physical screening. Review-only component.

## Exact optimization

Let f be a closed difference of plaquette sign fields in the unrestricted periodic link model. The R1 construction makes f cohomologous (modulo edge coboundaries) to the six sheets whose flux coefficients b_ij are fixed. For any residual f+delta a, each ij plane with odd flux has an odd number of occupied plaquettes, at least one. There are product_{k not in {i,j}} L_k such parallel planes. They partition ij plaquettes; orientations are disjoint. Thus the minimum count is at least the sum of these quotas. The representative from R1 attains every quota exactly, proving

$$d=\sum_{i<j} b_{ij}\prod_{k\notin\{i,j\}}L_k.$$

The candidate scalar Lean declarations WilsonTwist.quota_le_total and WilsonTwist.quota_attained express only summing componentwise lower bounds and attainment by a given admissible vector. They do not formalize the plane parity, cubical cohomology, Haar transport or Gibbs entropy. The compiler and axiom output have not been observed.

## Signed measure comparison

For beta>=0 use the signed Wilson action U_sigma=sum_p(1-sigma_p t_p), where t_p=(1/2)Re Tr P_p is in [-1,1]. By R1 transport the second law using the minimizing edge sign field, preserving normalized Haar measure, so that exactly d plaquettes differ. Thus action differences have absolute value at most 2d. Set X=-beta(U_sigma-U_tau') and let Q be the transported law, P the first law. Then dP/dQ=exp(X)/E_Q exp(X). Define A(t)=log E_Q exp(tX). Because X is bounded the derivatives under the integral exist; A'(t)=E_t X and A''(t)=Var_t X, with E_t the exponential tilt. Then

$$D(P\Vert Q)=A'(1)-A(1)=\int_0^1 t A''(t)\,dt.$$

The range length of X is at most 4 beta d. For any variable Y in [m,M], E[(Y-(m+M)/2)^2]<=(M-m)^2/4, so its variance obeys this bound. Integrating gives D(P||Q)<=2 beta^2 d^2. Independently the log likelihood ratio bounds yield D<=4 beta d. Swapping the measures gives the same bounds. The normalized partition ratio obeys |log Z_sigma-log Z_tau|<=2 beta d.

## A sharper bounded-tilt total variation estimate

For L=dP/dQ, let its positive essential lower and upper bounds be l,u, so l<=1<=u and u/l<=exp(4 beta d). If l=u=1 the distance is zero. Otherwise convexity bounds the graph of (L-1)_+ by the chord between l and u. Integrating and using E_Q L=1 gives TV(P,Q)<=(1-l)(u-1)/(u-l). For fixed r=u/l>=1 the right side equals ((r+1)-r l-1/l)/(r-1); AM-GM gives at most (sqrt(r)-1)/(sqrt(r)+1). It is monotone in r, hence

$$\mathrm{TV}(P,Q)\leq\tanh(\beta d).$$

No convergence is implied when beta d is large. Partition pressure per vertex does obey |log Z_sigma-log Z_tau|/V <= 2 beta sum b_ij/(L_i L_j). Distinguish deterministic full-field upper bounds, which use no screening theorem, from the needed local conditional entropy decay. These results are for transported observable laws only; ordinary Wilson loops may change signs under arbitrary central link changes.

## Evidence and remaining work

The deterministic synthetic bitset experiments sample 1104 transported cochains across all flux patterns on four finite tori, with exact plane support inequalities. No Wilson configurations sampled, no actual physical data or general formal proof. No official target or external receipt. Actual weak-coupling screening, localized support selection under fixed revealed links, physical endpoints and continuum uniformity remain open. Twisted free energies are established: [de Forcrand and Jahn, hep-lat/0209060](https://arxiv.org/abs/hep-lat/0209060).

CC BY 4.0. Independent scientific review pending.
