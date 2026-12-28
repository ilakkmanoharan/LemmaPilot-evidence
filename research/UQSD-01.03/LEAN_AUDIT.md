# Lean audit — accepted compiler and kernel
Lean 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6).
Mathlib pinned at 0df444a360eaa60ab8c11dca51a86af692955474.
35 named theorem prints, compiler exit 0, only propext / Classical.choice / Quot.sound or subsets. No sorryAx in the accepted axiom output; no sorry, admit, or custom axiom in accepted formal source.
Earlier compilation iterations failed on rectangular matrix one_mul rewriting, wrong complex conjugation/sum lemma names, and the permutation delta matrix diagonal equality. All were corrected; only final compiler exit 0 certifies the accepted file. No hosted Actions status inferred.
See evidence/lean.log for actual compiler and axiom output and exact UTC verification timestamp; evidence/experiments.json for deterministic regression counts.
