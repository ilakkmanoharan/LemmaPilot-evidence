# Reductions CSAD-14

 Research questions

**Q14.1.** Can an arithmetic correction to the random-parity heuristic be bounded without independence assumptions? **Q14.2.** Can the admissible parity class count be bounded by an exact rational constant?

**Theorem 14.1 (multiplicative drift).** Suppose $n\ge4$ and $T^j(n)\ge n$ for $0\le j\le k$. Let $o$ be the number of odd inputs among the first $k$ steps. For every even input $x$, $8T(x)=4x$; for every odd $x\ge n\ge4$, $8T(x)=12x+4\le13x$. Multiplying the successive inequalities yields
$$8^k T^k(n)\le4^{k-o}13^o n.$$
Since $T^k(n)\ge n>0$, cancellation gives $2^k4^o\le13^o$. The proof is integer arithmetic and is checked in Lean through the scaled odd requirement (the product form is represented recursively).

**Theorem 14.2 (seven-step block threshold).** For $m\ge1$, survival through $k=7m$ implies $o>4m$. Otherwise $o\le4m$, so by multiplying the scaled inequality by $4^{4m-o}$ and using $4^{4m-o}\le13^{4m-o}$, one obtains $2^{7m}4^{4m}\le13^{4m}$. But $13^4=28561<32768=2^74^4$; raising to the positive power $m$ contradicts this. The entire threshold argument is Lean checked. No assumption about a typical parity word appears.

**Theorem 14.3 (tilted word count).** Let $C_m$ be the number of binary words of length $7m$ with $o>4m$ ones. Assign each word the positive weight $3^{7m-o}4^o$. Their total weight is $7^{7m}$ by multiplication of $(3+4)$ at every position (also checked in Lean by recursion). Each admitted word weighs at least $3^{3m}4^{4m}$ because the weight increases with odd count. Hence
$$C_m\le\frac{7^{7m}}{3^{3m}4^{4m}},\qquad
\frac{C_m}{2^{7m}}\le\rho^m,\quad
\rho=\frac{823543}{884736}<1.$$
The threshold count inequality on lists of integer weights and the strict constant are Lean checked; identification of list weights with odd counts and parity residues is proved in the manuscript.

**Lemma 14.4 (complete residue blocks).** Each length-$k$ parity word corresponds to one residue modulo $2^k$. Proof by induction: within a class at depth $j$, the two lifts separated by $2^j$ have iterates differing by the odd multiplier $3^{o_j}$, hence opposite next parities. The correspondence is bijective. For a complete block of $2^{7m}$ consecutive seeds all at least 4, at most $C_m$ can survive $7m$. For a block of length a multiple of $2^{7m}$, the same proportion bound follows by partition.

## 3. Counterexample to an overinterpretation

A class of vanishing fraction can still contain a fixed integer: for example $\{n:n\equiv27\pmod {2^k}\}$ has vanishing fraction while containing 27 at all depths. These are abstract residue sets, not actual claims about 27, which descends. A small admissible count is not a proof against pointwise persistence. The threshold is deliberately conservative; stronger classical stopping-time density estimates exist. No new best-known rate is claimed.

