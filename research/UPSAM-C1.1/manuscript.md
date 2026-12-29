# Compatible local records do not guarantee a global record

UPSAM-C1.1 | Parent paper | v0.1 | 2026-12-29

Ilakkuvaselvi Manoharan (research program); ChatGPT-assisted mathematical derivation, implementation and manuscript preparation. CC BY 4.0 for text. Review draft, not peer reviewed.

## Abstract

For three simultaneously modelled binary record variables A, B, C, a family of overlapping pair distributions may agree on all one-variable marginals yet admit no nonnegative joint distribution. We give an explicit necessary and sufficient interval for the triple intersection, construct a compatible joint whenever the interval is nonempty, and derive a sharp obstruction for symmetric pair disagreements. These are finite classical probability consistency results, not evidence of a physical mechanism or a novel theorem of quantum theory. Exact integer enumeration independently tests the algebra on a finite grid.

## Setup and reduction C1.1-R1

Represent records by events A, B and C in a probability space. Specify the six moments a=P(A), b=P(B), c=P(C), d=P(A∩B), e=P(A∩C), f=P(B∩C). Each observed pair table is determined by its three moments (for AB: d, a-d, b-d, 1-a-b+d). Shared singleton probabilities must agree across contexts. No independence is assumed. A global record is a probability table on the eight bit triples whose pair marginals are the supplied tables.

Let t=P(A∩B∩C). The only possible atom weights, in bit order 111,110,101,011,100,010,001,000, are:
t; d-t; e-t; f-t; a-d-e+t; b-d-f+t; c-e-f+t; 1-a-b-c+d+e+f-t.

They sum to 1 by cancellation. Summing the atoms with the relevant bit or pair of bits equal to one recovers exactly the six moments, and hence each entire pair table. Consequently the set of compatible global records is exactly the interval
L = max(0,d+e-a,d+f-b,e+f-c)
U = min(d,e,f,1-a-b-c+d+e+f).
Existence is equivalent to L ≤ U. Necessity follows from nonnegative atoms. Sufficiency is constructive: choose t=L and take the eight weights. The inverse reconstruction follows by subtracting the triple from pair and singleton totals; no positivity approximation is used. The remaining freedom is the interval [L,U], so the triple moment is not identifiable unless L=U.

## Reduction C1.1-R2: tight uniform disagreement

For unbiased bits whose three pair disagreement probabilities all equal q, each pair table is valid for 0 ≤ q ≤ 1, with pair intersection (1-q)/2. Any deterministic triple has either 0 or 2 disagreeing pairs. Taking expectation gives 3q ≤ 2. This is sharp: with weight 1-3q/2 choose 000 or 111 uniformly, and with weight 3q/2 choose uniformly among the six nonconstant triples. The resulting bits are unbiased, each pair disagrees with probability q, and all weights are nonnegative for q ≤ 2/3. Thus pairwise anticorrelation beyond 2/3 excludes a joint distribution despite agreement of all singleton marginals. q=1 is the simplest obstruction.

## Evidence and limits

The accompanying Lean candidate encodes the interval as eight inequalities, algebraic normalization and moment reproduction, and the parity disagreement bound for nonnegative atom weights. Its exact status is recorded in evidence/STATUS.json; no kernel verification is inferred from an unchecked source. The executable test enumerates integer-valued moment data at total mass N=1 through 6, independently enumerates the possible eight-atom histograms, and compares existence with the interval criterion. These checks are finite synthetic arithmetic, not measurements or a substitute for universal proof. See companion papers C1.1-R1-H1 and C1.1-R2-H1 for independently reviewable derivations.

## Relation to prior work

Abramsky and Brandenburger, “The sheaf-theoretic structure of non-locality and contextuality,” New Journal of Physics 13 (2011), 113036, DOI 10.1088/1367-2630/13/11/113036, https://arxiv.org/abs/1102.0264, formulate contextuality using extension obstructions for compatible local distributions. Their abstract and publisher page were checked on 2026-12-29. This three-bit calculation is a small explicit illustration within that established framework. No originality priority for the elementary marginal-polytope criterion is claimed.

## Next objective

Generalize the constructive test to a finite context hypergraph; separate the acyclic gluing case from cyclic consistency obstructions. To interpret physical records, specify jointly measurable contexts and an operational empirical protocol. No new experimental records or validated physics are claimed.
