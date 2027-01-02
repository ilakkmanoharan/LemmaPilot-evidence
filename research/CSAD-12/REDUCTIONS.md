# Reductions


## 2. Main equivalence and quantitative conjecture

**Q12.1:** Is weighted extinction logically equivalent to Collatz? **Q12.2:** What sufficient estimates would be genuinely decisive?

**Theorem 12.1.** For any real $s>1$, $\lim_k W_k(s)=0$ iff every $n\ge2$ has finite first descent iff universal Collatz convergence holds. Proof: dominated convergence applied to the indicator of the decreasing sets gives $\lim W_k=\sum_{d(n)=\infty}n^{-s}$. Every summand is strictly positive. If every integer descends, strong induction on the initial integer concatenates the finite descent with the smaller integer's trajectory to 1. Conversely a trajectory reaching 1 descends from every starting integer greater than 1. The strong induction, positivity of trajectories and persistent-survivor equivalence have been checked in Lean. The real-series step is an analytical proof.

**Conjecture 12.A (open).** There exist real $C,\eta>0$ with $W_k(2)\le C/k^\eta$ for all integers $k\ge1$. This implies theorem 12.1's vanishing condition. It is stronger than the conjecture itself as a proposed quantitative estimate; its converse has not been shown.

## 3. Moment bridge

Define $d(n)^p=\infty$ when $d(n)=\infty$. For $p>0$, $d(n)^p=\sum_{k=0}^{d(n)-1}((k+1)^p-k^p)$ by telescoping (also valid in the extended positive sense). Tonelli gives
$$\sum_{n\ge2}\frac{d(n)^p}{n^2}=\sum_{k\ge0}((k+1)^p-k^p)W_k(2).$$
A finite moment yields $W_k(2)\le k^{-p}\sum n^{-2}d(n)^p$ for $k\ge1$ by positivity. Conversely a polynomial bound of exponent $\eta$ implies every positive moment $p<\eta$ is finite: the increments are $O_p((k+1)^{p-1})$ and the resulting series converges. Thus existence of a positive moment and existence of polynomial weighted decay are equivalent. No finite moment is established here.

## 4. Cumulative hazard bridge and next research

Let $h_k=1-W_{k+1}/W_k\in[0,1)$. Exact telescoping gives $\log(W_0/W_K)=\sum_{k<K}-\log(1-h_k)$. A bound $\sum_{k<K}h_k\ge c\log K-B$ with $c>0$ would imply $W_K\le W_0 e^B K^{-c}$. The converse with $h_k$ replaced by $-\log(1-h_k)$ follows directly from polynomial decay. Individual hazard can vanish (e.g. $W_2=W_3$), so a one-step uniform strict contraction is false. The proposed next target is a multiscale cumulative arithmetic hazard estimate or positive first-descent moment, using the exact caps and weighted lane decomposition; average/random parity is not a proof.

**Open 12.A:** prove any positive moment unconditionally, or any unconditional $W_k\to0$. This remains the universal bottleneck. Experiments only certify finite-depth positive mass intervals.
