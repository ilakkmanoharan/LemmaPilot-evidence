---
title: "Constructive six-flux reduction for closed center-sign differences"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "29 December 2026"
---

**W6-D1.R3.H10.R1-v0.1.** Analytic finite cubical-cochain reduction. Review-only component; integrate through H10 parent, not independently.

## Statement

On a rectangular periodic four-dimensional lattice with lengths at least three, every closed F_2 plaquette cochain f differs by an edge coboundary from a unique sum of the six standard transverse sheets S_ij. More precisely, the coefficients b_ij are the sums of f over any parallel ij coordinate plane. The fixed generator S_ij is one on ij plaquettes whose i and j coordinates equal zero, and zero otherwise, independently of transverse coordinates. Each is closed and has flux one in its own orientation and zero in all others.

## One-circle contraction

A circle with L vertices and L edges has cochains C^0,C^1 = F_2^L and (delta v)(x)=v(x+1)+v(x) with periodic indices. Put P0(v)=v(0) constant and P1(g)=sum_x g(x) times the edge indicator at zero. Let h(g)(0)=0 and h(g)(x)=sum_{0<=r<x}(g(r)+P1(g)(r)). The total difference vanishes, so h is well defined even at the wraparound edge. Then delta h(g)=g+P1(g), and for a vertex function h(delta v)=v+P0(v), since the sum of delta v is zero. These identities give delta h+h delta=I+P as cochain maps, and P delta=delta P=0. There is no hidden exactness assumption.

## Tensor identity and coefficients

The product cubical complex has each cell specified by a site and a subset of coordinate directions. Its cochain differential is the sum of the four circle differentials on the tensor factors over F_2. Let H be the sum of maps applying P on factors before i, h on i, and identity on later factors. Since all field operations are mod two, off-factor differential terms cancel in delta H+H delta; the remaining terms telescope, giving

$$\delta H+H\delta=I+P^{\otimes 4}.$$

For closed f, f+P^tensor4(f)=delta H(f). In degree two, the projections on the two edge factors sum along indices i,j while the other two evaluate at zero and extend constantly. This is precisely b_ij times S_ij, with b_ij initially evaluated in the zero transverse plane. Summing closure over the cubes spanning adjacent parallel planes cancels all other faces in pairs and proves equality for every transverse coordinate. Equivalently, the cochain identity plus coboundary flux cancellation implies the same invariance. The six coefficients distinguish classes because every edge coboundary has zero plane sums, and the sheet generators give the six unit flux vectors.

## Wilson connection and verification

For any sign fields sigma,tau with equal cube syndrome, their ratio has this closed cochain; the map multiplying each link by the center element prescribed by H(f) transports the tau law to a sign field differing from sigma by only canonical sheets. The gauge map is a change of variables on the full product Haar link space, not ordinary site gauge invariance or a statement about partially fixed boundary links.

The exact bitset check constructs coboundary matrices on four finite rectangular tori, checks delta squared zero, dimensions H^2, every sheet's closure and flux, and every coordinate plane's annihilation of coboundaries. Finite checks do not prove the arbitrary-size statement; the tensor identity is the analytic proof. No Lean kernel/axiom audit for that topology, no physical endpoint equality. Standard coclosed stacks: [Sale et al., Phys. Rev. D 107, 034501 (2023), II.C](https://doi.org/10.1103/PhysRevD.107.034501).

CC BY 4.0. Independent scientific review pending.
