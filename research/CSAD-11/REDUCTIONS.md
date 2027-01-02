# Reductions


## 2. Arithmetic-lift theorem

**Q11.1:** When can a whole lifted residue family be excluded? **Q11.2:** How can finite checks control the infinite weighted tail without mistaking density for pointwise extinction?

At depth $k$ let $T^k(n)=(A_kn+b_k)/m_k$ with $m_k=2^k$, $A_k=3^{o_k}$. For each earlier prefix $j$, if $m_j>A_j$ and $n$ has not descended, then $(m_j-A_j)n\le b_j$. This follows by multiplying $n\le T^j(n)$ by the positive modulus. In a lane $r+mq$ with least allowed positive representative $r_*=r+mq_0\ge2$, the cap $U$ excludes all lifts if $r_*>U$. Otherwise the index range ends at $\lfloor(U-r)/m\rfloor$. The lane criterion and cap inequality have matching Lean supporting lemmas on naturals.

**Corollary.** If a prefix has $A_j<m_j$ and $b_j<(m_j-A_j)r_*$, then the entire lane is excluded. If no prefix has negative coefficient drift, the cap test imposes no upper bound. This is a finite, exact arithmetic exclusion test, not universal lift exclusion.

## 3. Infinite-tail certificate

For real $s>1$, integer cutoff $N\ge2$ and $x$ the first allowed representative greater than $N$, monotonicity of $u^{-s}$ yields
$$\sum_{t\ge0}(x+mt)^{-s}\le x^{-s}+\frac{x^{1-s}}{m(s-1)}.$$
Proof: the first term is explicit, and the remaining terms are bounded by the integral from zero to infinity of $(x+mt)^{-s}$. If the actual cap is below $x$, the tail is zero. The coarser global tail bound is $N^{1-s}/(s-1)$. For $s=2$ both use only rational arithmetic. Compute lower bounds by flooring each scaled summand, upper bounds by adding one unit per floor and ceiling tail terms separately. Thus finite enumeration can certify intervals for the infinite series at each finite depth; floating-point convergence is not the certificate.

## 4. Obstacle and experiment

For $k\ge2$, $n=2^k-1$ has $T^j(n)=3^j2^{k-j}-1\ge n$ for $j\le k$ by direct induction; all intermediate inputs before step $k$ are odd. This gives arbitrarily long survival, but the witness changes with depth. The seed 27 itself remains a survivor through depth 20 and first descends after 59 shortcut steps; the finite result does not establish a persistent seed. Large-modulus residue density may decrease while a particular small seed stays.

For $M_k=\min S_k$, $M_k^{-2}\le W_k(2)\le1/(M_k-1)$ follows from the minimum term and the integral bound for the full integer tail. An unconditional lower bound $M_k\to\infty$ is exactly the missing arithmetic condition.

**Open 11.A:** prove that every fixed least representative either eventually crosses a coefficient cap or descends by exact prefix arithmetic. No proof of exhaustive lift exclusion is claimed.
