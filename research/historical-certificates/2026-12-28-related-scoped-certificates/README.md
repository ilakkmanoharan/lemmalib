# Related research: scoped exact Lean source archive

Archived 2026-12-28 21:41:38 UTC (December 28, 2026, America/Chicago). Research attributed to Ilakkuvaselvi Manoharan (GitHub: ilakkmanoharan); AI-assisted research/formalization as disclosed in the research program. This is an owner-authorized archival reconciliation of earlier source, not new independent research, a new Lean run, a registered target proof, a LeftToSolve delivery receipt, or an upstream acceptance. Original source bytes are unchanged. The public parent packets below already exist; these distinct standalone file revisions are preserved here for exact provenance. No raw CI logs, datasets or holdouts are included.

## SRCM-07

- Exact standalone file: [IndependentEvents.lean](./IndependentEvents.lean); original owner PR [SpacetimeGeometryLab #29](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/29), source head `d3db8fd688b4edab4ab57a94b2699a97e96467b8`, Git blob `6e453c1a737c17fac4a6451dd4ef9bcf7d4cdd47`, SHA-256 `c7d6bdf1cb4c6ccd3ccd2a29f7a25b12fcaca85b5b3182e30a83ebb5875d62a5`.
- Prior public parent or earlier version: https://github.com/ilakkmanoharan/ilak-conjectures/pull/29 (not the same standalone blob).
- Scope: One elementary independent-coordinate commutation identity; no Lorentz covariance or collapse proof.
- Original owner-recorded Lean 4.19.0 axiom report; both source and audit SHA-256 matched the original scoped SHA256SUMS manifest on readback. This is a provenance check of that recorded local result, not a rerun or an independently hosted check of the standalone file. Axiom-report Git blob `95cf8a7d4cc5b470d782365889ac8af1b057bbc2`. Sanitized result:
  - 'SRCM07.independent_commute' does not depend on any axioms

## SRCM-15

- Exact standalone file: [CausalAdvanced.lean](./CausalAdvanced.lean); original owner PR [SpacetimeGeometryLab #31](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/31), source head `862ea08f617890f1f81ace5364b532b2ffc12598`, Git blob `df92f2c57dfe24626c1e33fd96e59bcfa4b34f9a`, SHA-256 `cf670618c87f426794c05c865018f187518985d5e3fadf7d230c1f4ff5f06e44`.
- Prior public parent or earlier version: https://github.com/ilakkmanoharan/ilak-conjectures/pull/31 (not the same standalone blob).
- Scope: Three finite marginal and commuting-operation statements; no covariant instrument construction.
- Original owner-recorded Lean 4.19.0 axiom report; both source and audit SHA-256 matched the original scoped SHA256SUMS manifest on readback. This is a provenance check of that recorded local result, not a rerun or an independently hosted check of the standalone file. Axiom-report Git blob `bb8700961646c59aeebae25e9591f2e1f641b40c`. Sanitized result:
  - 'SRCMCausal.local_marginal_conserved' depends on axioms: [propext, Quot.sound]
  - 'SRCMCausal.commute_in_context' does not depend on any axioms
  - 'SRCMCausal.overlapping_operations_not_commuting' does not depend on any axioms

## SRCM-IV scoped

- Exact standalone file: [SRCMIV_Physics.lean](./SRCMIV_Physics.lean); original owner PR [SpacetimeGeometryLab #33](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/33), source head `a99c710e21c84a6aa1a81134464927151e1562b9`, Git blob `924aa9d61aa46a25942ad5e8d5c476c13eaf559e`, SHA-256 `82fd201d9a8e410fbaf14fa069bfffb1c63071eb226793da518a51c9eeaeee98`.
- Prior public parent or earlier version: https://github.com/ilakkmanoharan/ilak-conjectures/pull/33 (not the same standalone blob).
- Scope: Ten restricted algebraic/finite transport, energy-budget and record statements; no continuum or experimental claim.
- Original owner-recorded Lean 4.19.0 axiom report; both source and audit SHA-256 matched the original scoped SHA256SUMS manifest on readback. This is a provenance check of that recorded local result, not a rerun or an independently hosted check of the standalone file. Axiom-report Git blob `b3179ad569b43f28cb2b432b21c1639e2b4e39dc`. Sanitized result:
  - 'SRCMIV.transported_equivariance' depends on axioms: [propext]
  - 'SRCMIV.independent_local_operations' does not depend on any axioms
  - 'SRCMIV.invertible_transport_preserves_commutation' depends on axioms: [propext]
  - 'SRCMIV.energy_balance_shift' depends on axioms: [propext, Quot.sound]
  - 'SRCMIV.equal_shell_preservation' depends on axioms: [propext, Quot.sound]
  - 'SRCMIV.transfer_requires_budget' depends on axioms: [propext, Quot.sound]
  - 'SRCMIV.degenerate_record_equal_energy' depends on axioms: [propext]
  - 'SRCMIV.repeated_read' does not depend on any axioms
  - 'SRCMIV.overlap_consistency' does not depend on any axioms
  - 'SRCMIV.erase_many_to_one' does not depend on any axioms

## SRCM-47

- Exact standalone file: [SRCMV47.lean](./SRCMV47.lean); original owner PR [SpacetimeGeometryLab #34](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/34), source head `0a66db80091d1a6081dcec7082bd845d83f88b98`, Git blob `1405739004c8adc8e0509763decb8e6133cf390e`, SHA-256 `110337d2824bfe1dad1437615695b6c919b39a9c3a450183d39edf45fdc6a327`.
- Prior public parent or earlier version: https://github.com/ilakkmanoharan/ilak-conjectures/pull/35 (not the same standalone blob).
- Scope: Three finite local mass/commutation statements; no covariant quantum-field-theoretic no-signaling proof.
- Original owner-recorded Lean 4.19.0 axiom report; both source and audit SHA-256 matched the original scoped SHA256SUMS manifest on readback. This is a provenance check of that recorded local result, not a rerun or an independently hosted check of the standalone file. Axiom-report Git blob `3458c9d7e0377ea6594a314d26e87afcc608bd6e`. Sanitized result:
  - 'SRCMV.marginal_equal' depends on axioms: [propext, Quot.sound]
  - 'SRCMV.local_trace_preservation' depends on axioms: [propext, Quot.sound]
  - 'SRCMV.disjoint_actions_commute' does not depend on any axioms

## FDA-014 and historical finite-map certificates

- Exact standalone file: [FractalDynamicsAtlas.lean](./FractalDynamicsAtlas.lean); original owner PR [FractalDynamicsAtlas #32](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/32), source head `3a5ed8562080cfc945dba03127b5dd7b3425a6e2`, Git blob `e6625ee7aa864688005158648878bb989d3fb0ec`, SHA-256 `1cbc8999adc2ad06aa526d54c6031cb6dbdcbedd347914345a86ce2edec8d892`.
- Prior public parent or earlier version: https://github.com/ilakkmanoharan/ilak-conjectures/blob/68a7763e961ee956507dbfc4209db94623a22c3f/research/fractal-atlas-phase2/FractalDynamicsAtlas.lean (not the same standalone blob).
- Scope: Twenty-one audited declarations about finite-map cycles, conditional descent/entry, affine recurrence, switching counterexample and historical finite algebra; no unrestricted Collatz or catalogue-wide convergence claim.
- Directly retrieved successful owner-hosted Lean job [52202151549 / 161426190479](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/52202151549/job/161426190479); checkout of PR merge d3e1240, source read back at that revision and matched this exact Git blob. Build and separate `lake env lean FractalDynamicsAtlas.lean` both succeeded on 2026-12-28 UTC. No `sorryAx` or unapproved axioms in the 21 named reports; only standard `propext`, `Classical.choice`, `Quot.sound` or no dependencies. Sanitized result (deduplicated, no raw job log):
  - 'FractalDynamicsAtlas.control_cycle_one' does not depend on any axioms
  - 'FractalDynamicsAtlas.control_cycle_five' does not depend on any axioms
  - 'FractalDynamicsAtlas.uniform_slope_product_neg' does not depend on any axioms
  - 'FractalDynamicsAtlas.deletion_cycle' does not depend on any axioms
  - 'FractalDynamicsAtlas.switch_witness' does not depend on any axioms
  - 'FractalDynamicsAtlas.product_preserves' does not depend on any axioms
  - 'FractalDynamicsAtlas.trajectory_add' depends on axioms: [propext]
  - 'FractalDynamicsAtlas.trajectory_stays' does not depend on any axioms
  - 'FractalDynamicsAtlas.finite_joint_entry' depends on axioms: [propext, Quot.sound]
  - 'FractalDynamicsAtlas.descent_implies_entry' depends on axioms: [propext, Classical.choice, Quot.sound]
  - 'FractalDynamicsAtlas.affine_step_recurrence' depends on axioms: [propext, Quot.sound]
  - 'FractalDynamicsAtlas.mapA_two_steps' depends on axioms: [propext]
  - 'FractalDynamicsAtlas.mapB_two_steps' depends on axioms: [propext]
  - 'FractalDynamicsAtlas.switch_composite_fixed' does not depend on any axioms
  - 'FractalDynamicsAtlas.switch_composite_iterate' does not depend on any axioms
  - 'FractalDynamicsAtlas.switch_intermediate' does not depend on any axioms
  - 'FractalDynamicsAtlas.no_common_nat_rank' depends on axioms: [propext]
  - 'FractalDynamicsAtlas.Historical.phase_budget_constant' depends on axioms: [propext]
  - 'FractalDynamicsAtlas.Historical.inverse_lift_injective' does not depend on any axioms
  - 'FractalDynamicsAtlas.Historical.inverse_lift_surjective' does not depend on any axioms
  - 'FractalDynamicsAtlas.Historical.affine_scaled_trapping' depends on axioms: [propext, Quot.sound]

## Submission eligibility

These source artifacts are supporting finite/conditional results, not asserted to match an available registered upstream theorem. No official submission, lease, delivery or maintainer approval is asserted. Existing official rejection and nonoverlap rules remain in force. Prior public preprints and earlier archives are not superseded by this source-only preservation.
