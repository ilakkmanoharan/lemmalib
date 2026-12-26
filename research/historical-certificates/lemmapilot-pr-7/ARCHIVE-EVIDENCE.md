# Historical Hilbert-map certificates — LemmaPilot PR #7

Research by Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), with AI-assisted proof development. Archive reconciliation: December 25, 2026.

- Exact private research revision: [LemmaPilot PR #7](https://github.com/ilakkmanoharan/LemmaPilot/pull/7), head `f8b52c43e6d3c0c7f22de6a122f6434d567a4367`.
- Original source Git blob: `cca787d07a58bde91879b29ae89178a406b06815`.
- Source SHA-256 computed during reconciliation: `c27d9624afc43f138568daccb327aaccfef7baa74c0dfcbd7440a9c7415f2134`.
- Historical evidence from the original research note (dated December 10, 2026), blob `7f80b43650a38d568336b3b0b958bb0fc4fb06e8`: 25 statements accepted in Lean 4.33.1, with recorded dependencies confined to propext, Classical.choice, Quot.sound. The source has 25 axiom-print commands; no explicit sorry, admit or axiom declaration was found.
- The later public supporting record [LeftToSolve PR #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) archives the expanded PR #14 version (different blob). This directory preserves the earlier exact source as a distinct historical revision. No new official submission is made.

The following is the original verification excerpt, not a new run or raw log. Universal Hilbert cycle entry and the unrestricted fixed-seven recurrence remain open.

## Verification

In GitHub Codespaces, Lean 4.33.1 accepted all 25 statements in [hilbert-density-arithmetic.lean](hilbert-density-arithmetic.lean). The density constants and the implication from the integer count inequalities to the cycle-length bound depend on `propext`, `Classical.choice`, and `Quot.sound`. The finite descent certificate and the cycle power comparisons depend on `propext`. The residue-class spacing lemma depends on `propext` and `Quot.sound`.

| Residue-lift declaration | Lean kernel dependencies |
| --- | --- |
| `hilbert_binary_exit_lifts_distinct` | `propext`, `Quot.sound` |
| `hilbert_larger_child_exceeds_modulus` | `propext`, `Quot.sound` |
| `hilbert_lift_positive_seed_obstruction` | `propext`, `Quot.sound` |
| `hilbert_seven_step_growth_constants` | `propext` |
| `hilbert_distinct_tags_block_aligned_match` | `propext`, `Quot.sound` |

| Fixed-seven declarations | Lean kernel dependencies |
| --- | --- |
| `hilbert_seven_inverse`, `hilbert_seven_offset_certificate`, `hilbert_seven_complexity_power_gap` | `propext` |
| `hilbert_seven_prefix_offset`, `hilbert_seven_consecutive_prefix_lower_bound`, `hilbert_seven_original_seed_lower_bound`, `hilbert_seven_filter_zero_propagates` | `propext`, `Quot.sound` |
| `hilbert_seven_offset_tracks_residue`, `hilbert_seven_floor_equivalence`, `hilbert_seven_restricted_floor`, `hilbert_seven_filter_constants` | `propext`, `Classical.choice`, `Quot.sound` |
| `hilbert_seven_four_seed_step`, `hilbert_seven_four_seed_gap`, `hilbert_seven_translated_digit` | `propext`, `Classical.choice`, `Quot.sound` |

From a Codespace with the configured Mathlib project, run `lake env lean hilbert-density-arithmetic.lean` with that file in the project. The equal-subset-sum bound, factor-complexity deduction, full density argument, infinite tagged-family construction, repeated-word argument, and competing-cycle bound are written out here as paper proofs. No new axiom was proposed.

The Codespaces verifier used [Formal Conjectures commit 9097e2f](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53) and [Mathlib commit 0df444a](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474). Run the command with the Lean file's absolute path from that pinned checkout after restoring its Mathlib cache.

No fresh checker replay was performed; the record is historical and does not establish the unproved paper-level claims.
