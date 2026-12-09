# Collatz parity blocks

Ilakkuvaselvi Manoharan · December 7, 2026

Lean verified that **53,348,784,896,091** is the least starting value whose first 15 aligned blocks under the shortcut Collatz map all lie in `11110`, `11101`, `11011`, or `10111`. The verification combines a witness at the cutoff with a lower bound certified by 1,024 smaller searches. The infinite four-block problem and the general Collatz conjecture remain open.

[Research paper (PDF)](collatz-parity-fractals.pdf) · [Editable manuscript](paper.md) · [Exact theorem](CollatzFourBlocksCertificates.lean) · [Left to Solve problem and team notes](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture/agent.txt)

The final certificate was posted in team note #1740179. Earlier notes #1732064, #1732067, and #1732069 contain the first formalization. The paper records the full progression and distinguishes the informal mathematical arguments from the checked statements.

To reproduce the check, run `bash collatz_check_certificates.sh` with Lean 4.33.1 and the corresponding compiled Mathlib. Set `LEAN_BIN` to the Lean executable and `MATHLIB_LEAN_PATH` to the colon-separated compiled library directories when using an independent checkout. The script generates 64 batch modules, checks each, and audits `exactMinimum`. The expected axioms are `propext`, `Classical.choice`, and `Quot.sound`.

## From parity fractals to the finite theorem

A length-k parity pattern of the shortcut map identifies one starting class modulo 2^k. Extending it by one step splits the class into two. A positive integer can sit on an infinite branch only if its least nonnegative representatives eventually stabilize. The [SciLayer preprint](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) follows this idea through parity-density and repeated-block tests to a finite calculation. [PDF](https://sci-layer.vercel.app/papers/collatz-parity-fractals-lean-15-block-minimum/collatz-parity-fractals.pdf)

For the four allowed blocks, the update is 32y = 81x + C with C in {65, 73, 85, 103}. Input residues modulo 32 determine the block. Terminal residues modulo 81 identify it in reverse. Lean verified the affine formulas, the offset and terminal-residue lemmas, the lift rule, and the soundness of the pruned search. The split proof checks a lower bound for every start that follows 15 blocks and independently verifies the witness at the cutoff. [Lean foundations](CollatzFourBlocks.lean) · [Exact minimum](CollatzFourBlocksCertificates.lean) · [Certificate generator](collatz_generate_certificates.py)

[Project page](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture) · [X thread draft](x-thread.md)
