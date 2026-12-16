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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.IterateLift
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.OddCount
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityBit
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ThreePowModTwo

/-!
# NextParityFlip

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem next_parity_flip (k n : ℕ) :
    parityBit (shortcutCollatz^[k] (n + 2 ^ k)) =
      !(parityBit (shortcutCollatz^[k] n)) := by
  rw [show n + 2 ^ k = n + 2 ^ k * 1 by simp, iterate_lift, Nat.mul_one]
  let x := shortcutCollatz^[k] n
  let a := 3 ^ oddCount (parityWord k n)
  change parityBit (x + a) = !parityBit x
  have ha : a % 2 = 1 := Papers.manoharan_finite_parity_words_collatz.Internal.three_pow_mod_two _
  by_cases he : x % 2 = 0
  · have hf : (x + a) % 2 ≠ 0 := by omega
    simp [parityBit, he, hf]
  · have hf : (x + a) % 2 = 0 := by omega
    simp [parityBit, he, hf]

end Papers.manoharan_finite_parity_words_collatz
