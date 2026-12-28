# SRCM-25: Conservation constraints and collapse heating

Research ID SRCM-25-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-25 — Conservation constraints and collapse heating

**Question 25.** Can irreversible commit dynamics conserve energy and other charges?

**Definition.** On finite dimensions take self-adjoint Hamiltonian $H$, self-adjoint Lindblad operator $L$, and proposed generator $\dot\rho=-i[H,\rho]/\hbar-(\gamma/2)[L,[L,\rho]]$, $\gamma\ge0$ with units set by $L$. This describes ensemble dynamics, not a unique trajectory law.

**25A (expectation identity).** Use trace cyclicity twice: $\operatorname{Tr}(H[L,[L,\rho]])=\operatorname{Tr}(\rho[L,[L,H]])$. Hamiltonian part contributes zero. Hence $d\langle H\rangle/dt=-(\gamma/2)\operatorname{Tr}(\rho[L,[L,H]])$. If $[L,H]=0$, mean energy is conserved. For $\gamma>0$ and all density states, exact zero derivative implies $[L,[L,H]]=0$ because rank-one expectations separate Hermitian operators. In an eigenbasis of $L$, the $(i,j)$ entry is $(\ell_i-\ell_j)^2H_{ij}$, so this implies $[L,H]=0$ in this restricted finite one-Hermitian-operator model. This converse need not be used for arbitrary dissipators or multiple additional generators.

**25B (heating counterexample).** Set $L=Z$, $H=\hbar\omega X/2$ with $\omega>0$. Then $ZHZ=-H$ and generator dissipator is $\gamma(Z\rho Z-\rho)$. Thus $d\langle H\rangle/dt=-2\gamma\langle H\rangle$; a ground state initially increases energy at rate $\gamma\hbar\omega$. Collapsing in a noncommuting basis need not conserve energy. Exact two-level transfer of mass $t$ from population 0 to 1 produces numerator change $(E_1-E_0)t$; same-level transfer conserves energy. This is the Lean abstraction, not a proof of the operator identity.

**25C (covariant balance).** If physical collapse changes matter stress-energy, a gravitational model must ensure $\nabla_\mu (T^{\mu\nu}_{matter}+T^{\mu\nu}_{commit})=0$ consistently with the contracted Bianchi identity. A formal residual cannot be declared a physical source. A candidate action, causal flux, positivity and actual local conservation are needed, not just cancellation of global numbers.

**H25.** Construct a local and covariant compensating stress tensor or prove the selective dynamics conserves the required charges with testable predictions. Distinguish ensemble mean from event-wise exact conservation. Dependencies 22/23, 25A/B then 25C.

**Lean evidence.** `energy_transfer`, `equal_energy_transfer`, `energy_budget`. Exact finite energy numerator and algebraic balance; Lindblad, stress tensors and Bianchi compatibility are not kernel-checked. Synthetic checks: 1,960.

## Reproducibility

Run `lean lean/SRCMIII.lean` (Lean 4.19.0) with the shared SRCM-III packet, then `python experiments/run.py` and `python -m unittest discover -s tests -v`. Compare evidence files and SHA256SUMS. No observational data were used.

## References and context

1. A. Bassi, K. Lochan, S. Satin, T. P. Singh and H. Ulbricht, *Models of wave-function collapse, underlying theories, and experimental tests*, Rev. Mod. Phys. 85, 471 (2013). https://arxiv.org/abs/1204.4325
2. R. Tumulka, *A relativistic version of the Ghirardi-Rimini-Weber model*, J. Stat. Phys. 125, 821–840 (2006). https://doi.org/10.1007/s10955-006-9227-3
3. C. J. Fewster and R. Verch, *Quantum fields and local measurements*, Commun. Math. Phys. (2020). https://doi.org/10.1007/s00220-020-03800-6
4. A. M. Gleason, *Measures on the closed subspaces of a Hilbert space*, J. Math. Mech. 6, 885–893 (1957). https://mathweb.ucsd.edu/~nwallach/gleasonq.pdf
5. D. Frauchiger and R. Renner, *Quantum theory cannot consistently describe the use of itself*, Nat. Commun. 9, 3711 (2018). https://arxiv.org/abs/1604.07422
6. K.-W. Bong et al., *A strong no-go theorem on the Wigner's friend paradox*, Nat. Phys. 16, 1199–1205 (2020). https://doi.org/10.1038/s41567-020-0990-x
7. Y. Y. Fein et al., *Quantum superposition of molecules beyond 25 kDa*, Nat. Phys. 15, 1242–1245 (2019). https://doi.org/10.1038/s41567-019-0663-9
8. SRCM-I, https://doi.org/10.5281/zenodo.25704142 ; SRCM-II, https://sci-layer.vercel.app/articles/single-reality-commit-model-ii . These are the author's earlier preprints, not independent confirmations.
