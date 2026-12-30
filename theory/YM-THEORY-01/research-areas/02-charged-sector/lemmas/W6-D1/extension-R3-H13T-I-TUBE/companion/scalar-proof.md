# H13T-I-TUBE.R01.H01.P01 — Checked coordinate partition and two-axis obstruction

Ilakkuvaselvi Manoharan • independent researcher, Naperville, Illinois, USA • ORCID 0009-0008-8073-5416
30 December 2026 | v0.1 | scoped Lean proof companion; AI-assisted derivation/writing, independent human review not recorded.

## Abstract

Three scalar propositions used in the cycle-coordinate tube obstruction have exact Lean kernel and permitted-axiom receipts. The mathematical geometry and physical Wilson occupation are not formalized by these propositions.

## Statements and proofs

P01-a: If a²+b²+c²+d²=1, then 4(b²+c²)+4(a²+d²)=4, by regrouping. This is the squared norm partition in the fixed-axis quaternion coordinates, after the analytical quaternion matrix identification.

P01-b: If u²+v²+w²=1 then 4(1−u²)+4(1−v²)=4(1+w²)≥4. The Lean theorem states the inequality. For two independent untwisted holonomies i and j these are the two squared defects when conjugating by an imaginary unit axis.

P01-c: If d,e≥0 and d²+e²≥4, then d+e≥2. Since de≥0, (d+e)²≥4 and d+e≥0; assuming d+e<2 contradicts positivity of (2−d−e)(2+d+e). Thus the cylinder containing the two noncommuting holonomies cannot lie entirely in the small existential-axis tube U_B when B<1.

## Exact checked declarations and source

WilsonCycleTube.plus_minus_squares; WilsonCycleTube.two_axis_squared_obstruction; WilsonCycleTube.sum_defects_ge_two. Source formal/CycleTube.lean, blob b1975716817bb7f6f4c6f6315be32477df6d952f; SHA-256 621b720c6d1ad3edaf0cea20fb71fa07ccd50fa7df0a5d8c893bb3894efb6bb7.

Lean 4.19.0 (6caaee842e94), Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Actual isolated public standard job 163114880605, audit commit 9cb3b61c36939c77a24952c8d8cf2147b730f802, completed successfully; all three declarations depend only on propext, Classical.choice, Quot.sound. Exact source and two pin blobs read back and matched independently. Source check timestamp 2026-12-30 07:46:12 UTC.

Evidence: https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52705509429/job/163114880605

## Scope and routing

The check applies to these three scalar propositions only, not the graph, SU(2) representation, Haar simplex integral, conditional bridge law or continuum gap. Those steps remain analytic or open in the parent and two companion papers. The exact scalar helpers are elementary and no separate novelty or registered eligible external target has been shown. Public archival evidence is not official upstream acceptance. Reproduce using the pinned formal files and lake env lean CycleTube.lean with the pinned Mathlib checkout. See evidence/KERNEL_RECEIPT.json for exact hashes and checker scope.
