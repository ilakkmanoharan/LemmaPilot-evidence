# Reductions CSAD-15

 Research questions and reductions

**Q15.1.** Can a bounded prefix excursion be discharged by a contracting suffix without tracking every intermediate integer? **Q15.2.** Can the certificate exclude all lifts of a residue simultaneously?

Let a branch-specific prefix send $n$ to $x$, and a suffix send $x$ to $y$. Assume the exact scaled affine relations
$$d x=a n+b,\qquad e y=c x+f,$$
where all constants are nonnegative integers and $d,e>0$. For Collatz, $d,e$ are powers of 2, while $a,c$ are powers of 3. These relations hold only for seeds realizing the specified parity words. Concatenation gives $de y=ca n+cb+df$ by substitution; the Lean theorem `compose_affine` checks this algebra.

**Theorem 15.1 (suffix excursion reset).** Suppose $x\le H n$ for a nonnegative integer $H$. If $y\ge n$, then
$$(e-cH)n\le f$$
with the difference interpreted as truncated subtraction on naturals. Indeed $en\le ey=cx+f\le cHn+f$. Thus $f<(e-cH)n$ forces $y<n$; no positivity of the truncated difference is assumed separately, since the strict inequality implies it.

**Theorem 15.2 (uniform prefix bound).** Fix a lower representative $r>0$. If $n\ge r$, $a\le dH$ and $b\le(dH-a)r$, then $x\le Hn$. Proof: $b\le(dH-a)n$, so $dx=an+b\le dHn$. Cancel $d>0$.

**Theorem 15.3 (two-stage lift exclusion).** Under Theorem 15.2's assumptions, if also $f<(e-cH)r$, then $y<n$ for every $n\ge r$ realizing both affine relations. In particular every compatible lift $r+mq$ for $q\ge0$, modulus $m>0$, descends by the end of the concatenated block. The proof combines the two previous inequalities; the full certificate is checked by `composed_lift_certificate`. It permits proof-carrying block composition with exact nonnegative integer arithmetic. The least representative need not be an actual compatible lift for the bound to be sound, but using a smaller $r$ is weaker.

## 3. Limitations and counterexample

The certificate does not manufacture a compatible suffix or a contracting factor. For $n=3$, the first two shortcut steps are $3\mapsto5\mapsto8$; $H=2$ bounds the first excursion but the suffix is expanding, so $e-cH=0$. The strict test is not satisfied; invalidating a certificate is not evidence of persistence. Even when the composed affine map descends, rounding the excursion multiplier to an integer can lose precision. Future work should use a rational envelope with a positive common denominator. For a finite collection of branches, independently check compatible residues and all identities before certifying a cover; a mere partition into parity words does not prove descent.

