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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordInjectiveBelow
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordReduce

/-!
# ParityEqIffModEq

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem parity_eq_iff_modEq (k m n : ℕ) :
    parityWord k m = parityWord k n ↔ m ≡ n [MOD 2 ^ k] := by
  change _ ↔ m % 2 ^ k = n % 2 ^ k
  rw [parityWord_reduce k m, parityWord_reduce k n]
  have hp : 0 < (2 : ℕ) ^ k := by positivity
  exact ⟨parityWord_injective_below k (Nat.mod_lt m hp) (Nat.mod_lt n hp),
    congrArg (parityWord k)⟩

end Papers.manoharan_finite_parity_words_collatz
