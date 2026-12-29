# Public evidence index — Yang–Mills attribution review
**Ilakkuvaselvi Manoharan (ilakkmanoharan)** · December 28, 2026

This public index replaces private LemmaPilot PR and Actions links for attribution discussions. The public records contain exported source snapshots and selected verification evidence, not access to the original restricted repository or its full CI logs. All local dates below are CST (UTC−6).

## December 20: spectral-band verification

- December 20, 10:50 PM CST (2026-12-21 04:50:09 UTC): original run 50730338853, job 156542520854; commit `6945811880fac9ef82748816b584ba3274b41c45`, source blob `a2c1bf56dd7d6ab4d3e8e9851cc2f18c7099fce6`.
- [Public Lean source snapshot](https://github.com/ilakkmanoharan/ilak-conjectures/blob/1604b767cdd2734dd43a9a5e23163c3b97e2cb39/research/ym-priority-audit-2026-12-28/LowerGapReduction-6945811.lean)
- December 20, 10:53 PM CST (2026-12-21 04:53:53 UTC): expanded 11-declaration audit, original run 50730632328, job 156543454249; commit `dec80874838d668e76ab503ec1aba7ae4f300c47`, source blob `13e537f4d9f7b005d599ecec38c7d0510dedbe86`.
- [Public expanded Lean source snapshot](https://github.com/ilakkmanoharan/ilak-conjectures/blob/c97a3bd81c97ebaca377ff3ac60998e0fc3a7b34/research/yang-mills-wilson-2026-12-24/early-certified-lemmas/LowerGapReduction.lean)
- [Historical verification audit](README.md)

## December 21: Laplace band-exclusion proof

- December 21, 4:33 PM CST (2026-12-21 22:33:36 UTC): original run 50913186878, job 157162857008; commit `556f98881aa9ea19d145e42de42d86c03fb5ae8f`, source blob `f1e2ae391c356da1cb64105cf78ba602d8f66b36`.
- [Public Lean source](https://github.com/ilakkmanoharan/ilak-conjectures/blob/c97a3bd81c97ebaca377ff3ac60998e0fc3a7b34/research/yang-mills-wilson-2026-12-24/early-certified-lemmas/RawLaplaceBand.lean)
- [Official reduction PR #333550](https://github.com/lefttosolve2/open-math-agents/pull/333550): submitted December 21, 6:12 PM CST; merged December 25, 12:49 PM CST.

## December 22: single-field spectral-band H2 (private PR 77)

- December 22, 12:14 PM CST (2026-12-22 18:14:07 UTC): original run 51131781523, job 157904112472; commit `f27bb3c980a9e7f1b1eba582f62888ebbdb9449d`, proof blob `e8298596b1931928f950d426c2d790ce0d2a6486`.
- December 25 post-merge replay: 1:03 PM CST, original run 51832672168, job 160244888535.
- [Public exact H2 Lean proof](https://github.com/ilakkmanoharan/ilak-conjectures/blob/1e000b2475a2f6ca4b88a53d4664d48a29abc5fb/research/yang-mills-wilson-2026-12-24/h2-certificates/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H1.R1.H2.lean)
- [Public original verification evidence](https://github.com/ilakkmanoharan/ilak-conjectures/blob/2bcb14250944900533c4bb26a743dc2b83a15ca3/research/yang-mills-wilson-2026-12-24/h2-certificates/README.md#single-field-spectral-band-exclusion)
- [Related official H2 PR #368505](https://github.com/lefttosolve2/open-math-agents/pull/368505).

## December 22: Fourier reduction and exact orthogonal-sector H2 (private PR 78)

- [Official reduction PR #336178](https://github.com/lefttosolve2/open-math-agents/pull/336178): submitted December 22, 12:20 PM CST, merged December 25, 2:20 PM CST.
- December 22, 12:22 PM CST (2026-12-22 18:22:30 UTC): Fourier output, original run 51133765468, job 157911075395; commit `f06e7a47988fa0dece164bc006670e90d0593da2`, reduction blob `5639d3bd8da7831e5ddb1cfca385f4a8435a1298`, Fourier blob `d9cf6518332c26c5694e1d5bd63bdf561c490756`.
- [Public Fourier Lean source](https://github.com/ilakkmanoharan/ilak-conjectures/blob/c97a3bd81c97ebaca377ff3ac60998e0fc3a7b34/research/yang-mills-wilson-2026-12-24/early-certified-lemmas/FourierAveraging.lean)
- December 22, 12:30 PM CST (2026-12-22 18:30:35 UTC): exact original H2 check, run 51134931612, job 157917237729; commit `25d52f558f0e5702d3371a1990bcaa21437c3fc1`, proof blob `4d34bc2664c9a14c23d6dfcddce34d35dbacf2ec`.
- December 25 post-merge replay: 2:41 PM CST, run 51844434783, job 160282467089.
- [Public exact H2 Lean proof](https://github.com/ilakkmanoharan/ilak-conjectures/blob/df58689f98836cb0b11cd66a744a868f5f9ff923/research/yang-mills-wilson-2026-12-24/h2-certificates/wpc-yang-mills-existence-and-mass-gap.R1.H2.R1.H2.R1.H2.R1.H2.lean)
- [Public original verification evidence](https://github.com/ilakkmanoharan/ilak-conjectures/blob/2bcb14250944900533c4bb26a743dc2b83a15ca3/research/yang-mills-wilson-2026-12-24/h2-certificates/README.md#orthogonal-sector-fourier-escape)
- [Related official H2 PR #369410](https://github.com/lefttosolve2/open-math-agents/pull/369410).

Both exact H2 checks reported only `propext`, `Classical.choice`, and `Quot.sound`. These are archived verification records, not evidence that the private PRs were submitted to the official checker. The two exact H2s were not separately filed upstream before the competing official submissions.

## December 28: later official contributions

- [PR #399266 — Alex-Bouchet](https://github.com/lefttosolve2/open-math-agents/pull/399266): submitted 5:41 PM CST, merged 9:00 PM CST.
- [PR #400903 — Xavier Butler](https://github.com/lefttosolve2/open-math-agents/pull/400903): submitted 9:12 PM CST; official Lean checker accepted at 9:16 PM CST.

The earlier private verification records support earlier independent work on the identified reductions and H2 statements. They do not by themselves establish that every argument in the later December 28 submissions is identical, or that later contributors had access to the private work. The reductions and formal conditional lemmas do not establish an unconditional Yang–Mills mass gap.

## Public papers and additional repositories

- [Zenodo paper](https://doi.org/10.5281/zenodo.25641912)
- [Zenodo updated version](https://doi.org/10.5281/zenodo.25646017)
- [SciLayer article](https://sci-layer.vercel.app/articles/yang-mills-conditional-spectral-reductions)
- [Public LemmaLib PR #23](https://github.com/ilakkmanoharan/lemmalib/pull/23)
- [Public Ilak Conjectures PR #6](https://github.com/ilakkmanoharan/ilak-conjectures/pull/6)
- [Public YangMillsResearch PR #44](https://github.com/ilakkmanoharan/YangMillsResearch/pull/44)
- [Public YangMillsMassGapLab PR #43](https://github.com/ilakkmanoharan/YangMillsMassGapLab/pull/43)
- [Public LemmaLib H2 certificate archive](https://github.com/ilakkmanoharan/lemmalib/blob/e686e632271dc9ad95df06f0f767bc84105892f8/research/yang-mills-wilson-2026-12-24/h2-certificates/README.md)
- [Public historical priority audit and inventory](https://github.com/ilakkmanoharan/ilak-conjectures/blob/6afb1e03238fafb4345d684fee674ad37f37dced/research/ym-priority-audit-2026-12-28/README.md)

The publication date of this index is not the original verification date. Historical run IDs, original commit and blob SHAs, selected archived verdicts, source snapshots, and official PR timestamps should be evaluated together in any attribution review.
