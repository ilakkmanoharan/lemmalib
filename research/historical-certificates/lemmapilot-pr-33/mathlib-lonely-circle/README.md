# Circle multiplication and finite orbit escape

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 15, 2026. On the additive circle of positive period `p`, suppose `(b + 1) * r ≤ p`. If the norm of a point and its next iterate under multiplication by `b` are both below `r`, their nearest real representatives differ after multiplication by an integer multiple of `p` whose absolute value is strictly below `p`. The residual multiple vanishes. The finite theorem derives a crossing by step `k` from `r ≤ b^k * ‖x‖`. The eventual theorem supplies such a crossing when `x ≠ 0` and `1 < b`.

The period-one audit recovers `LonelyRunner.OrbitEscape.bounded_escape` and `LonelyRunner.OrbitEscape.escape` with their original assumptions. The Lonely Runner research record applies orbit escape with explicit hypotheses on the other runners. The full conjecture and its arbitrary-extra-speed hypothesis remain open. The doubling-map phenomenon is classical. [Original research PR #251064](https://github.com/lefttosolve2/open-math-agents/pull/251064) · [Pinned research source](https://github.com/ilakkmanoharan/LemmaPilot/blob/a4daf1af8da223eb0f934430f53766034dc8eff5/activity/lonely-runner/orbit_escape.lean) · [Will Merry, *Sixty Lectures of Dynamical Systems*, lecture 9](https://www2.math.ethz.ch/will-merry/files/Merry%20-%20Sixty%20Lectures%20of%20Dynamical%20Systems%20%282020%29.pdf#page=64)

GitHub Codespaces built `Mathlib.Analysis.Normed.Group.AddCircle` from Mathlib base `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` using Lean `4.37.0-rc2`, and accepted the audit with warnings treated as errors and implicit parameters disabled. The audited source blob is `a057cfdaf42d4bffc3424036a453ee096157dfd9`. [Audit source](LonelyCircleOrbitAudit.lean) · [Checked fork commit](https://github.com/ilakkmanoharan/mathlib4/commit/3eae74e6a928c86b0ca67833afb8512439025c4e) · [Upstream Mathlib PR #47400](https://github.com/leanprover-community/mathlib4/pull/47400)

```text
'AddCircle.exists_le_norm_pow_nsmul_of_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'AddCircle.exists_le_norm_pow_nsmul' depends on axioms: [propext, Classical.choice, Quot.sound]
'LonelyRunner.OrbitEscapeAudit.bounded_escape' depends on axioms: [propext, Classical.choice, Quot.sound]
'LonelyRunner.OrbitEscapeAudit.escape' depends on axioms: [propext, Classical.choice, Quot.sound]
```

To reproduce, use the checked fork commit in Codespaces, set `audit_dir` to the directory containing the companion source and run the following commands from the Mathlib checkout.

```sh
lake build Mathlib.Analysis.Normed.Group.AddCircle
lake env lean --root="$audit_dir" -DautoImplicit=false -DrelaxedAutoImplicit=false \
  -DwarningAsError=true "$audit_dir/LonelyCircleOrbitAudit.lean"
```

OpenAI Codex checked for overlapping library results, adapted the Lean source, built and replayed the proofs in Codespaces, and drafted the proof notes. The proposed change remains open for Mathlib review. [AI disclosure](https://github.com/leanprover-community/mathlib4/pull/47400#issuecomment-7733734245)
