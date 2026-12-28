---
title: "CSBAD-04E | Coherent Graph Propagation and Quantum Recovery"
author: Ilakkuvaselvi Manoharan
date: "2026-12-28 | Version 1 | CC BY 4.0"
---

# Abstract
We derive a genuine non-erasure qubit amplitude-damping channel from coherent single-excitation propagation on an evolving finite interaction graph. A bound for any exterior recovery follows from trace-distance contractivity; exact global reversibility and exterior information loss coexist. A finite joint history model and a two-step coherent return explicitly refute independent-loss multiplication. The focal lemma is a graph-transmission-dependent bound on operational recovery. No black-hole field theory, Hawking channel or global destruction theorem is claimed.

# 1. Questions and model
Q1: derive the receiver channel from evolving microscopic interactions. Q2: bound recovery without assuming independent losses. Q3: characterize a moving accessible region and distinguish operational loss from global destruction.

Restrict to a finite graph of modes, vacuum $|0\rangle$ plus single-excitation basis $|v\rangle$. Let $H_j$ be a Hermitian matrix on the single-excitation sector (e.g. $H_{uv}=J_{uv}$ for undirected active edges, diagonal site energies), and zero on vacuum. Here $J_{uv}$ and segment durations $\Delta t_j$ are given physical coupling parameters; a derived geometry-to-Hamiltonian prescription for quantum fields is open. Set units $\hbar=1$. Evolution is $U=\exp(-iH_m\Delta t_m)\cdots\exp(-iH_1\Delta t_1)$; ordering matters. Initial logical qubit occupies vacuum and source $|s\rangle$. For final exterior vertex set $A$, let $P_A$ project on one-excitation exterior modes, and define

$$\eta=\Vert P_AU|s\rangle\Vert^2,\qquad 0\le\eta\le1.$$

If $0<\eta<1$, write $U|s\rangle=\sqrt\eta|a\rangle+\sqrt{1-\eta}|e\rangle$ with normalized orthogonal exterior/interior supported wave packets. At endpoints discard the zero-amplitude term.

# 2. R1 -- Derive physical finite-graph channel
Factor the vacuum/single-particle sector into exterior and interior mode Fock spaces. The logical isometry maps $|0\rangle$ to exterior-vacuum times interior-vacuum and $|1\rangle$ to $\sqrt\eta|a\rangle|0_E\rangle+\sqrt{1-\eta}|0_A\rangle|e\rangle$. Tracing the interior gives the qubit channel (decoder identifies the exterior wave packet with output 1)

$$\mathcal N_\eta(\rho)=K_0\rho K_0^\dagger+K_1\rho K_1^\dagger,$$

where $K_0=\mathrm{diag}(1,\sqrt\eta)$ and $K_1=\sqrt{1-\eta}|0\rangle\langle1|$. Direct multiplication gives $K_0^\dagger K_0+K_1^\dagger K_1=I$. H1.1 (analytic): CPTP follows; unlike a flagged erasure channel the exterior vacuum is a valid logical state and loss is not flagged. H1.2 (Lean kraus_completeness, rotated_norm, output_trace): reduced scalar normalization, coherent real rotation norm and trace algebra. A known deterministic phase is absorbed in the exterior wave packet. This is finite-graph propagation, not a derived general-covariant quantum field Hamiltonian. H1.3 (open): derive calibrated local couplings and geometry-driven quantum fields in a continuum limit.

# 3. R2 -- Recovery focal lemma
Let $D(\rho,\sigma)=\Vert\rho-\sigma\Vert_1/2$. For any exterior CPTP recovery $\mathcal R$, consider input orthogonal pure states $\rho_0$ and $\rho_1$. Their channel outputs are diagonal and have trace distance $\eta$. Data processing gives distance between recovered states at most $\eta$. Let $e_i=D(\mathcal R\mathcal N_\eta(\rho_i),\rho_i)$. Triangle inequality implies $1\le e_0+\eta+e_1$. Therefore H2.1 (analytic, Lean recovery_lower_bound proves scalar consequence):

$$\sup_\rho D(\mathcal R\mathcal N_\eta(\rho),\rho)\ge(1-\eta)/2.$$

Perfect exterior recovery requires $\eta=1$ and is possible then with known wave-packet decoding; this scalar necessity is verified as exact_recovery_requires_full_access. For the direct decoding recovery, the entanglement fidelity on the maximally mixed input is the Kraus trace expression (sum of squared Kraus traces divided by four), hence H2.2 (analytic)

$$F_e=(1+\sqrt\eta)^2/4.$$

This is an achievable fidelity, not an assertion of optimal entanglement fidelity. Lean fidelity_bounds, fidelity_monotone and two_branch_complete_loss verify the corresponding real inequalities over the amplitude variable. At $\eta=0$ the direct channel is constant vacuum and this fidelity is $1/4$. With full global access the unitary $U^\dagger$ recovers exactly for every $\eta$.

# 4. R3 -- Correlations and moving access
For a classical joint history variable $J$ with weights $p_j$ and arbitrary correlations among segments, compute ordered full propagation $U_j$ before evaluating accessible norms $\eta_j$. If the history flag is known to the receiver and the surviving normalized packet can be mapped coherently to its qubit, the branch-conditioned decoder has entanglement fidelity equal to the mixture of branch fidelities. No independent probability multiplication assumption is used. For the flagged ensemble, input 0 and 1 have trace distance equal to the weighted mean access probability. Hence every recovery has worst-case error at least half of one minus that mean. Discarding a flag cannot improve distinguishability, so the lower bound also applies for unflagged access. Recoverability upper guarantees from flag-dependent decoding do not automatically carry over to hidden histories. H3.1 (analytic) uses the block diagonal trace norm and linearity of entanglement fidelity in the channel. Lean mixture_bound is the two-branch scalar weighted bound.

Counterexample H3.2: use exterior mode A and inaccessible mode E, with coherent hopping the two-mode Hamiltonian with zero diagonal and unit off-diagonal entries; evolution for duration $\pi/2$ swaps excitation up to phase. After step one, $\eta=0$; after step two using the same coherent mode, $\eta=1$ (wave packet acquires known phase). Treating the two intervals as independent irreversible losses predicts zero survival and is wrong. A perfectly correlated classical survival history with marginal survival 1/2 has joint survival 1/2, not 1/4 (Lean perfect_correlation_example). A two-step swap on the ordered pair is Lean two_step_memory_revival. No intervention or irreversible intermediate trace occurs during this coherent return; actually discarding E would change the dynamics. Numerical tests use complex unitaries, reduced channels and two-step coherent memory.

# 5. R4 -- Inaccessible versus irreversible
A moving access region $A_j$ may temporarily have no overlap with the wave packet, yet later return can restore all information. In a finite unitary model the entire information is globally recoverable; operational loss is defined relative to declared accessible algebra and allowed interventions. Compare global reversibility (an inverse of the joint isometry) with exterior recovery error and history-dependent access. A causal horizon in this toy model means a constraint on accessible modes, not an event horizon in general relativity. A genuinely permanent exterior obstruction would require showing that inaccessible amplitudes cannot re-enter the allowed algebra in the limit. H4.1 (open): derive that obstruction in an evolving Lorentzian geometry from local dynamics. H4.2 (open): generalize to multi-excitation interacting quantum fields, memory/process tensor channels, and energy-constrained recovery. H4.3 (open): determine whether a physically admissible globally noninvertible channel is required by observed data; exterior-only loss does not establish it.

# 6. Evidence and scope
This advances CSBAD-04D from a flagged erasure postulate to a derived amplitude-damping channel from a specified coherent graph. Formalized supporting real algebra only; the operator proof, trace norm inequalities and joint quantum dynamics are analytic, not complete Lean mechanizations. Numerical tests use finite complex matrices, Hermiticity, unitarity, Kraus completeness, trace-distance witnesses, mixtures and the revival counterexample. They are not measurements of black holes. Reproduce with tests/verify.sh and experiments/run.py.

# References and disclosure
1. S. Bose, Quantum Communication through an Unmodulated Spin Chain, Phys. Rev. Lett. 91, 207901 (2003), https://doi.org/10.1103/PhysRevLett.91.207901.
2. E. Knill and R. Laflamme, A Theory of Quantum Error-Correcting Codes, Phys. Rev. A 55, 900 (1997), https://arxiv.org/abs/quant-ph/9604034.
3. M. A. Nielsen and I. L. Chuang, Quantum Computation and Quantum Information, Cambridge University Press (2010), channels and trace distance.
4. CSBAD-04D (2026), https://sci-layer.vercel.app/articles/csbad-04d-dynamical-quantum-information-recovery.

Author: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. AI assistance: ChatGPT assisted derivations, writing, implementation, Lean code and synthetic simulation. Author review and independent review outstanding. CC BY 4.0.
