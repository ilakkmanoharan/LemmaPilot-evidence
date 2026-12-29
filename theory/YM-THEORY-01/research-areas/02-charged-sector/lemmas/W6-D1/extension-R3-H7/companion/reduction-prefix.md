---
title: "The minimal hidden-complement prerequisite for a Wilson link reveal"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.88in
fontsize: 11pt
---

**W6-D1.R3.H7.R1.** Reduction component. The conjectured uniform endpoint budget is reduced here to a formally precise pair of conditional mixture laws; the entropy estimate is the separate R1.H1 hypothesis/proof component.

## Reduction and exact object

Fix a finite ordered product, initial probability $M$ with strictly positive continuous density, and prefix $z$. A full-rest specification at coordinate $i$ requires both that prefix and a hidden complement $w$. Integrating the selected coordinate out first constructs the complement marginal $g_M(z,w)$. Normalize it by the prefix density; the resulting measure is a probability. Normalize the original density in the selected coordinate at each $(z,w)$ to construct the full-rest kernel. Multiplying those two factors gives the exact $(x,w)$ conditional joint density. Consequently the selected coordinate's true prefix law is the marginal of their product, not a kernel selected at any arbitrary complement.

For two Gibbs laws the complement marginals differ, although the visible prefix is shared. A comparison with a single common latent measure is possible on the paired complement space: choose a coupling whose two marginals equal the two true complement laws (a measurable product coupling suffices). This reduction requires no mixing-time bound, equality of the two latent environments, or random heat-bath initial state. R1.H1 must then bound the relative entropy of the resulting two projected mixtures. A future quantitative proof must bound the cost of an explicitly chosen measurable coupling, not merely invoke its existence.

## Boundary and dependency

If the prefix is hidden behind a non-common map or if an extra random boundary variable is excluded, the shared prefix premise is not automatically true. Include the missing variables or justify the extra information cost. All kernels here are on a shared product. No identification of the physical continuum endpoint law, uniform cost or full Lean proof. The two-spin obstruction and precise entropy proof are in R1.H1. Synthetic categorical evidence only; scope recorded in evidence/CHECKER_STATUS.md. The underlying chain rule is standard (Cover and Thomas, *Elements of Information Theory*, 2nd ed., Ch. 2). One modular component, no separate external scholarly record.
