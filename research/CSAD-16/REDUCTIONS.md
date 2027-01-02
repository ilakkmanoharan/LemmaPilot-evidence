# Reductions CSAD-16

 Research questions

**Q16.1.** How much does the arithmetic parity count improve the infinite mass estimate beyond a bare integral tail? **Q16.2.** Precisely what time-uniform small-seed condition would make this quantitative?

For integers $j\ge2$, define the dyadic shell $I_j=[2^j,2^{j+1})\cap\mathbb{N}$. Put $m_j=\lfloor\min(j,k)/7\rfloor$, $\rho=823543/884736$. If $m_j=0$, use the trivial all-seed bound.

**Theorem 16.1 (deterministic shell count).** Every survivor at time $k$ in $I_j$ survives its first $7m_j$ steps. Every seed in $I_j$ is at least 4, and the shell length $2^j$ is a multiple of $2^{7m_j}$. The proof of CSAD-14 is included here in brief: for surviving inputs $x\ge4$, even steps obey $8T(x)=4x$ and odd steps obey $8T(x)\le13x$, yielding $2^{7m}4^o\le13^o$; $13^4<2^74^4$ forces $o>4m$. Weighted count with factor 3 for an even input and 4 for an odd input gives total $7^{7m}$; each admissible word has weight at least $3^{3m}4^{4m}$. Each word labels one residue by the parity-lift induction. Hence
$$|I_j\cap S_k|\le2^j\rho^{m_j}.$$
No independence assumption or asymptotic density interchange enters this inequality.

**Theorem 16.2 (weighted dyadic tail).** For $L\ge2$ and real $s>1$,
$$\sum_{n\ge2^L:n\in S_k}n^{-s}
\le\frac{2^{-(s-1)L}}{1-2^{-(s-1)}}\,
\rho^{\lfloor\min(L,k)/7\rfloor}.$$
Proof: each surviving element of shell $j$ contributes at most $2^{-sj}$. The preceding count bounds the shell by $2^{-(s-1)j}\rho^{m_j}$. Since $m_j\ge\lfloor\min(L,k)/7\rfloor$, summing a geometric series proves the claim. For $s=2$, this upper bound is $2^{1-L}\rho^{\lfloor\min(L,k)/7\rfloor}$.

**Corollary 16.3 (finite-prefix certificate).** Let $D_L=\max_{2\le n<2^L}d(n)$, taking infinity if any time is infinite. Whenever $D_L\le k$, the low prefix contributes zero; the same bound then applies to the full $W_k(s)$. Finite verification of $D_L\le k$ certifies a bound on the entire infinite mass at that horizon, not merely on a sample. It does not establish $D_L<\infty$ for every $L$.

## 3. Quantitative conjecture and barrier

