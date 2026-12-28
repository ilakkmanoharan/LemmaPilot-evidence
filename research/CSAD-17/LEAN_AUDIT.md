# Lean verification

Local Lean 4.19.0 kernel, exact source, no sorryAx. 21 audited declarations. The polynomial-clearance assumptions remain open. D_5=59 checked by decide.

~~~text
Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release)
UTC verification: 2026-12-28T10:16:53Z
0a21650604c34bbb601ee835e6035b465af6c29aab59ec4b91175f99107ca227  lean/PrefixClearance.lean
'CSAD17.clearB_correct' depends on axioms: [propext, Quot.sound]
'CSAD17.prefixB_correct' depends on axioms: [propext, Quot.sound]
'CSAD17.exact_prefix_32' depends on axioms: [propext, Quot.sound]
'CSAD17.lower_prefix_32' depends on axioms: [propext, Quot.sound]
'CSAD17.half_bound' depends on axioms: [propext, Quot.sound]
'CSAD17.fall_bound' depends on axioms: [propext, Quot.sound]
'CSAD17.odd_seed_extended_survival' depends on axioms: [propext, Quot.sound]
'CSAD17.all_odd_linear_lower' depends on axioms: [propext, Quot.sound]
'CSAD17.orbit_add' depends on axioms: [propext]
'CSAD17.step_pos' depends on axioms: [propext, Quot.sound]
'CSAD17.orbit_pos' depends on axioms: [propext, Quot.sound]
'CSAD17.survive_iff_not_clear' depends on axioms: [propext, Quot.sound]
'CSAD17.repeat_persists' depends on axioms: [propext, Quot.sound]
'CSAD17.nodup_subset_length' depends on axioms: [propext, Classical.choice, Quot.sound]
'CSAD17.interval_injective_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'CSAD17.finite_window_trichotomy' depends on axioms: [propext, Classical.choice, Quot.sound]
'CSAD17.conditional_prefix_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'CSAD17.descent_implies_collatz' depends on axioms: [propext, Quot.sound]
'CSAD17.odd_step' depends on axioms: [propext, Quot.sound]
'CSAD17.odd_prefix' depends on axioms: [propext, Quot.sound]
'CSAD17.odd_seed_survives' depends on axioms: [propext, Quot.sound]
Compiler exit: 0; olean generated
~~~
