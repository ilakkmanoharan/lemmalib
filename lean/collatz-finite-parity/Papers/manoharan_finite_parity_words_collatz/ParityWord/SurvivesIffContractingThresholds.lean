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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.DescentThreshold
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Margin
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.NoncontractingWordNoDescent
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordPrefix
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Survives

/-!
# SurvivesIffContractingThresholds

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem survives_iff_contracting_thresholds (k n : ℕ) :
    Survives k n ↔ 2 ≤ n ∧ ∀ j ≤ k,
      0 < margin ((parityWord k n).take j) →
        (n : ℤ) ≤ (affineCorrection ((parityWord k n).take j) : ℤ) /
          margin ((parityWord k n).take j) := by
  constructor
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => ?_⟩
    rw [parityWord_prefix j k n hj]
    intro hpos
    exact le_of_not_gt (fun h => (not_lt_of_ge (hs j hj)) ((descent_threshold j n hpos).mpr h))
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => ?_⟩
    by_cases hpos : 0 < margin (parityWord j n)
    · have hbound := hs j hj
      rw [parityWord_prefix j k n hj] at hbound
      exact le_of_not_gt (fun h => (not_lt_of_ge (hbound hpos)) ((descent_threshold j n hpos).mp h))
    · exact noncontracting_word_no_descent j n (le_of_not_gt hpos)

end Papers.manoharan_finite_parity_words_collatz
