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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.NextParityFlip
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityBit
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordAppend
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordPrefix
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordReduce
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ResidueLiftChildren
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz

/-!
# ParityWordInjectiveBelow

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem parityWord_injective_below (k : ℕ) {m n : ℕ}
    (hm : m < 2 ^ k) (hn : n < 2 ^ k) (h : parityWord k m = parityWord k n) : m = n := by
  induction k generalizing m n with
  | zero => simp only [pow_zero] at hm hn; omega
  | succ k ih =>
    let p : ℕ := 2 ^ k
    have hp : 0 < p := by dsimp [p]; positivity
    have hprefix := congrArg (List.take k) h
    rw [parityWord_prefix _ _ _ (Nat.le_succ k), parityWord_prefix _ _ _ (Nat.le_succ k)]
      at hprefix
    have hres : m % p = n % p := by
      have hw : parityWord k (m % p) = parityWord k (n % p) := by
        simpa only [p, ← parityWord_reduce k m, ← parityWord_reduce k n] using hprefix
      exact ih (Nat.mod_lt m hp) (Nat.mod_lt n hp) hw
    have hbit : parityBit (shortcutCollatz^[k] m) = parityBit (shortcutCollatz^[k] n) := by
      rw [parityWord_append, parityWord_append, hprefix] at h
      have hs : [parityBit (shortcutCollatz^[k] m)] = [parityBit (shortcutCollatz^[k] n)] :=
        (List.append_right_inj (parityWord k n)).mp h
      exact (List.cons.inj hs).1
    have hml : m = m % p ∨ m = m % p + p :=
      residue_lift_children p m (by simpa only [p, pow_succ, Nat.mul_comm] using hm)
    have hnl : n = m % p ∨ n = m % p + p := by
      rw [hres]
      exact residue_lift_children p n (by simpa only [p, pow_succ, Nat.mul_comm] using hn)
    have hne : ∀ b : Bool, b ≠ !b := by intro b; cases b <;> decide
    rcases hml with hml | hml <;> rcases hnl with hnl | hnl
    · exact hml.trans hnl.symm
    · rw [hml, hnl] at hbit
      exact (hne _ (hbit.trans (next_parity_flip k (m % p)))).elim
    · rw [hml, hnl] at hbit
      exact (hne _ (hbit.symm.trans (next_parity_flip k (m % p)))).elim
    · exact hml.trans hnl.symm

end Papers.manoharan_finite_parity_words_collatz
