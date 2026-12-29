---
title: "Fixed-link center transports: a cycle-character criterion"
author: "Ilakkuvaselvi Manoharan"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "2026-12-29"
id: "W6-D1.R3.H11.R1-v0.1"
license: "CC BY 4.0"
---

## Statement and scope

Let L be a rectangular periodic four-dimensional cubical lattice, each side length at least three. Write Cⁱ for cellular cochains over F₂, d for the coboundary, E for the positively oriented links, R ⊆ E for links already revealed, H = E minus R. Identify H-supported 1-cochains with cochains vanishing on R. For a relative plaquette sign cochain f and any candidate residual t, suppose f + t = dλ₀ for some λ₀ ∈ C¹. All additions below are in F₂.

A transport to exactly t with no change to the fixed links exists if and only if there is a character α ∈ F₂⁴ such that for every binary graph cycle C of the revealed-link graph (V,R),

$$
\sum_{e\in C}\lambda_0(e)=\alpha\cdot w(C).
$$

Here w(C) records the mod-two crossings of the four coordinate seams. Equivalently, the parity functional of λ₀ vanishes on the kernel of w restricted to the cycle space of (V,R). In particular, if R is a forest, every residual t attainable without restrictions remains attainable with R fixed. The claim concerns finite linear topology, not physical gap existence.

## Constructive proof

Let sᵢ be the 1-cochain equal to one on wrap-around edges of direction i and zero elsewhere. Each sᵢ is closed: the two parallel edges of any square have the same seam-crossing indicator. Every closed 1-cochain z admits z = dφ + Σᵢ αᵢ sᵢ. To see this, integrate z around each coordinate cycle to define αᵢ. Closedness implies the period is independent of transverse position, by summing the intervening strip of squares. Subtract the four seam cochains with these coefficients. On the universal grid the remaining closed cochain integrates along paths independently of elementary commuting steps and backtracking, because each square has even parity; zero coordinate periods ensure descent to the torus. Thus the integral defines a vertex potential φ.

The solutions to dλ = f + t are precisely λ₀ + ker d. The condition λ|R = 0 is equivalent to choosing α and φ with dφ(e) = λ₀(e) + α·w(e) for each revealed edge. A potential exists on each connected component of the revealed graph exactly when these edge values have zero sum on every cycle. Necessity follows by telescoping. For sufficiency, choose a root and spanning tree in each component, integrate the prescribed edge values along tree paths, then check each non-tree edge using its fundamental cycle.

This proves the displayed criterion. The parity functional factors through the image of w precisely when it vanishes on the kernel; a linear functional on that subspace extends to F₂⁴. The test therefore requires only fundamental cycle equations in four unknown bits, not an enumeration of the full cycle space. A forest has no equations. This argument works for f not closed as well, provided f+t is exact; it is invariant under the choice of λ₀ because changing the witness adds a closed cochain.

## Verification and limits

Run `python experiments/fixed_reveal_check.py` from the packet root. The recorded synthetic finite checks compare graph-character feasibility with direct elimination of the hidden-link linear system. They do not run a Lean kernel checker or sample physical gauge configurations. The next component applies this exact obstruction to support and conditional likelihood budgets. The cohomology and spanning-tree arguments are standard; the explicit fixed-reveal formulation is the purpose of this note. No independent novelty or peer-review verdict is asserted.

## Attribution and related work

Author-directed research with AI assistance in derivation, implementation, and editorial preparation. Context for established center twists: P. de Forcrand and O. Jahn, "Vortex free energies in SO(3) and SU(2) lattice gauge theory", [arXiv:hep-lat/0209060](https://arxiv.org/abs/hep-lat/0209060); W6-D1.R3.H10, the preceding finite sign-transport study. This note does not attribute its fixed-link criterion to those works.
