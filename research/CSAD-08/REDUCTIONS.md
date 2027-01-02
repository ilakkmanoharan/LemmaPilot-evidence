# Reductions


## 2. Questions and cancellation theorem

**Q08.1:** Can sibling lanes cancel their common parent contribution exactly? **Q08.2:** Does a normalization leave a positive invariant capable of detecting even one persistent integer?

Let a lane $L$ be a parent survivor residue of modulus $m$ with cap $U$. Partition its index $q$ into even and odd, hence residues $r,r+m$ of modulus $2m$. These disjoint lanes carry the whole parent mass. If $E_0,E_1$ are the portions removed by the next prefix cap, the two surviving children $C_0,C_1$ satisfy
$$L_s(C_0)+L_s(C_1)=L_s(L)-L_s(E_0)-L_s(E_1).$$
Proof: split each nonnegative absolutely summable term by parity; removing a cap removes exactly the indicated suffix, including endpoints. The ordinary duplication formula for untruncated Hurwitz zeta sums is the same reindexing. Truncated intervals must be split before cancellation, not assigned the same endpoint blindly.

Summing over parents gives $W_k-W_{k+1}=\sum_{d(n)=k+1}n^{-s}$. Set $h_k=(W_k-W_{k+1})/W_k$. The denominator is nonzero: for each $k\ge1$, $2^k-1$ (or a larger representative for $k=1$) has $k$ odd steps and survives. Then
$$W_K=W_0\prod_{k=0}^{K-1}(1-h_k).$$
The telescoping identity is exact; $0\le h_k<1$. The product tends to zero iff $\sum h_k=\infty$: one direction follows from $1-u\le e^{-u}$; for the other, if the sum converges then eventually $u\le1/2$ and $-\log(1-u)\le2u$.

## 3. Abel normalization

For $0<z<1$, put $G_s(z)=(1-z)\sum_{k\ge0}W_k(s)z^k$. Tonelli's theorem identifies it with $\sum_{n\ge2}n^{-s}(1-z^{d(n)})$, where $z^\infty=0$. Dominated convergence gives its boundary value $\sum_{d(n)=\infty}n^{-s}$. If persistent mass vanishes and $\sum n^{-s}d(n)<\infty$, dividing by $1-z$ yields that first moment by monotone convergence. Without moment finiteness there may be no finite derivative. No claimed L-function functional equation is used.

## 4. Twists and obstruction

Define $A_j=\sum_{n\in S_k}n^{-s}\exp(2\pi i j n/q)$. Finite Fourier orthogonality reconstructs the mass of each residue by $q^{-1}\sum_j A_j\exp(-2\pi i j r/q)$. Proof: sum the finite geometric progression over $j$ and interchange with the absolutely convergent series. Signed cancellation is not sufficient for universal convergence: a mass on two opposite residues can have a zero signed twist despite both positive masses. At depths 2 and 3 the actual survivor sets are equal, so $h_2=0$; a uniform strictly positive one-step removal condition is false. A lower bound on cumulative hazard is the real goal.

**Open 08.A:** prove a divergent cumulative hazard by native arithmetic; no independence or uniform one-step gap is assumed. The binary disjointness and descent reduction are kernel checked, but the analytic transforms are not.
