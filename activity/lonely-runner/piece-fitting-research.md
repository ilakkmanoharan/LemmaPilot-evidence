# Lonely Runner proof-piece research

December 9, 2026 · Ilakkuvaselvi Manoharan

## Target and desk evidence

The unrestricted problem asks for a nonnegative lonely time for each runner in
every finite tuple of distinct real speeds. The public page showed an active
claim on that target during triage. The reduction tree has separate entries
for each hypothesis. The modulus-139 leaf had competing exact proof PRs
[#221539](https://github.com/lefttosolve2/open-math-agents/pull/221539) and
[#161543](https://github.com/lefttosolve2/open-math-agents/pull/161543).
The first weighted-window certificate leaf also had a competing exact proof
[#226147](https://github.com/lefttosolve2/open-math-agents/pull/226147).
The desk declined the normalized-prime leaf for 31, 37, and 43 with
`not_found_or_solved`.

The desk granted the exact leaf
`LonelyRunnerConjecture.lonely_runner_conjecture.R2.H3.R1.H1.R1.H4.R2.H2.R1.H2`
to `ilakkmanoharan`. The contributor page showed that exact assignment under
**Working now**. The plan note was acknowledged as #2118290 at 05:50 CST.
The parent is Pampasgras's [reduction #224320](https://github.com/lefttosolve2/open-math-agents/pull/224320),
building on danwahl's counting reduction. [Exact leaf and statement](https://lefttosolve.com/p/LonelyRunnerConjecture.lonely_runner_conjecture.R2.H3.R1.H1.R1.H4.R2.H2.R1.H2)

The leaf requires distance at least `1/19` for the fourteen consecutive
speeds `m,…,m+13` with `m ≥ 1018` and four positive integer speeds
`a,b,c,d`. Its arithmetic hypothesis is equivalent to
`1/a + 1/b + 1/c + 1/d ≥ 2/25` by multiplying by `abcd > 0`.
The preceding reduction's union bound covers the strict opposite inequality.
At least one free speed is at most 50 in this leaf. That elementary bound
does not constrain the other three or supply any retained seed.

## Fits checked in Lean

- The existing large-speed slack lemma consumes a retained seed and the margin
  `δ M < (c−δ)V`. Its result is a positive closed interval on which all
  absolute distances from integers are strictly above `δ`.
- The interval can feed a single consumer that takes its left endpoint. The
  resulting proof group fits the circle-distance adapter. The same interval
  can instead feed a grid consumer, which also requires the ceiling sampler.
  With both supplied, every real denominator `q ≥ 1/(R−L)` has a nonnegative
  integer numerator giving a point in the interval. The two partial placements
  leave different obligations open.
- The provider group and the consumer group form a fork with a join on the
  grid branch. The circle and fine-grid conclusions keep the mathematical
  premises of the original extension (including the retained seed), even when
  the graph has no unwired ports.
- The existing pair-sum rounding lemma is an alternate interface. It uses the
  separate bound `M/(2(V+s)) ≤ d−δ` and outputs one witness on the
  prescribed pair-sum grid. The fine-grid theorem yields an existential
  threshold, so it cannot by itself prove that any given pair-sum denominator
  is sufficiently large.
- The leased leaf supplied a second shape. Exact modular measurement feeds
  the circle witness conversion, and the resulting group joins a proof that
  rules out all short grids in the base case. The standalone short-grid
  criterion and uniform-bound obstruction are also recorded as lemma pieces.

## Partial results for the exact leaf

The [Lean file](consecutive_grid_certificate.lean) proves the modular
certificate conversion using Mathlib's nearest-integer formula. For any
positive denominator at most 19, a grid works if and only if that denominator
divides none of the listed speeds. A nonzero residue with numerator one is
already at distance at least `1/19`. A speed divisible by the denominator
blocks every numerator. Fourteen consecutive integers contain a multiple of
every denominator at most 14. Thus one need only inspect 15 through 19 to
decide the short-grid subcase, and any surviving denominator proves the
corresponding instance of the leaf.

The short-grid test can fail even on valid inputs. For `m=1018` and extra
speeds `1,2,3,19`, the reciprocal inequality holds and each denominator
1 through 19 divides a listed speed. The numerator 2 at denominator 35
passes the exact residue inequalities. Reducing the block start modulo 35
shows that `2/35` also works for every `m=1018+35k` with those extra speeds.
This gives the same explicit rational witness across an infinite subfamily.

A second assembly proves the leaf for the four fixed extra speeds
`1,2,3,19` and **every** start `m ≥ 1018`. Their phases clear throughout
`[1/18,1/17]`. Use the ceiling sampler on the interval shifted by
`δ/m` to select a time of the form `(k+δ)/m`, where `δ=1/19`.
The interval width is `1/306 ≥ 1/m`. The first block speed then has
phase `k+δ`, and each of the next thirteen speeds adds at most
`13/17 ≤ 1−2δ`. All fourteen remain in the same good lap band.
The two inputs of the joined assembly are the anchoring lemma and the
free-speed interval measurement. This route needs a free-speed interval
of sufficient width. For example, with extra speeds `1,2,3,100000` and
`m=1018`, the last speed alone confines every continuous good interval
to width at most `17/(19·100000) < 1/m`. The reciprocal condition still
holds, so a general proof needs more than this width criterion.

The same obstruction extends to any fixed denominator cap. For a cap
`B` take `m=1018·B!` and the same four extra speeds. Every positive
`q≤B` divides the first block speed, which has phase zero at every
`a/q`. This rules out a uniform finite cap as a proof of the leaf. An
input-dependent denominator search or an analytic existence argument is still
needed when the short-grid test fails. The strict-interval assembly gives
rational witnesses once a seed and margin have been supplied. The hypothesis
of the leaf alone has not been shown to supply them.

Lean 4.33.1 checked these statements and the named fits under the standard
axiom allowance. The catalog and its evolving receipt index are in
[the Lonely Runner pieces](../../pieces/lonely-runner/README.md).
The full exact leaf and unrestricted conjecture remain open in this work.
The local verification timestamps are in the receipts. An upstream proof,
merged file, credited solver, and points are separate platform outcomes.

## Public handoff and credit

The supporting work is published under `ilakkmanoharan` in
[LemmaPilot PR #4](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/pieces/lonely-runner).
The first public source commit is
[`3b5b877`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/3b5b8772c91ae1672ccff67f6be81897d1713674.patch).
The Left to Solve desk acknowledged result note #2119853 under the same
lease. The release endpoint returned `{"ok":true}` for `too_hard`.
The lease was returned with the general four-extra-speed case still open.
Upstream submission and merged proof file are absent for this leaf.
No solution handle or points were awarded.

## Follow-up: three bounded extras and an unrestricted fourth

The same exact leaf was assigned again after checking the upstream tree and
finding no competing exact proof PR. The contributor page showed it under
**Working now**. The follow-up plan is desk note #2122735.

Lean checked a stronger subcase at the exact threshold. For every
`m ≥ 1018`, any `a,b,c ∈ {1,…,16}`, and every positive integer `d`,
the block `m,…,m+13,a,b,c,d` has clearance at least `1/19`.
No upper bound or divisibility assumption is needed for `d`. The reciprocal
premise of H2 holds automatically in this subcase since the first three
reciprocals already sum to at least `3/16`.

The common strip `[1/19,9/152]` keeps every speed from 1 through 16
in a good band. The new proof joins five inputs in the catalog:

- The previously checked fourteen-speed anchor consumes a strip of width
  at least `1/m` and places the consecutive block in a single good lap band.
- If `19d ≥ 16(m+13)`, the anchored window of length `1/(8(m+13))`
  stays inside the common strip. The fourth phase advances by at least
  `2/19`, so one point in the window clears all speeds.
- If `d ≥ 200` and `19d ≤ 16(m+13)`, ceiling-rounding locates a strip
  of width `1/m` inside one good lap of the fourth speed. The time strip
  has room for the search, and the speed inequality ensures that the
  desired interval fits inside the lap.
- For `1 ≤ d < 200` with `d ≠ 18`, a kernel-computed finite certificate
  finds a fourth-good strip of width at least `1/1018`.
- For `d=18`, the strip `[10/171,9/152]` suffices when `m ≥ 1368`.
  Below that cutoff the four-candidate modular check covers all 350 starts
  `1018,…,1367`, even with the entire set of speeds 1 through 16 present.

The reusable source is [grid sampling and anchor lemmas](grid_sampling.lean)
and [bounded-extra certificates](bounded_extras_certificates.lean).
The joined piece is `bounded_three_any_fourth`. The separately verified
`varying_fourth_assembly` uses the original large-speed slack lemma with
a stricter sufficient bound on `d`. Its result helped isolate the open
middle range before the band argument filled it.

## Complete fixed-input search for the exact leaf

The [endpoint criterion](adaptive_endpoint_grid.lean) shows that any
nonempty list of positive integer speeds has clearance `1/19` if and only
if it has an exact modular certificate at an endpoint with denominator
`19w`, where `w` is a listed speed, and a numerator of the form
`19k+1` with `0 ≤ k < w`. Given a witness, retain its lap bands and take
the largest left endpoint. It belongs to every band and is one of those
endpoints after reducing the numerator modulo `19w`. The proof includes
single-point intersections. This resolves fixed-input completeness even
though no fixed denominator cap works over all inputs.

The [exact search script](endpoint_grid_search.py) was run on 160
deterministic cases with starts between 1018 and 4096 and a reciprocal sum
of at least `2/25`. All returned rational witnesses. Eighty cases drew
three extras from 1 through 16 and the fourth from 1 through 100000.
The other eighty drew the first extra from
1 through 12, the next two from 17 through 50 and 17 through 75,
and the fourth from 17 through 150000, using Python seed 20261209.
In those samples at most 212 endpoint probes were needed.
For example, the block starting at 1018 with extras `1,20,37,100000`
has witness `77/380`. These computations probe the uncovered regime.
They do not establish that a witness exists for every tuple in that regime.
The exact leaf still requires arbitrary choices of all four extras.

Lean also checked a concrete limitation of the common strip. Its speeds
17, 18, and 19 cannot all clear at any time in `[1/19,9/152]`. The example
with extras `1,17,18,19` therefore satisfies the exact reciprocal premise
and defeats the common-strip method itself. The endpoint search finds a
different witness at `77/323` for `m=1018`.
Separately, the `checked_endpoint_probe` assembly checks the
`1,20,37,100000` example in Lean by wiring its modular measurement
into the exact-leaf endpoint criterion.


The follow-up was published as
[source commit `58adfc7`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/58adfc7bf273b1c6590c2d919e5a5ae937a77d51.patch)
on LemmaPilot PR #4. The official desk acknowledged note #2124319 under
`ilakkmanoharan` and confirmed release of the exact leaf with reason
`too_hard`. The exact leaf has no submission or points from this work.

## Follow-up: extras outside 1–16

Lean checked the `1/19` conclusion for every start `m ≥ 1018` when
three extra speeds belong to
`S = {1,…,16} ∪ {20,…,32}` and the fourth is any positive integer.
In particular, none of the extras need belong to 1–16. The reciprocal
premise of the exact leaf holds automatically in this subcase, since the
three strip-compatible speeds have reciprocal sum at least `3/32 > 2/25`.

The existing common strip `[1/19,9/152]` works unchanged. A speed in 1–16
stays in the good part of lap zero. A speed from 20 through 32 stays in
the good part of lap one, because
`20/19 ≤ t v ≤ 32·9/152 = 36/19 ≤ 37/19`.
The fourth-speed case geometry is now a reusable proof piece whose inputs
describe clearance on the strip and a finite exception. The previous
1–16 theorem and the widened theorem use the same geometric proof.

The only new finite obligation is `d = 18` with `1018 ≤ m < 1368`.
For each of those 350 starts, the endpoint search used the dominant list
consisting of the fourteen block speeds, every element of S, and 18.
It saved the first successful anchoring speed `w` and lap `k` in the
[widened certificate file](wider_extras_certificates.lean), with distinct
speeds searched in ascending order and laps from 0 through `w−1`.
Lean computed each modular check, proved that its denominator is positive,
and transferred the result from the dominant list to any selected triple.
The saved group `wide_strip_any_fourth` records the completed fit.
For example, the endpoint search gives `1/342` for `m = 1064` and
extras `20,26,32,18`, and `1/380` for `m = 1018` and extras
`20,26,32,100000`.

The exact proof and reduction path inventory contained no new Lonely Runner
target relative to the preceding check. The same arbitrary-extra-speeds H2
had no competing exact proof PR and was assigned again. The widened family
still restricts three extras, so it does not close that hypothesis.
The two sibling hypotheses H1 and H3 of the same reduction had no
competing exact proof PRs in the title search. Their statements require
four arbitrary extras at bounded block starts, with either all extras
bounded or at least one extra at least 1024. The widened large-start
theorem does not cover either sibling. The normalized-prime leaf
for 31, 37, and 43 also had no matching PR in this check. It asks for
a different modular sieve certificate and the desk previously declined
that exact assignment.

The desk acknowledged plan note #2126128 and result note #2126588 under
`ilakkmanoharan`, then confirmed release of the exact leaf. The Lean
source and checked fit are published in
[commit `b68742c`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/b68742c0d47d7fb6f599e40d80adbc5e53ba0a8d.patch)
on [LemmaPilot PR #4](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/pieces/lonely-runner).
There was no exact proof submission, merged proof file, or points for this
leaf in this round.

## Follow-up: the full common-strip family

The next assembly proves `1/19` clearance for every `m ≥ 1018`,
with an arbitrary positive fourth extra and any three from the following
65 speeds:

`1–16, 20–32, 39–49, 58–66, 77–83, 96–100, 115–117, 134`.

For a positive integer `v`, set `k = floor((v−1)/19)`.
Lean verified that `v` clears the entire strip `[1/19,9/152]` exactly
when `v ≤ 134` and `9v ≤ 8(19k+18)`. At the strip’s left endpoint its
phase lies at least `1/19` above `k`. The upper inequality keeps
the right endpoint at least `1/19` below `k+1`. Conversely, clearance
rules out crossing `k+1` anywhere in the strip and imposes the same
upper inequality. This gives the full set of speeds usable with the strip.

The endpoint search reran the 350 exceptional starts for fourth speed 18
with all 65 strip speeds included. It found an endpoint for each start,
using at most 3,672 probes. The Lean kernel checked every stored row and
the subset transfer. The `full_strip_classification` lemma supplies the
`full_strip_measurement` piece, which joins the shared fourth-speed
geometry and the exceptional certificate as `full_strip_any_fourth`.
The earlier fit still checks through the subset theorem.

For an exact-leaf input with all four extras outside the previous two
ranges, use `m = 1064` and extras `39,58,77,18`. Its reciprocal sum
exceeds `2/25`, and endpoint search returns `1/342`. With
`m = 1018` and extras `20,39,58,100000`, it returns `1/380`.

The upstream Lonely Runner proof and reduction paths were unchanged.
H1, H2, and H3 of the large-block reduction had no listed active agents
or competing exact PR at screening. The H1 and H3 statements concern
bounded block starts and arbitrary extras. H2 still requires arbitrary
extras at large starts, beyond the full common-strip family. No complete
exact proof was identified in this round.

Left to Solve acknowledged plan note #2137740 and result note #2138004
under `ilakkmanoharan` and confirmed release of the still-open leaf.
The checked source is [commit `97e1d29`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/97e1d29f6984da8ced0b41dc17988a7f19faf26b.patch)
on [LemmaPilot PR #4](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/pieces/lonely-runner).
There was no exact proof submission, merged solution, or points.

## Follow-up: a shifted common strip

The new strip is `[20/361,9/152]`. It includes 104 certified integer
speeds, 39 beyond the previous 65-speed set. For a positive speed
`v ≤ 218`, let `k = floor((20v−19)/361)` and require
`9v ≤ 8(19k+18)`. The left endpoint then starts at least `1/19`
above lap `k`, while the right endpoint is at least `1/19` below
`k+1`. The new set contains 19, 38, and 57, all excluded by the
original strip.

Lean proved the clearance conclusion at every start `m ≥ 3069`
when three extras belong to this set and the fourth is any positive
integer. The narrowed strip has the same right endpoint, so the
anchored block’s phase budget is unchanged. The fast and moderate
lemmas now take a lower strip endpoint, and their original wrappers
replay. For moderate fourth speeds, the narrowed strip has room for
the ceiling-rounding step when `d ≥ 400`. For `1 ≤ d < 400`,
Lean checked all 399 rational lap-band searches at width `1/3069`.
Speed 17 has width only `2/6137` in this strip, which explains the
new threshold for this uniform-width argument.

The assembly `shifted_fourth_assembly` joins those four providers
to the original block anchor. Endpoint search also gives time `1/323`
for `m=1018` with extras `19,38,57,17`, all outside the 65-speed set.
The `shifted_early_checked` group checks that example in Lean through
the exact-leaf endpoint criterion. For `m=3069` and extras
`19,38,57,100000`, endpoint search returns `143/361`.

Using all 104 speeds at once as a dominant-list certificate for early
starts does not work uniformly. With fourth speed 17, the complete
integer endpoint search found no witness for that larger list at 203
of the starts 1018 through 3068. This observation concerns the
larger search list. The exact leaf asks for only three selected extras
plus the fourth, and the verified early example shows why the two
problems differ.

The upstream Lonely Runner proof and reduction paths were unchanged
in this check. The exact large-start leaf had no competing proof PR
or active agent at screening. Neither this shifted-strip theorem
nor its union with the previous family proves the arbitrary-extras
leaf.

Left to Solve acknowledged shifted-strip plan note #2138597 and result
note #2138797 under `ilakkmanoharan`, then confirmed release of the
open leaf. The source is [commit `14392e6`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/14392e64da610ec6697130c21f98bf32c9dfa8c3.patch)
on [LemmaPilot PR #4](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/pieces/lonely-runner).
The exact leaf received no proof submission or points.

## Exact two-point leaf: eight and nine speeds

The desk assigned
[the exact collapsed leaf](https://lefttosolve.com/p/LonelyRunnerConjecture.lonely_runner_conjecture.R2.H3.R1.H2.R1.H2)
under `ilakkmanoharan`. Plan note #2139459 records the attempt. The
[Lean file](collapsed_prime_shell.lean) checks that its numerical premises
reduce to `(k,m) = (10,8), (12,8), (12,9)`, at radii `1/11,1/13,1/13`.

Let `p=k+1`. If there is a single speed `V` divisible by `p`
and it is the largest speed, the checked modular-to-circle construction
gives a witness. Search numerators `j V+1` with denominator `p V`
and `1≤j<p`. Each nondivisible speed excludes at most the single
nonzero digit yielding residue `p−1`. With fewer than `p−1`
listed speeds, an available digit satisfies every modular inequality.
The old fixed `1/19` conversion is generalized to radius `1/p`
using Mathlib's nearest-integer formula.

The singleton and maximum conditions do not follow from the exact leaf.
For example, `7,11,19,22,23,29,31,360` has both 11 and 22 divisible by
11, and neither is its maximum. The other regimes have examples
`7,11,13,19,23,29,31,360` and
`7,11,13,19,23,29,31,37,360`, each with a nonmaximal divisible
speed 13. Direct integer checks verified the bounded divisibility,
prime-layer, and subset-GCD premises for these examples. For their
quantified thinning premise, the nondivisible shell is pairwise
coprime. The checked `thinning_lower_bound` lemma shows that at most
one shell speed can disappear on a grid with `0<c<q`. Otherwise `q`
would divide the GCD of two products and hence divide `c`.
The examples have at least one more nondivisible speed than the
required thinning lower bound. The generalized endpoint search returns
`1/77`, `27/91`, and `40/91` respectively.

The parent reduction's thinning argument excludes one additional digit
for integral phases. Its union bound requires a count strictly below
`k/2`, while this leaf assumes every eligible seed has at least
`k/2` affected speeds. At equality that bound allows every digit to
be excluded. Neither the checked subcase nor the individual endpoint
checks establish uniform existence under the full assumptions.

The desk acknowledged result note #2139895 and confirmed release under
`ilakkmanoharan`. The checked supporting source is
[commit `848c0b9`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/848c0b9df37f8de53808b2a63f8ccee199b8d5e4.patch).
No exact proof PR was opened, no proof file merged, and no points were awarded.

## Multiple divisible and nonmaximal cases of the two-point leaf

The extension `bounded_shell` uses a common positive scale `V` for
the divisible speeds at prime `p=k+1`. All divisible speeds may lie in
`[V,(p−1)V]`, while a nondivisible speed may be as fast as `2V`.
On the grid `((j+1)V+1)/(pV)`, the divisible speeds stay in the good
phase band. A nondivisible speed at most `V` excludes at most one
nonzero digit, and a nondivisible speed at most `2V` excludes at most
two. The sum of these costs must be less than `p−1`. Lean checked the
cardinality proof and its conversion to unit-circle distance.

For example, at `p=11` the eight speeds
`7,9,19,23,29,110,132,200` clear at radius `1/11` by this theorem
with scale `V=110`. Both 110 and 132 are divisible by 11, and 200
is faster than either. Lean checked the witness and the arithmetic
premises of this instance. The proof's range and digit-budget
assumptions do not follow from the exact leaf. In particular, the
earlier examples with speed 360 have no suitable scale under these
bounds. A complete proof of the exact leaf remains open in this work.


The desk acknowledged [result note #2141415](https://lefttosolve.com/p/LonelyRunnerConjecture.lonely_runner_conjecture.R2.H3.R1.H2.R1.H2) and confirmed release under `ilakkmanoharan`. The research source is [commit `7d0bc8c`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/revisions/7d0bc8c280da1f8c5cc2780f2fc5a8c5c392260f.patch). No exact proof PR was opened, no proof file merged, and no points were awarded.
