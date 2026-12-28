# Sixteen scoped theorems

## CSBAD-01
R01.1: If two states x,y have equal observations but different viability labels, no function classify:O→Bool agrees with live at all states. Proof: equality of observations implies equality of classifier outputs by congruence; exact classification then gives equal labels, contradiction. R01.2: If a decoder recovers each state from its observation, define classify(o)=live(decode(o)); the left-inverse identity proves correctness.

## CSBAD-02
R02.1: If x~y and y~z, then x~z, by transitivity of equality of labels. R02.2: In S=Nat×Bool choose x=(1,false) and y=(1,true). Their first projections agree while their second projections differ. Thus equality of inventory projection alone does not entail equality of a separate organization projection.

## CSBAD-03
R03.1: If a(n)>0 at every n, then C_a(n+1)>C_a(n), by addition of a positive natural. R03.2: If a(n)≤b(n) for all n, then C_a(n)≤C_b(n) for all n. Induct on n: zero is equal; use the induction hypothesis and the pointwise inequality with monotonicity of addition.

## CSBAD-04
R04.1: Every path starting inside terminates inside. Proof by path induction: the empty path has the same endpoint; for an appended edge, apply the closure premise to the induction hypothesis. R04.2: If x is inside and y outside, a path from x to y contradicts R04.1. Hence no path exists.

## CSBAD-05
R05.1: Exact recovery entails injectivity of encode. If encode(x)=encode(y), apply decode to both sides and use the two left-inverse identities to get x=y. R05.2: For distinct x,y with equal encodings the existence of any exact universal decoder contradicts R05.1.

## CSBAD-06
R06.1: For b≥1, b^n≤b^(n+1), using b^(n+1)=b^n*b and multiplication monotonicity. R06.2: For d>0 and b≥2, d<d*b because d*b≥2d>d. The reciprocal proxy therefore cannot increase and strictly decreases for b≥2 (the checked Lean claims are the denominator inequalities only).

## CSBAD-07
R07.1: (a-f)+(b+f)=a+b by cancellation. R07.2: (a-f)+(b+f-g)+(c+g)=a+b+c by cancellation of both internal edge transfers. Lean checks exact integer identities, not curvature, stress-energy conservation in a manifold, or a gravitational force.

## CSBAD-08
R08.1: For any x,y, output(false,x)=output(false,y)=none, by definition. R08.2: If output(true,x)=output(true,y), then some(x)=some(y); constructor injectivity gives x=y.
