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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.IterateEqAffineWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.Margin
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.OddCount
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordLength
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz

/-!
# DescentIffAffineInequality

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem descent_iff_affine_inequality (k n : ℕ) :
    shortcutCollatz^[k] n < n ↔
      (affineCorrection (parityWord k n) : ℤ) < margin (parityWord k n) * n := by
  let D : ℤ := 2 ^ k
  let A : ℤ := 3 ^ oddCount (parityWord k n)
  let B : ℤ := affineCorrection (parityWord k n)
  have h : D * (shortcutCollatz^[k] n : ℤ) = A * n + B := by
    dsimp [D, A, B]
    exact_mod_cast iterate_eq_affine_word k n
  have hp : 0 < D := by dsimp [D]; positivity
  rw [margin, parityWord_length]
  change _ ↔ B < (D - A) * n
  constructor
  · intro hn
    have hn' : (shortcutCollatz^[k] n : ℤ) < (n : ℤ) := by exact_mod_cast hn
    have hmul := Int.mul_lt_mul_of_pos_left hn' hp
    rw [h] at hmul
    linarith [sub_mul D A (n : ℤ)]
  · intro hmargin
    by_contra! hn
    have hn' : (n : ℤ) ≤ (shortcutCollatz^[k] n : ℤ) := by exact_mod_cast hn
    have hmul := Int.mul_le_mul_of_nonneg_left hn' (Int.le_of_lt hp)
    rw [h] at hmul
    linarith [sub_mul D A (n : ℤ)]

end Papers.manoharan_finite_parity_words_collatz
