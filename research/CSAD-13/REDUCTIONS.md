# Reductions CSAD-13

 Research questions and theorems

**Q13.1.** Can the infinite positive moment be approximated with a fully explicit, time-uniform mass-tail certificate? **Q13.2.** What does the resulting limit actually imply, without silently interchanging the two cutoffs?

**Theorem 13.1 (telescoping probability weights).** For $n\ge2$, put $v_n=(n-1)^{-1}-n^{-1}$. Then $\sum_{n=2}^{N}v_n=1-1/N$, $\sum_{n>N}v_n=1/N$, and $n^{-2}\le v_n\le 2n^{-2}$. Proof: the partial sum telescopes, and $n/(n-1)\in[1,2]$. Hence $V_k=\sum_{n\in S_k}v_n$ and $W_k(2)$ satisfy $W_k(2)\le V_k\le2W_k(2)$. The same identity applies to every subset of the tail, making the remainder bound independent of parity and horizon.

**Theorem 13.2 (rectangular finite certificate).** For integers $K,N\ge1$, $N\ge2$, set
$$A_{N,K}=\sum_{n=2}^N v_n\min(d(n),K),\qquad V_{k,N}=\sum_{2\le n\le N:d(n)>k}v_n.$$
Then $A_{N,K}=\sum_{k=0}^{K-1}V_{k,N}$ and
$$0\le V_k-V_{k,N}\le1/N,\qquad
0\le\sum_{k<K}V_k-A_{N,K}\le K/N.$$
Proof: every finite or infinite $d$ has $\min(d,K)=\sum_{k<K}1_{d>k}$. Swap the two finite sums. The omitted terms have total weight $\le1/N$ at each stage. This is an exact error certificate even when persistent seeds exist.

**Theorem 13.3 (infinite identity and obstruction).** By monotone convergence of nonnegative series,
$$\sum_{n\ge2}v_n d(n)=\sum_{k\ge0}V_k\in[0,\infty].$$
Here $v_n d(n)=\infty$ if $d(n)=\infty$. Indeed both sides are suprema of rectangular partial sums. If one persistent seed exists, its term alone forces divergence. The reverse inference is invalid: even a family of finite positive stopping times can yield a divergent weighted moment (for example abstract times $d(n)=n^2$, not actual Collatz times). Thus first-moment finiteness is a sufficient, potentially stronger target. A bound $V_k\to0$ alone would also suffice by positivity and strong induction.

**Corollary 13.4.** For any $\eta>0$, choosing $N\ge K^{1+\eta}$ makes the rectangular truncation error at most $K^{-\eta}$; this is a numerical discretization statement only, not an estimate of $A_{N,K}$ itself.

## 3. Formal support and limitations

The generic finite tail-budget theorem considers natural weights $w$ and budget $b$ with $w(n)+b(n+1)\le b(n)$. Induction gives $\sum_{i<k}w(a+i)+b(a+k)\le b(a)$; equality holds for exact budgets. It also proves masked tails, monotonicity and splitting. Exact rational weights on any finite interval can be cleared to a common denominator. These are the five audited Lean declarations; the infinite real series, rational embedding and monotone convergence above are manuscript arguments, not fully formalized. CSAD-12 previously proved finite layer cake; the new module is the exact telescoping tail budget, uniform rectangular truncation control and explicit probability normalization.

