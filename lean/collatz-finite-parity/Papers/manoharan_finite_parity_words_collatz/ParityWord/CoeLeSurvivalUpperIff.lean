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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineCorrection
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Margin
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.SurvivalUpper

/-!
# CoeLeSurvivalUpperIff

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem coe_le_survivalUpper_iff (w : ParityWord) (n : ℕ) :
    ((n : ℤ) : WithTop ℤ) ≤ survivalUpper w ↔
      ∀ j ≤ w.length, 0 < margin (w.take j) →
        (n : ℤ) ≤ (affineCorrection (w.take j) : ℤ) / margin (w.take j) := by
  unfold survivalUpper
  rw [Finset.le_inf_iff]
  constructor
  · intro h j hj hpos
    have hbound := h j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
    rw [ite_eq_left hpos] at hbound
    exact WithTop.coe_le_coe.mp hbound
  · intro h j hj
    by_cases hpos : 0 < margin (w.take j)
    · rw [ite_eq_left hpos]
      exact WithTop.coe_le_coe.mpr (h j (Nat.le_of_lt_succ (Finset.mem_range.mp hj)) hpos)
    · rw [ite_eq_right hpos]
      exact le_top

end Papers.manoharan_finite_parity_words_collatz
