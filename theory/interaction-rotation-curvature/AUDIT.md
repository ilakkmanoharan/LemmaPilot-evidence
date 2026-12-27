# IRC proof audit — 27 December 2026

Exact checked source SHA-256: a7a2fcc052c91039a9b0e4959534403eb4954ac6f17461702e83f8c81f3d55da
Checked commit: 60af91177f54fd6ad68f3de74dfcdf877b348637
GitHub Actions run 52176553349; job 161343843593, conclusion success; exact named axiom output below (sanitized to omit runner details).
20 theorems checked (6 axiom-free; 14 only propext, Classical.choice and/or Quot.sound); no placeholder or forbidden axiom reported. 12 Python finite regression methods passed locally. The named theorems certify elementary arithmetic and abstract reachability/injectivity, not the physical PDE or QFT results.

```
Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
a7a2fcc052c91039a9b0e4959534403eb4954ac6f17461702e83f8c81f3d55da  theory/interaction-rotation-curvature/IRC.lean
'IRC.energy_proxy_monotone' does not depend on any axioms
'IRC.torque_balance' depends on axioms: [propext, Quot.sound]
'IRC.internal_torque_cancels' depends on axioms: [propext, Quot.sound]
'IRC.transfer_conserves' depends on axioms: [propext, Quot.sound]
'IRC.height_monotone' depends on axioms: [propext, Quot.sound]
'IRC.two_cell_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'IRC.source_sum_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'IRC.compactness_perturbation' depends on axioms: [propext, Quot.sound]
'IRC.sonic_outward_nonpositive' depends on axioms: [propext, Quot.sound]
'IRC.sonic_strict_inward' depends on axioms: [propext, Quot.sound]
'IRC.enclosed_mass_split' depends on axioms: [propext, Quot.sound]
'IRC.closed_region' does not depend on any axioms
'IRC.inaccessible' does not depend on any axioms
'IRC.archive_transfer' depends on axioms: [propext, Quot.sound]
'IRC.decoder_implies_injective' does not depend on any axioms
'IRC.identical_observation' does not depend on any axioms
'IRC.spin_flux' depends on axioms: [propext, Quot.sound]
'IRC.two_step_loss' depends on axioms: [propext, Quot.sound]
'IRC.gap_survives_error' depends on axioms: [propext, Quot.sound]
'IRC.compact_without_spin' does not depend on any axioms
```

Reproduce independently with Lean 4.33.1 on the exact IRC.lean file; verify the SHA-256, run the #print axioms commands, and run python3 test_irc.py.

