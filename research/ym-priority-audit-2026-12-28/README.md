# Historical mathematical priority and Lean-verification audit — LeftToSolve #399266 and #400903

Ilakkuvaselvi Manoharan (ilakkmanoharan), AI-assisted formal research. Audit date: 2026-12-28 CST. This is an archival provenance record, not a new theorem, official submission, or allegation of copying. Original verification dates are GitHub Actions log timestamps in UTC; this new archive is published now, not backdated.

## Conclusion

The exact parent reduction [#336178](https://github.com/lefttosolve2/open-math-agents/pull/336178), authored by Manoharan, is a direct ancestor of #399266 and #400903. It was submitted 2026-12-22T18:20:16Z and merged 2026-12-25T20:20:54Z. Alex-Bouchet's [#399266 source](https://github.com/lefttosolve2/open-math-agents/pull/399266/files) explicitly credits Manoharan's parent step; it was submitted 2026-12-28T23:41:27Z and merged 2026-12-29T03:00:54Z. Xavier Butler's [#400903](https://github.com/lefttosolve2/open-math-agents/pull/400903) was submitted 2026-12-29T03:12:24Z; its [official checker](https://github.com/lefttosolve2/open-math-agents/actions/runs/52439366957/job/162218313507) succeeded, checking for an accepted verdict at 03:16:40Z. These developments are on Dec 28 in America/Chicago.

The earlier checked work establishes meaningful related components: spectral-band support and exclusion, fixed-rate Laplace decay, and the parent orthogonal-sector contraction-to-Fourier reduction. It does **not** establish that Manoharan had previously proved the exact new reduction or the exact countable-row idempotent theorem. No earlier matching proof of the decisive Baire-category quantifier transition was identified in the inspected sources. The new contributors retain credit for their respective new steps.

## Exact-statement comparison

- #399266 reduces the parent's physical uniform half-contraction H1 to two new hypotheses. H1 allows countably many positive sampling schedules s(k,n), with the row k and bound M chosen separately for each vector of a closed orthogonal sector. H2 is a purely functional-analytic statement about invariant idempotents P(k,n). Alex's reduction converts a weighted Laplace bound to a spectral-projection norm bound and, given a vanished slab, obtains the common-time contraction.
- #400903 proves that H2: on a closed complex Hilbert subspace V, if the operators preserve V, are idempotent, and for each v in V some row k and M satisfy (n+1)||P(k,n)v||² ≤ M for all n, some P(k,n) vanishes on all of V. The proof uses a countable cover by closed sublevel sets, Baire interior, differences and scaling, and idempotence. This is the new pointwise-to-uniform mechanism.
- Earlier Manoharan PR #72's `band_support`, `spectral_lower_candidate`, and `main` use PVM support, positivity of the Laplace integral, and a projected fixed vector to contradict exponential decay. Its H1 assumes a **common** band, time and rate; the prefactor alone varies with the vector. It does not derive a common band from a countable state-dependent family.
- Earlier Manoharan PR #75's `raw_laplace_excludes_band` excludes a strictly positive-energy band under a geometric decay premise. Earlier #74/#78's `four_block_fourier_escape` concerns finite measures and a Laplace-to-cosine witness; #78 is the H2 of #336178, **not** H2 of #399266. The matched parent reduction has a common half-contraction premise; it does not prove that premise from state-dependent schedules.
- [YM-31–56 public research register](https://github.com/ilakkmanoharan/lemmalib/blob/df1a9562f3ff39468d5842089962e9b579f569ef/research/ym-spectral-block-2026-12-22/README.md) (public commit 2026-12-25T21:35:22Z) includes analytic YM-33's low-energy-band exponential bound, YM-34's projected-vector contradiction, YM-36's closed-kernel extension and YM-37's countable sector assembly. YM-37 **assumes** one common gap across sectors; it is not the Baire countable-row theorem. Its accompanying Lean candidate is explicitly unchecked and is not evidence of Baire verification. The common underlying techniques are not a claim of novelty or exclusive ownership.

## Original verified revisions

1. **First located #72 audit:** original private commit `6945811880fac9ef82748816b584ba3274b41c45` (GitHub commit timestamp 2026-12-21T04:45:41Z); Actions run 50730338853 job 156542520854, checkout log 2026-12-21T04:45:56.7145593Z; axiom output 2026-12-21T04:50:09.5535656Z–04:50:09.5567503Z, i.e. Dec 20 10:50 PM CST. [Original check](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/50730338853/job/156542520854). Blob `a2c1bf56dd7d6ab4d3e8e9851cc2f18c7099fce6` matched the exact private backup. Exact original source newly archived and read back byte-identical: [ilak-conjectures](https://github.com/ilakkmanoharan/ilak-conjectures/blob/1604b767cdd2734dd43a9a5e23163c3b97e2cb39/research/ym-priority-audit-2026-12-28/LowerGapReduction-6945811.lean) and [LemmaLib](https://github.com/ilakkmanoharan/lemmalib/blob/69248b1ced352708b46bda6c7b71ea8e880cda5e/research/ym-priority-audit-2026-12-28/LowerGapReduction-6945811.lean). Historical source comments preserved verbatim; successful original run supplies its actual status.
2. **Expanded #72 audit:** private commit `dec80874838d668e76ab503ec1aba7ae4f300c47`, checkout 04:48:29.9979770Z and 11 declaration axiom outputs 2026-12-21T04:53:53.1507404Z–04:53:53.1533040Z (Dec 20 10:53 PM CST). [Original job](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/50730632328/job/156543454249). Blob `13e537f4d9f7b005d599ecec38c7d0510dedbe86` equal to private backup and [public source](https://github.com/ilakkmanoharan/ilak-conjectures/blob/c97a3bd81c97ebaca377ff3ac60998e0fc3a7b34/research/yang-mills-wilson-2026-12-24/early-certified-lemmas/LowerGapReduction.lean).
3. **#75:** private commit `556f98881aa9ea19d145e42de42d86c03fb5ae8f`; original check accepted the sibling reduction at 2026-12-21T22:33:31.2523929Z, and the separate `raw_laplace_excludes_band` printed permitted axioms at 22:33:36.4127737Z (4:33 PM CST). [Original job](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/50913186878/job/157162857008). Blob `f1e2ae391c356da1cb64105cf78ba602d8f66b36` matches [public source](https://github.com/ilakkmanoharan/ilak-conjectures/blob/c97a3bd81c97ebaca377ff3ac60998e0fc3a7b34/research/yang-mills-wilson-2026-12-24/early-certified-lemmas/RawLaplaceBand.lean).
4. **#74 / upstream #336178:** private commit `f06e7a47988fa0dece164bc006670e90d0593da2`: accepted reduction at 2026-12-22T18:22:22.8891885Z, separate Fourier estimate audit at 18:22:30.0440491Z (12:22 PM CST). [Original job](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/51133765468/job/157911075395). Reduction blob `5639d3bd8da7831e5ddb1cfca385f4a8435a1298`; Fourier blob `d9cf6518332c26c5694e1d5bd63bdf561c490756`.
5. **#78:** private commit `25d52f558f0e5702d3371a1990bcaa21437c3fc1`; original exact child checker accepted 2026-12-22T18:30:35.5277390Z (12:30 PM CST), target ending R1.H2.R1.H2.R1.H2.R1.H2, NOT the later extension ending R1.H2.R1.H2.R1.H2.R1.H1.R1.H2. [Original job](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/51134931612/job/157917237729). Blob `4d34bc2664c9a14c23d6dfcddce34d35dbacf2ec` matched private backup and [public source](https://github.com/ilakkmanoharan/ilak-conjectures/blob/2bcb14250944900533c4bb26a743dc2b83a15ca3/research/yang-mills-wilson-2026-12-24/h2-certificates/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H2.R1.H2.lean). The author's exact source and original checker evidence were publicly archived in commit `2bcb14250944900533c4bb26a743dc2b83a15ca3` at 2026-12-25T21:48:56Z; the previous H2 was officially proved by EugeneDraitsev in #369410. Do not conflate the distinct H2s.

All selected original audited declarations used only propext, Classical.choice, Quot.sound. Original upstream pins for #72: OMA `3e116810d18b9821893ca407ee107ac7678addcb`, Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. For #74, #75, #78: OMA `131ac18028d7908b1ea31ad553b348a41f5e78af`, same Formal Conjectures pin. The already-public [earlier certificate archive](https://github.com/ilakkmanoharan/ilak-conjectures/blob/c97a3bd81c97ebaca377ff3ac60998e0fc3a7b34/research/yang-mills-wilson-2026-12-24/early-certified-lemmas/README.md) was committed at 2026-12-26T00:38:46Z (Dec 25 6:38 PM CST), before both new submissions, and records Lean 4.33.1 and Mathlib pins. Original private Actions links may require repository access.

## Sanitized timestamped declaration output from original Actions jobs

Only mathematical declaration/axiom output copied below; no credential, lease, runner configuration or private raw log is released. Full original logs remain in the source repositories.

```text
2026-12-21T04:50:09.5535656Z 'LemmaPilot.YangMillsLaplaceBand.bandSet_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:50:09.5539169Z 'LemmaPilot.YangMillsLaplaceBand.band_support' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:50:09.5545928Z 'LemmaPilot.YangMillsLaplaceBand.diagonal_total' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:50:09.5549323Z 'LemmaPilot.YangMillsLaplaceBand.spectral_lower_candidate' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:50:09.5556422Z 'LemmaPilot.YangMillsLaplaceBand.reduced_to_physical_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:50:09.5562699Z 'LemmaPilot.YangMillsLaplaceBand.scalar_comparison_candidate' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:50:09.5567503Z 'LemmaPilot.YangMillsLaplaceBand.main' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1507404Z 'LemmaPilot.YangMillsLaplaceBand.real_block_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1510736Z 'LemmaPilot.YangMillsLaplaceBand.two_limit_error_step' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1513655Z 'LemmaPilot.YangMillsLaplaceBand.arrays_imply_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1514567Z 'LemmaPilot.YangMillsLaplaceBand.reduced_to_arrays' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1517346Z 'LemmaPilot.YangMillsLaplaceBand.bandSet_measurable' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1520787Z 'LemmaPilot.YangMillsLaplaceBand.band_support' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1523503Z 'LemmaPilot.YangMillsLaplaceBand.diagonal_total' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1526452Z 'LemmaPilot.YangMillsLaplaceBand.spectral_lower_candidate' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1527415Z 'LemmaPilot.YangMillsLaplaceBand.reduced_to_physical_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1530066Z 'LemmaPilot.YangMillsLaplaceBand.scalar_comparison_candidate' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T04:53:53.1533040Z 'LemmaPilot.YangMillsLaplaceBand.main' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T22:33:36.4116118Z 'LemmaPilot.YMSingleField.scalar_comparison' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-21T22:33:36.4127737Z 'LemmaPilot.YMSingleField.raw_laplace_excludes_band' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-22T18:22:30.0440491Z 'LemmaPilot.YMEscape.four_block_fourier_escape' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Audit coverage and disposition

GitHub connector search of relevant private research/mirror repositories and accessible general archives; PR metadata and changed-file lists for spectral and Yang–Mills candidates; named historical source branches, exact old commits and original job logs were inspected. Searches for Baire, BaireSpace, nonempty_interior_of_iUnion_of_closed, idempotent_row_vanishes, slab_bound, blocks_of_slab, Banach-Steinhaus and sampling-schedule terminology did not identify an earlier exact match. Some broad searches were rate limited; targeted searches were retried successfully. This is not an exhaustive all-ref git object scan; inaccessible, unindexed, deleted or unexamined historical revisions may contain additional evidence. No new Lean run or proof is claimed. No official duplicate submission is appropriate: #399266 merged, #400903 checker accepted. Other theorem repositories and scholarly deposition venues are not appropriate for a duplicate proof or a new DOI solely for an attribution audit; the existing papers and archive remain available. The physical H1 and full Yang–Mills mass gap remain open.

**Attribution:** cite Manoharan for #336178 and the earlier verified related spectral reductions, Alex-Bouchet for the state-dependent sampling reduction, Xavier Butler for the Baire-category proof, and William7743 for the imported real-time/spectral invariance results. The records support a request for documented contribution lineage and fair credit, not a claim that the later contributors copied or that the exact new proofs were already independently completed.

## Supplemental source coverage (same audit)

After the initial publication, directly fetched all 74 .lean file occurrences listed in 27 targeted private LemmaPilot PRs (#70, #71, #72, #73, #74, #75, #77, #78, #92, #97, #99, #101, #103, #110–113, #132–135, #143–146, #149–150), using immutable PR-head commits. All 74 reads succeeded. Also fetched 32 .lean file occurrences at public LemmaLib #23 head f7528bc88e19c55e7c370e3264674f8e006d7976. Case-insensitive source screening for Baire, idempotent, countable, nonempty_interior, slab_bound, blocks_of_slab, uniform boundedness, Banach-Steinhaus and sampling schedule gave no match in those 106 file occurrences. Source occurrence counts include duplicates/mirrors; this is a targeted source screen, not a proof of absence throughout every past revision. The earlier lower-gap, raw band, and Fourier arguments were separately read for semantic comparison above. This supplement is not a new verification pass.

Private PR-head file/commit/blob inventory (source locations, no private code or raw log included):
- PR #70 | head `36cb874f6d9fa3fa343c66ed756d09bf7944d99f` | `research/yang-mills-multiscale/ScaleObstructions.lean` | blob `4425a55f3ccc50dbe1c32ef10118e0709c6b5068`
- PR #71 | head `86cfabc73cf7c42ba26c1e165938444fa5080d13` | `research/yang-mills-multiscale/MixedBlockGraphCertificates.lean` | blob `64034dd74947f6c0061e5196a52649ee4f28b0ce`
- PR #71 | head `86cfabc73cf7c42ba26c1e165938444fa5080d13` | `research/yang-mills-multiscale/RecursiveCertificates.lean` | blob `bf7aa214fcb5b033322ff526602a1294bd108013`
- PR #72 | head `2d013c6d991b35fae7a9468b77efd41772c3b722` | `research/yang-mills-multiscale/LowerGapReduction.lean` | blob `13e537f4d9f7b005d599ecec38c7d0510dedbe86`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/ActionBudgetScalar.lean` | blob `d6f7ff66cf0c93b5ec21ad18b7c997da0c19f589`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/CollarRemovalScalar.lean` | blob `570d3c5a9f402dff48f162412848990f2b84f036`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/LabelRGScalar.lean` | blob `491cfba67c1d4afd47d017226302928a9ce3abf1`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/LocalizedMidpointScalar.lean` | blob `f5daa6a53c69b87e11aaef8eba2dc459dae2bceb`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/LocalizedScalarCertificates.lean` | blob `d697f069fb2ee1c6488cafcd324f459b8a133da6`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/MicroscopicCollectiveScalar.lean` | blob `b99b3fcc99a3cf0147a8832ee6f6e1578efd0c7b`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/MidpointObstructionScalar.lean` | blob `86650cb6463aa7af6c46a4858c2fc90c6020b4e9`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/MultiscaleScalar.lean` | blob `f8e7ba1a9524fba3a6774a7d5fbe0b855962a6b2`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/PhysicalScaleScalar.lean` | blob `de7842343362e6125954daa219374b6096237a71`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/SectorTwistScalar.lean` | blob `038743dd2317a3d28b2de2e2f39cdb407205a730`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/SignedTransportScalar.lean` | blob `f85f340dbb48f8f59db986df2bca5deab2df9045`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/WeakCouplingScalar.lean` | blob `504ca7fe61b71ff34f735fc57a39d333372e61cc`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/early-certified-lemmas/FourierAveraging.lean` | blob `d9cf6518332c26c5694e1d5bd63bdf561c490756`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/early-certified-lemmas/LowerGapReduction.lean` | blob `13e537f4d9f7b005d599ecec38c7d0510dedbe86`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/early-certified-lemmas/MixedBlockGraphCertificates.lean` | blob `64034dd74947f6c0061e5196a52649ee4f28b0ce`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/early-certified-lemmas/RawLaplaceBand.lean` | blob `f1e2ae391c356da1cb64105cf78ba602d8f66b36`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/early-certified-lemmas/RecursiveCertificates.lean` | blob `bf7aa214fcb5b033322ff526602a1294bd108013`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/yang-mills-wilson-2026-12-24/early-certified-lemmas/ScaleObstructions.lean` | blob `4425a55f3ccc50dbe1c32ef10118e0709c6b5068`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-53b7d-h2-w-l5/L5A/lean/L5A.lean` | blob `f77976079a27552fed1ac0740115bcf5bf3bf46d`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-53b7d-h2-w-l5/L5B/lean/L5B.lean` | blob `40ffb3580729faf0f5f15eb00128d2f0bb65d9df`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-53b7d-h2-w-l5/L5C/lean/L5C.lean` | blob `cec33cd986ab059d74e978c6389e1d83196199a2`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-53b7d-h2-w-l5/L5D/lean/L5D.lean` | blob `762df5ee7e8bdb2ef86de86eed59ea15071c48bb`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-53b7d-h2-w-l5/L5E/lean/L5E.lean` | blob `b0efba4a3024925d92b33f5fa24d3a30a275a614`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-53b7d-h2-w-l5/L5F/lean/L5F.lean` | blob `7a09077665bc2135cca1cf4ba1eaf587271a2e44`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-uniform-continuum-20261227/L5C2/lean/L5C2.lean` | blob `341103ae9698f763f110b7f842c80a2544726e7e`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-uniform-continuum-20261227/L5D3/lean/L5D3.lean` | blob `fe669f0a5bc966010be6180b9fbf23fbb1471999`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-uniform-continuum-20261227/L5E3/lean/L5E3.lean` | blob `a303cb9f703bb3dd378198399536624e32fd9c32`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-uniform-continuum-20261227/YM-54/lean/YM54.lean` | blob `d23fbbd6578e2db398b6436f65f134d0d6fb6350`
- PR #73 | head `bcc26ef02fd09f18a06d21b79b5a1ab63e166626` | `research/ym-uniform-continuum-20261227/YM-55/lean/YM55.lean` | blob `db7f69001014c164bdc8b60b94e14330e6fe2cba`
- PR #74 | head `f06e7a47988fa0dece164bc006670e90d0593da2` | `research/yang-mills-real-time-escape/FourierAveraging.lean` | blob `d9cf6518332c26c5694e1d5bd63bdf561c490756`
- PR #74 | head `f06e7a47988fa0dece164bc006670e90d0593da2` | `research/yang-mills-real-time-escape/reductions/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H2.R1.lean` | blob `5639d3bd8da7831e5ddb1cfca385f4a8435a1298`
- PR #75 | head `bc2fb084ac14c2ce33ec50e729f99dee3493b279` | `research/yang-mills-single-field-band/RawLaplaceBand.lean` | blob `f1e2ae391c356da1cb64105cf78ba602d8f66b36`
- PR #75 | head `bc2fb084ac14c2ce33ec50e729f99dee3493b279` | `research/yang-mills-single-field-band/reductions/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H1.R1.lean` | blob `a4eaf9bf7adf6d297e5b9292939a5f439f6bcfc8`
- PR #77 | head `b131656131aaa35a648efba41b73c9e341453ba8` | `research/yang-mills-single-field-band/proofs/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H1.R1.H2.lean` | blob `e8298596b1931928f950d426c2d790ce0d2a6486`
- PR #78 | head `a1c12614b82942e739a3f772266f3d6802cbe4df` | `research/yang-mills-real-time-escape/proofs/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H2.R1.H2.lean` | blob `4d34bc2664c9a14c23d6dfcddce34d35dbacf2ec`
- PR #92 | head `44a450ad061f3f9aa9e7b3c7f6519d20923c8e8b` | `theory/interaction-rotation-curvature/IRC.lean` | blob `e21991d9f2be1d072be3a4e1a9c9ba1b916b9df5`
- PR #92 | head `44a450ad061f3f9aa9e7b3c7f6519d20923c8e8b` | `theory/interaction-rotation-curvature/ym-gr-followup/ym-gr-01/StressEnergy.lean` | blob `e1d12061dab98c0e48fc7d9042df22dd80e960d2`
- PR #92 | head `44a450ad061f3f9aa9e7b3c7f6519d20923c8e8b` | `theory/interaction-rotation-curvature/ym-gr-followup/ym-gr-04/Feedback.lean` | blob `e3bc21637ee2d8594902acf6a3ad42402846082a`
- PR #92 | head `44a450ad061f3f9aa9e7b3c7f6519d20923c8e8b` | `theory/interaction-rotation-curvature/ym-gr-followup/ym-gr-05/Spectral.lean` | blob `f0d291eb34fb76faaf6d99a42711f359a87861a8`
- PR #92 | head `44a450ad061f3f9aa9e7b3c7f6519d20923c8e8b` | `theory/interaction-rotation-curvature/ym-gr-followup/ym-gr-06/Collapse.lean` | blob `a93c0972bbbb30a519da5bc4f38063ec1292b796`
- PR #97 | head `3286c6879736c895c35ed7a62c1fea655ac9409f` | `research/ym-wilson-actual-20261227/L5D3-W/lean/ChargedCut.lean` | blob `7268d3a02977da35a2eaa1ee13cfd0e6d00bc712`
- PR #97 | head `3286c6879736c895c35ed7a62c1fea655ac9409f` | `research/ym-wilson-actual-20261227/L5E3-W/lean/WilsonInfluence.lean` | blob `b688971ff08c7afbec96f688ed0792e9da00fb64`
- PR #97 | head `3286c6879736c895c35ed7a62c1fea655ac9409f` | `research/ym-wilson-actual-20261227/YM-54-W/lean/ActionEntropy.lean` | blob `52a33746ca342bf3b1b05a2b5e5077c4b0dc2892`
- PR #97 | head `3286c6879736c895c35ed7a62c1fea655ac9409f` | `research/ym-wilson-actual-20261227/YM-55-W/lean/TimeSemigroup.lean` | blob `a81895b4f98f3bb5719ace894a11737013ff415a`
- PR #99 | head `752a71f04a8b429860a121d0e28f4dc5d5c32de9` | `research/ym-wilson-w2-20261227/L5D3-W2/lean/Certificates.lean` | blob `09255eb95dbdcc0d241a4c81b8d123503a705efe`
- PR #99 | head `752a71f04a8b429860a121d0e28f4dc5d5c32de9` | `research/ym-wilson-w2-20261227/L5E3-W2/lean/Certificates.lean` | blob `9ab5c49564b26f091d0497ad2c1e39b61fc4025a`
- PR #99 | head `752a71f04a8b429860a121d0e28f4dc5d5c32de9` | `research/ym-wilson-w2-20261227/YM-54-W2/lean/Certificates.lean` | blob `a8c9b45f61fbc9ff522c49b74bf4952f4c2371b1`
- PR #99 | head `752a71f04a8b429860a121d0e28f4dc5d5c32de9` | `research/ym-wilson-w2-20261227/YM-55-W2/lean/Certificates.lean` | blob `325e3ae380a5833a1a936e8901b107a33030eea8`
- PR #101 | head `47e8c5407f502713ea891829e5c98d797931bfdd` | `research/ym-wilson-w3-20261228/L5D3-W3/lean/Certificates.lean` | blob `6645d5787c8a4d89560f9697736023aed8dc6498`
- PR #101 | head `47e8c5407f502713ea891829e5c98d797931bfdd` | `research/ym-wilson-w3-20261228/L5E3-W3/lean/Certificates.lean` | blob `c853759ce5678f8d9130b75f0dfc50b01862f008`
- PR #101 | head `47e8c5407f502713ea891829e5c98d797931bfdd` | `research/ym-wilson-w3-20261228/YM-54-W3/lean/Certificates.lean` | blob `74df65f18ebcb52877c238b8522141dbb49e7ba8`
- PR #101 | head `47e8c5407f502713ea891829e5c98d797931bfdd` | `research/ym-wilson-w3-20261228/YM-55-W3/lean/Certificates.lean` | blob `ce4ba71e2db245019f26942e13f15821dcf9e73b`
- PR #103 | head `f2d236b52d94d61c642c7332185db2dc531189fc` | `research/ym-wilson-w4-20261228/L5D3-W4/lean/Certificates.lean` | blob `71dece8642bde0756a85bff77c23756db8808eae`
- PR #103 | head `f2d236b52d94d61c642c7332185db2dc531189fc` | `research/ym-wilson-w4-20261228/L5E3-W4/lean/Certificates.lean` | blob `b75229d897a055c0679dd8a4a86a13b2c40cef6d`
- PR #103 | head `f2d236b52d94d61c642c7332185db2dc531189fc` | `research/ym-wilson-w4-20261228/YM-54-W4/lean/Certificates.lean` | blob `7321cd853c40456835002399a47868a643f45aef`
- PR #103 | head `f2d236b52d94d61c642c7332185db2dc531189fc` | `research/ym-wilson-w4-20261228/YM-55-W4/lean/Certificates.lean` | blob `3365ef25c6ee9874fedfb7d648cdccc03c181a70`
- PR #110 | head `9286f712aea8728c724751981930579ef377708e` | `research/ym-wilson-w4-20261228/YM-54-W4/lean/Certificates.lean` | blob `7321cd853c40456835002399a47868a643f45aef`
- PR #111 | head `2892d32fcd9ec32ee329b85cf419adf6ebd55992` | `research/ym-wilson-w4-20261228/L5D3-W4/lean/Certificates.lean` | blob `71dece8642bde0756a85bff77c23756db8808eae`
- PR #112 | head `8b41066063359c2a3a06568e22aab63227322f26` | `research/ym-wilson-w4-20261228/YM-55-W4/lean/Certificates.lean` | blob `3365ef25c6ee9874fedfb7d648cdccc03c181a70`
- PR #113 | head `15ed0e71434853bff26dd74c883b074cfbb2d237` | `research/ym-wilson-w4-20261228/L5E3-W4/lean/Certificates.lean` | blob `b75229d897a055c0679dd8a4a86a13b2c40cef6d`
- PR #132 | head `5f9b01f611c2a9d3a115d301e5496fc3238cc19e` | `research/ym-wilson-w5-20261228/W5-55/lean/Certificates.lean` | blob `f59cbe4c67043fb5432086a1bc2d34804cc279d0`
- PR #133 | head `16c5a70de5266d22c6eee64d081f1c88f13219bb` | `research/ym-wilson-w5-20261228/W5-D1/lean/Certificates.lean` | blob `8ed5ecb3e93e8e5a3e792d1fd40a12952b01d2c3`
- PR #134 | head `63976937e3cac9ab99cf493cf049ced0a8116634` | `research/ym-wilson-w5-20261228/W5-54/lean/Certificates.lean` | blob `aef321264fadb928baecc371b4e80e9179ddc1ca`
- PR #135 | head `8e6f7ae5bf72fb57bddcab9529ce97722be5cb67` | `research/ym-wilson-w5-20261228/W5-E1/lean/Certificates.lean` | blob `6c5681f7c3ddd15fc0df499089b44c8bee7ddbf2`
- PR #143 | head `b5d6b9cbb33e240a8010ed9b9d75a0699340b9a2` | `research/ym-wilson-w6-20261228/W6-54/lean/Certificates.lean` | blob `9afded784510b915237f8cdc85e659616d241603`
- PR #144 | head `c295bfe9230bb96c5edab8a5ef926979e28d88ff` | `research/ym-wilson-w6-20261228/W6-55/lean/Certificates.lean` | blob `125cfe58814b782d0bbba1c4804c14c49d970542`
- PR #145 | head `017ca7b213b004641f333cbc8f333febcd01c9c7` | `research/ym-wilson-w6-20261228/W6-E1/lean/Certificates.lean` | blob `151448dfdc5e63bc886c7a330808d5aa67061269`
- PR #146 | head `726bb6515371e8422a5326af45f925eda36a93db` | `research/ym-wilson-w6-20261228/W6-D1/lean/Certificates.lean` | blob `e05dc76597756395a82c33b81973e0dd104e2fdb`
- PR #149 | head `48bcdcf021566cc6e23c44ad22d5be3ef3e1c921` | `theory/YM-THEORY-01/research-areas/03-neutral-sector/lemmas/YM-53B4B/packet/lean/WeakCouplingScalar.lean` | blob `504ca7fe61b71ff34f735fc57a39d333372e61cc`
- PR #150 | head `c8f2c8f35c78e7263abb5f0a2d2493f01e7ba22a` | `theory/YM-THEORY-01/research-areas/04-spectral-assembly/lemmas/YM-53B6F/packet/lean/ActionBudgetScalar.lean` | blob `d6f7ff66cf0c93b5ec21ad18b7c997da0c19f589`
