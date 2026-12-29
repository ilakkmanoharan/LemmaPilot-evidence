# W6-D1.R3.H9 verification matrix
Updated 2026-12-29T17:40Z. Source/PDF and Lean hashes pinned in SHA256SUMS, component PR revisions in BATCH_REGISTRATION.json. Full formal statements absent, no checker or axiom judgment.

| ID | Exact analytical statement or declaration | Scope/dependency | Kernel/axioms | Evidence/next |
|---|---|---|---|---|
| R1 | P4 P3^-1 P5^-1 P1^-1 P6 P2=I; any ordered tuple with product I realized by tree-gauge links | explicit group cancellation and inverse construction | Full theorem not formalized; unobserved | companion/bianchi.md, bianchi-VERIFICATION; formalize group/transport indexing |
| R1.H1 | odd cube sum deficits >=6-3 sqrt(3), sharp on isolated cube; U_sigma >=(6-3 sqrt(3))N_odd/4 | R1, quaternion angle triangle, Jensen, four-cube incidence | full theorem not formalized; unobserved | companion/frustration.md, evidence/cube_check.json synthetic only |
| R1.H1 helper | WilsonCube.sharp_constant_bounds | scalar constant only | candidate unexecuted; unobserved | formal/CubeBudget.lean; pinned runner |
| R1.H1 helper | WilsonCube.incidence_energy_lower | assumes summation and incidence bounds | candidate unexecuted; unobserved | same source; pinned runner |
| Consequences | finite volume partition ratio bound and exact coboundary transport of matched observables | parent, H6 Haar-ball lower bound; edge sign action on Haar product | analytic only; unobserved | manuscript.md; physical boundary and sparse defects open |

No approved official proof receipt; no sorry or custom axiom declared. A paper or synthetic success is not proof delivery.
