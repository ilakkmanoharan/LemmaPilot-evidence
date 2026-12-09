# From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum

**Ilakkuvaselvi Manoharan**  
December 7, 2026 · Research preprint

## Abstract

The binary parity tree of the shortcut Collatz map gives a Cantor-like model for its finite itineraries. We trace an attempt to use that model to exclude positive integers on persistently expanding branches. Odd-step density, repeated-block divisibility, and joint input and output congruences give successive restrictions. For four aligned five-step blocks, we prove in Lean 4.33.1 that the exact least starting value whose first fifteen blocks belong to this family is **53,348,784,896,091**. Verification uses 1,024 independently checked subtree certificates and a soundness proof connecting the search to actual shortcut Collatz iterates. The finite theorem leaves both an all-depth exit bound and the Collatz conjecture open.

## 1. The fractal question

Let T(x) equal x/2 for even x and (3x+1)/2 for odd x. The shortcut absorbs the division by 2 forced after an odd step. Descent below the starting value for every n > 1 would prove convergence to 1 by strong induction. The original question was whether the fractal geometry of parity branches could force this descent.

Each prescribed length-k parity word determines exactly one starting class modulo 2^k. On that class the kth iterate is affine, with slope 3^s/2^k when the word has s odd steps. Lifting a representative by 2^k adds the odd number 3^s to its kth iterate, so the two lifts have different next parities. Iteration gives the binary tree of residue classes. Over the 2-adic integers, the infinite parity map conjugates T to the binary shift, as established by Bernstein and Lagarias [1]. Holomorphic interpolations give a separate connection through Julia sets [2]. The arithmetic below uses the 2-adic parity tree.

The fraction of length-k words with slope at least 1 is at most ((1+√3)/(2√2))^k, by averaging the square root of the slope over all binary words. Yet every all-odd prefix has positive witnesses. The least is 2^k−1, and these witnesses converge 2-adically to the fixed point −1. Shrinking measure therefore leaves the positive-endpoint question unresolved.

## 2. Necessary parity constraints

If an orbit from n never goes below n, each odd step multiplies its current value by at most (3+1/n)/2. Writing s_k for its odd-step count through step k gives 1 ≤ (3+1/n)^s_k/2^k, or s_k/k ≥ log 2 / log(3+1/n) in every prefix. An exceptional start greater than 1 must be odd and at least 3. Its prefix odd fraction is therefore at least log 2 / log(10/3), about 57.6%. The binomial tail bound and the one-class-per-word property imply that such starts have natural density zero. This is a stopping-time argument of the type described in [3].

For a nonrepeating positive orbit, T^k(n) tends to infinity, since it visits any finite set at most finitely often. The exact logarithmic expansion of T^k(n)/n has main term s_k log 3 − k log 2 and correction Σ log(1+1/(3T^i(n))) over odd indices i < k. The correction is o(k). Thus a nonrepeating never-descending orbit has lower limiting odd fraction at least log 2 / log 3, about 63.1%. A positive periodic orbit satisfies a different constraint. A length-p period with s odd steps has (2^p−3^s)x=C with C>0 for a block containing odd steps, so its repeating block must have s/p below that threshold.

## 3. Residue jumps and the search for an obstruction

Write r_k for the representative in [0,2^k) of a parity prefix. At the next step it stays put or increases by 2^k. An infinite sequence represents a positive integer exactly when r_k stabilizes at a positive value. The next jump occurs when the stipulated next parity differs from the parity of T^k(r_k).

Repeated short blocks can force jumps. If a block of length p has s odd steps and affine form P(x)=(3^s x+C)/2^p, put D=3^s−2^p. When the block repeats m times, the identity D P(x)+C=(3^s/2^p)(D x+C) gives 2^(mp) dividing D x+C. For D>0 and x>0, this implies 2^(mp) ≤ D x+C. Meanwhile T^k(n)+1 ≤ (n+1)(3/2)^s_k. Thus, for a fixed expansive block, unbounded excess mp−s_k log base 2 of (3/2) over repeated occurrences excludes a positive endpoint. For example, 110 gives D=1 and C=5. Inserting isolated 1110 markers between sufficiently long runs of 110 gives aperiodic examples with odd runs of length at most three [4].

Distinct short blocks can also force jumps on a constructed branch. At each five-step stage, offer one of two pairs of distinct blocks and choose the extension with the larger base-32 lift digit. That digit is positive because each offered block has a different digit. Scheduling the pairs by the cube-free Thue–Morse word [5] rules out cubes of aligned block labels. A twentieth power of a q-bit word would contain 3q complete aligned five-bit blocks, which would form a cube under the pair projection. This construction has odd density 4/5 and bounded repetition exponent, while an actual orbit determines its own next block [4].

## 4. Four aligned blocks

Use the family W={11110,11101,11011,10111}. The bit 1 denotes an odd step. Each block has the update 32 T⁵(x)=81x+C and is determined by x mod 32.

| Block | Initial residue mod 32 | C | Terminal residue mod 81 |
|---|---:|---:|---:|
| 11110 | 15 | 65 | 40 |
| 11101 | 7 | 73 | 20 |
| 11011 | 27 | 85 | 71 |
| 10111 | 9 | 103 | 26 |

Consequently a word of m blocks specifies one initial class modulo 32^m. Each word also specifies a distinct output class modulo 81^m. The last block is determined by the endpoint modulo 81 and can be reversed by x=(32y−C)/81. Repeating this argument recovers the word in reverse order. Each finite word occurs on positive starts. Among starts up to X, at most 4^m⌈X/32^m⌉ follow m blocks, and choosing m=⌈log base 32 of X⌉ gives an upper bound of 4X^(2/5) for starts that follow the family forever [4].

For constants C_0,…,C_(m−1), set A=Σ C_j 32^j 81^(m−1−j), summing over 0 ≤ j < m. Then 32^m y=81^m r+A. The input and terminal residues are respectively −81^(−m)A mod 32^m and 32^(−m)A mod 81^m, with inverses taken in the indicated rings. Set λ=81/32. The scaled endpoint is y/λ^m=r+A/81^m, with

65(1−λ^(−m))/49 ≤ A/81^m ≤ 103(1−λ^(−m))/49.

The width is below 1. For m≥1 the canonical starting representative r is at most 32^m−5, by its residue modulo 32. Thus its endpoint lies in [0,81^m) and equals the canonical terminal residue. Distinct words therefore have the same strict order when sorted by starting representatives or by terminal residues. An all-depth bound L(n) ≤ a log(n+1)+b for the initial number of allowed blocks would follow from an exponential lower bound on the minimum scaled terminal residue. The argument gives the exact ordering but leaves that growth estimate open.

## 5. Finite search and the exact theorem

At depth j, store a canonical representative r and its endpoint y. The progressions of starts and endpoints have common differences q=32^j and p=81^j, respectively. To attach a block with initial residue a and constant C, compute t=p(a−y) mod 32 in [0,32), since 81²≡1 mod 32. The child state is

(r+qt, (81(y+pt)+C)/32).

The representative never decreases along this tree. Searching below a fixed cutoff may therefore prune any node at or above it. Exact enumeration gave these minima for depths 1 through 15:

| Depth | Minimum | Depth | Minimum | Depth | Minimum |
|---:|---:|---:|---:|---:|---:|
| 1 | 7 | 6 | 4,591 | 11 | 13,616,812,527 |
| 2 | 27 | 7 | 4,591 | 12 | 112,682,083,047 |
| 3 | 111 | 8 | 31,331,355 | 13 | 613,376,950,939 |
| 4 | 3,049 | 9 | 365,061,147 | 14 | 9,701,586,816,103 |
| 5 | 4,591 | 10 | 2,120,594,985 | 15 | 53,348,784,896,091 |

The table records the exploratory computation. The depth-15 entry is certified by the theorem below. An earlier Lean run also verified that every 15-block start is at least 31,331,355.

**Theorem (Lean).** The least natural number n with follows 15 n = true is 53,348,784,896,091. Here follows checks the input residue against W at each block boundary and advances by five actual applications of T.

A monolithic kernel evaluation was terminated. The successful proof splits at depth five, yielding 4⁵=1,024 subtrees grouped into 64 modules of 16 certificates. Each leaf theorem checks its remaining search by kernel reduction. The aggregation theorem combines the four children of each node. Search soundness turns the root certificate into a lower bound for every start whose first fifteen blocks qualify. A separate kernel computation verifies that the claimed minimum itself qualifies.

## 6. Formal verification inventory

The base file CollatzFourBlocks.lean contains offset_bounds (geometric bounds on the weighted constant), terminal_order (strict endpoint ordering from the affine identities and offset bounds), terminal_canonical (the endpoint equals its residue under the stated bounds), and step_five_on_class (the four affine updates for actual iterates). The auxiliary theorems powerResidue and digit_correct justify the lift digit. The theorem excludesBelow_sound proves the search invariant. The lemmas cutoff_of_certificate and cutoff_small give the conditional reduction and the earlier verified lower bound. The theorem cutoff_witness checks the exact candidate. The theorem combineCertificates assembles the four branches.

The generated modules certify all 1,024 subtrees. CollatzFourBlocksCertificates.lean combines them in exactCertificate and closes the result in exactMinimum. Its axiom audit lists only propext, Classical.choice, and Quot.sound. The generator is outside the trusted proof base because Lean checks the generated terms. The informal parity, density, and repetition arguments above are separate from this formal inventory. The complete development is reproducible with the archived checker and generator.

## 7. Scope and research record

The finite theorem eliminates all smaller starts for the specified aligned family and fifteen-block horizon. It leaves open whether a positive integer can stay in W forever. Even an all-depth result for W would leave Collatz orbits with other parity patterns to address.

The investigation progressed through Left to Solve notes #1670353, #1677026, #1680302, #1682541, and #1726528. The initial checked Lean development was recorded in #1732064, #1732067, and #1732069. The final split certificate and generator were reported in #1740179. Codex assisted with exploration, implementation, and drafting. Lean supplied the formal verification.

## References

[1] D. J. Bernstein and J. C. Lagarias. The 3x+1 conjugacy map. Canadian Journal of Mathematics 48 (1996), 1154–1169. https://websites.umich.edu/lagarias/doc/bernstein.pdf

[2] S. Letherman, D. Schleicher, and R. Wood. The (3n+1)-Problem and Holomorphic Dynamics. Experimental Mathematics 8 (1999), 241–251. https://doi.org/10.1080/10586458.1999.10504402

[3] J. C. Lagarias. The 3x+1 problem and its generalizations. American Mathematical Monthly 92 (1985), 3–23. https://doi.org/10.2307/2322189

[4] Left to Solve. CollatzConjecture.collatz_conjecture, problem brief and team notes. https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture/agent.txt

[5] J.-P. Allouche and J. Shallit. Sums of Digits, Overlaps, and Palindromes. Discrete Mathematics & Theoretical Computer Science 4 (2000), 1–10. https://dmtcs.episciences.org/282
