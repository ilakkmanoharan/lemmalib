/-
Copyright 2026 Ilakkuvaselvi Manoharan.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan

Based on Ilakkuvaselvi Manoharan, Finite Parity Words and Exact Descent Tests
for Shortcut Collatz, version 1, https://doi.org/10.5281/zenodo.25266004.
The source manuscript is licensed CC BY 4.0. OpenAI Codex assisted this adaptation.
-/

module

public import Mathlib.Algebra.Order.Ring.Int
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Range
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Logic.Function.Iterate
public import Mathlib.Order.WithBot
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Order
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# ResidueLiftChildren

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem residue_lift_children (p n : ℕ) (hn : n < 2 * p) :
    n = n % p ∨ n = n % p + p := by
  by_cases hp : n < p
  · exact Or.inl (Nat.mod_eq_of_lt hp).symm
  · right
    have hsub : n - p < p := by omega
    have he : n = n - p + p := by omega
    have hm : n % p = (n - p) % p := by
      conv_lhs => rw [he]
      simp
    rw [hm, Nat.mod_eq_of_lt hsub]
    exact he

end Papers.manoharan_finite_parity_words_collatz
