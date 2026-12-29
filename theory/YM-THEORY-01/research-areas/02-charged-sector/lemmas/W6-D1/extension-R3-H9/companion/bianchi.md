---
title: "An explicit cube Bianchi identity and reconstruction in SU(2)"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "29 December 2026"
---

**W6-D1.R3.H9.R1-v0.1.** Reduction companion. This is an explicit group-algebra identity, not a continuum identity for logarithms.

## Question and construction
On a cube write vertices 0,x,y,z,xy,xz,yz,xyz. Gauge the seven edges 0 to x, 0 to y, 0 to z, x to xy, x to xz, y to yz, xy to xyz to identity by vertex group transformations along the rooted tree. This is possible recursively on any tree, and the gauge-transformed face matrices are the transported original matrices (the tree paths supply the transports). Their traces are invariant under local gauge changes.

Denote the remaining five directed edge elements by A=y to xy, B=z to xz, C=z to yz, D=xz to xyz, E=yz to xyz. The six oriented faces, taken in the coordinate orders xy, xz, yz, xy(top at z), xz(top at y), yz(top at x), are respectively
$$P_1=A^{-1},\quad P_2=B^{-1},\quad P_3=C^{-1}.$$
$$P_4=BDE^{-1}C^{-1},\quad P_5=AE^{-1},\quad P_6=D^{-1}.$$
Direct cancellation of adjacent inverse factors gives the correctly ordered noncommutative identity
$$P_4P_3^{-1}P_5^{-1}P_1^{-1}P_6P_2=I.$$
It holds in any group. It is not a product of six untransported plaquette variables in arbitrary order.

## Converse
Let X_1 through X_6 be elements in the displayed ordered positions, with product I. Choose C=X_2, A=X_4, E=X_3 A, D=X_5^{-1}, B=X_6^{-1}. The five positions 2 through 6 then match exactly. Position 1 equals the required inverse product of positions 2 through 6, by the identity above. Thus every such ordered tuple is realized on the isolated cube. Signed tuples follow by multiplying each position by its specified central sign; inversion does not change either sign or real trace.

## Source and evidence
Run experiments/cube_check.py. The randomized noncommuting quaternion tests, exact sign multiplication and inverse reconstruction show the formula numerically; the algebraic cancellation is the proof. No Lean theorem establishes the group or geometry claim in this packet. For prior context see Borisenko, Voloshyn and Boháčik, [arXiv:1106.0293](https://arxiv.org/abs/1106.0293). The known lattice Bianchi identity is not asserted novel. This explicit realization feeds the energy companion and parent; no independent scholarly duplicate submission intended. CC BY 4.0; independent scientific review unrecorded.
