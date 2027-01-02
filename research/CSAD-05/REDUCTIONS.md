# Reductions


## 2. Questions and exact arithmetic

**Q05.1:** Can all finite-depth surviving integers be partitioned without approximating parity by random bits? **Q05.2:** Can their weighted mass be evaluated by exact special-function identities?

For a parity word $e_0,\ldots,e_{k-1}\in\{0,1\}$, set $A_0=1$, $b_0=0$, $m_j=2^j$, and
$$A_{j+1}=3^{e_j}A_j,\quad b_{j+1}=3^{e_j}b_j+e_jm_j.$$
**Lemma 05.1.** For an integer realizing this word, $m_jT^j(n)=A_jn+b_j$. Proof: the case $j=0$ is immediate. Multiply the defining step by $2m_j$ and substitute the induction hypothesis.

**Lemma 05.2 (binary lift).** At depth $j$, represent the residue by $1\le r\le m_j$. The two lifts $r,r+m_j$ have opposite next parities: their $j$-th iterates differ by the odd integer $A_j$. By induction (starting with modulus 1), the length-$j$ parity words and residues are in bijection. This uses only affine arithmetic; parity alone does not ensure survival.

## 3. Theorem: exact zeta expression

For each word and its residue $r$, survival of a prefix $i$ is equivalent to $m_i n\le A_i n+b_i$. If $m_i\le A_i$, this is automatic. Otherwise it imposes $n\le\lfloor b_i/(m_i-A_i)\rfloor$. Take the minimum of all such caps, or infinity if none. The valid lane is precisely $n=r+mq\ge2$, $q\ge0$, subject to that cap $U$; let $q_0=0$ unless $r=1$, in which case $q_0=1$. If $U<r+mq_0$ the lane is empty. Otherwise with $Q=\lfloor(U-r)/m\rfloor$,
$$L_s(r,m,U)=m^{-s}[\zeta(s,q_0+r/m)-\zeta(s,Q+1+r/m)].$$
For infinite $U$ omit the second term. The proof is a termwise reindexing of absolutely convergent positive sums. Since distinct residues are disjoint, $W_k(s)=\sum_w L_s(r_w,2^k,U_w)$ exactly.

The algorithm splits parent lanes, computes next parity from the affine expression at each representative, applies the cap, and discards empty lanes. The original cap is inherited by both children. No independent randomness is assumed.

## 4. Checks and limitation

At depth 1 only odd integers above 1 survive: $W_1(2)=\pi^2/8-1$. At depth 2 survivors are $3\bmod4$: $W_2(2)=\zeta(2,3/4)/16$. Every such integer survives step 3, confirming $W_3=W_2$. The shared experiment validates the exact lane partition against an independent integer iterator. Kernel-checked supporting lemmas cover scaled survival and binary index splitting; the full zeta formula is analytic, not Lean-verified here.

**Open 05.A:** derive a uniform bound on the weighted zeta sum as depth grows; the identity itself does not supply decay.
