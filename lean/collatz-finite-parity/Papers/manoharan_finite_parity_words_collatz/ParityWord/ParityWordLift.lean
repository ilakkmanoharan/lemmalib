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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock.Bit
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityBit
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutLift

/-!
# ParityWordLift

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem parityWord_lift (k n q : ℕ) :
    parityWord k (n + 2 ^ k * q) = parityWord k n := by
  induction k generalizing n q with
  | zero => rfl
  | succ k ih =>
    rw [show 2 ^ (k + 1) * q = 2 * (2 ^ k * q) by rw [pow_succ]; ac_rfl]
    have hparity : parityBit (n + 2 * (2 ^ k * q)) = parityBit n := by
      simp only [parityBit, show (n + 2 * (2 ^ k * q)) % 2 = n % 2 by omega]
    simp only [parityWord, hparity, Papers.manoharan_finite_parity_words_collatz.Internal.shortcut_lift]
    rw [Nat.mul_left_comm (AffineBlock.bit (parityBit n)).multiplier, ih]

end Papers.manoharan_finite_parity_words_collatz
