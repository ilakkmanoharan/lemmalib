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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.DescentIffAffineInequality
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Margin
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordPrefix
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Survives

/-!
# SurvivesIffAllPrefixInequalities

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem survives_iff_all_prefix_inequalities (k n : ℕ) :
    Survives k n ↔ 2 ≤ n ∧ ∀ j ≤ k,
      margin ((parityWord k n).take j) * n ≤
        (affineCorrection ((parityWord k n).take j) : ℤ) := by
  constructor
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => ?_⟩
    rw [parityWord_prefix j k n hj]
    exact le_of_not_gt (fun h => (not_lt_of_ge (hs j hj))
      ((descent_iff_affine_inequality j n).mpr h))
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => le_of_not_gt (fun h => ?_)⟩
    have hmargin := hs j hj
    rw [parityWord_prefix j k n hj] at hmargin
    exact (not_lt_of_ge hmargin) ((descent_iff_affine_inequality j n).mp h)

end Papers.manoharan_finite_parity_words_collatz
