# Initial congruence from a finite word of orbit residues

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Exact scope

`Int.modEq_pow_iff_iterate_modEq` concerns an endomap `f : ℤ → ℤ` and a nonzero integer modulus `m`. For any two states `u` and `v` that agree modulo `m`, assume there is an integer `a` coprime to `m` with `m * (f v - f u) = a * (v - u)`. Then, for every natural number `n`,

```lean
x ≡ y [ZMOD m ^ n] ↔ ∀ k < n, f^[k] x ≡ f^[k] y [ZMOD m]
```

For two starts that agree modulo `m`, their successors agree modulo `m ^ k` exactly when the starts agree modulo `m ^ (k + 1)`. In one direction, multiply the successor difference by `m` and cancel the unit multiplier modulo `m ^ (k + 1)`. In the other direction, multiply the initial difference by the unit and cancel the common nonzero factor `m` from the divisibility relation. Induction then combines the initial residue with the remaining orbit word.

This extracts the finite-prefix congruence lemma `RepeatedResidue.block_residues_iff` from the generalized repeated-factor research. The companion audit proves the exact original statement for arbitrary seed pairs and offset start times. It also checks the shortcut Collatz specialization with `m = 2`, where the multiplier is `1` on even inputs and `3` on odd inputs. The separate affine-gap characterization uses the finite-prefix lemma together with its affine coefficients. The formalization here establishes precisely the finite-prefix congruence. [Generalized source PR](https://github.com/ilakkmanoharan/open-math-agents/pull/7) · [Pinned generalized Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean) · [Earlier binary PR #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [Pinned binary Lean source](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzRepeatResidue.lean)

Mathlib already supplies `Int.ModEq` and the needed divisibility and coprimality cancellation. A focused search of Mathlib’s current source and PRs found the constituent APIs and no general finite-word equivalence. Classical binary residue coding comes from Terras and the 2-adic development by Bernstein and Lagarias. Matthews and Watts study generalized residue-affine maps. The downstream `lean-collatz` library already formalizes the binary parity-vector theorem on naturals. [Terras](https://doi.org/10.4064/aa-30-3-241-252) · [Bernstein and Lagarias](https://doi.org/10.4153/CJM-1996-060-x) · [Matthews and Watts](https://doi.org/10.4064/aa-43-2-167-175) · [Downstream binary formalization](https://github.com/opfromthestart/lean-collatz/blob/master/Collatz/TerrasMod.lean)

## Verification

GitHub Codespaces built `Mathlib.Dynamics.ResidueWord` on [Mathlib commit `28abb374316851c5ad0d846fde4dd78a8d818faf`](https://github.com/leanprover-community/mathlib4/commit/28abb374316851c5ad0d846fde4dd78a8d818faf) with Lean `4.37.0-rc2` (`97c12b4b3a30da846df0acb6ea9bedffa21428ea`). Both specializations passed with auto-implicit parameters disabled and warnings treated as errors. `lake exe mk_all --check` and `git diff --check` passed. The module source blob is `a52fa1283c73ebb504c614e1b9f6b51c09595783`.

```text
'Int.modEq_pow_iff_iterate_modEq' depends on axioms: [propext, Classical.choice, Quot.sound]
'shortcut_modEq_pow_iff_parity' depends on axioms: [propext, Classical.choice, Quot.sound]
'recover_block_residues_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Apply the [patch](residue-word.patch) in the pinned Mathlib checkout and run `lake build Mathlib.Dynamics.ResidueWord`. The [shortcut audit](ResidueWordAudit.lean) needs only the patched Mathlib. The [original-source audit](RepeatedResidueSpecializationAudit.lean) imports the [source formalization](../../work/tensor-geometry-roadmap/Formal/RepeatedResidue.lean) under the module name `OriginalRepeatedResidue`. Copy the three files to the Codespaces checkout root, using the name `OriginalRepeatedResidue.lean` for the source, and run:

```sh
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true ResidueWordAudit.lean
lake env lean -o OriginalRepeatedResidue.olean OriginalRepeatedResidue.lean
LEAN_PATH=. lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true RepeatedResidueSpecializationAudit.lean
```

OpenAI Codex inspected Mathlib’s API, wrote the Mathlib adaptation and companion audits, and ran the Codespaces checks.

Ilakkuvaselvi Manoharan reviewed the adaptation before submission. The upstream PR is open with the AI disclosure. [Mathlib PR #47372](https://github.com/leanprover-community/mathlib4/pull/47372)
