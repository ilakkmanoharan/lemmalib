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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.CoeLeSurvivalUpperIff
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityEqIffModEq
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.SurvivalUpper
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Survives
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.SurvivesIffContractingThresholds

/-!
# SurvivesInResidueInterval

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

/-- The surviving seeds that realize one word form a bounded or unbounded residue interval. -/
theorem survives_in_residue_interval (k n r : ℕ) (w : ParityWord)
    (hw : w.length = k) (hr : parityWord k r = w) :
    (Survives k n ∧ parityWord k n = w) ↔
      n ≡ r [MOD 2 ^ k] ∧ 2 ≤ n ∧ ((n : ℤ) : WithTop ℤ) ≤ survivalUpper w := by
  constructor
  · rintro ⟨hs, hword⟩
    have hb := (survives_iff_contracting_thresholds k n).mp hs
    refine ⟨(parity_eq_iff_modEq k n r).mp (hword.trans hr.symm), hb.1,
      (coe_le_survivalUpper_iff w n).mpr ?_⟩
    intro j hj
    have hprefix := hb.2 j (hj.trans_eq hw)
    rw [hword] at hprefix
    exact hprefix
  · rintro ⟨hmod, hn, hbound⟩
    have hword := ((parity_eq_iff_modEq k n r).mpr hmod).trans hr
    refine ⟨(survives_iff_contracting_thresholds k n).mpr ⟨hn, ?_⟩, hword⟩
    intro j hj
    rw [hword]
    exact (coe_le_survivalUpper_iff w n).mp hbound j (hj.trans_eq hw.symm)

-- The paper's word 10 descends at seed 5.
example : parityWord 2 5 = [true, false] ∧ shortcutCollatz^[2] 5 < 5 := by decide

-- The distinct seed 3 survives two steps and realizes 11.
example : Survives 2 3 ∧ parityWord 2 3 = [true, true] := by
  refine ⟨⟨by decide, ?_⟩, by decide⟩
  intro j hj
  have h : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases h with rfl | rfl | rfl <;> decide

end Papers.manoharan_finite_parity_words_collatz
