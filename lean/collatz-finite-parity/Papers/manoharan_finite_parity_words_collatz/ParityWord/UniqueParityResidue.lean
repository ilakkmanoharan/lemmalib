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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordInjectiveBelow
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordLift
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordSuccSnoc
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz

/-!
# UniqueParityResidue

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem unique_parity_residue (k : ℕ) (w : ParityWord) (hw : w.length = k) :
    ∃! r, r < 2 ^ k ∧ parityWord k r = w := by
  suffices h : ∃ r, r < 2 ^ k ∧ parityWord k r = w by
    obtain ⟨r, hr⟩ := h
    exact ⟨r, hr, fun n hn => parityWord_injective_below k hn.1 hr.1 (hn.2.trans hr.2.symm)⟩
  induction k generalizing w with
  | zero =>
    have he : w = [] := List.eq_nil_of_length_eq_zero hw
    exact ⟨0, by decide, by rw [he]; rfl⟩
  | succ k ih =>
    have htake : (w.take k).length = k := by
      rw [List.length_take, hw, Nat.min_eq_left (Nat.le_succ k)]
    have hdrop : (w.drop k).length = 1 := by simp [hw]
    obtain ⟨b, hb⟩ := List.length_eq_one_iff.mp hdrop
    have hword : w.take k ++ [b] = w := by
      rw [← hb]
      exact List.take_append_drop k w
    obtain ⟨r, hr, hpar⟩ := ih _ htake
    by_cases hbit : parityBit (shortcutCollatz^[k] r) = b
    · refine ⟨r, ?_, ?_⟩
      · rw [pow_succ]
        omega
      · rw [Papers.manoharan_finite_parity_words_collatz.Internal.parityWord_succ_snoc, hpar, hbit, hword]
    · refine ⟨r + 2 ^ k, ?_, ?_⟩
      · rw [pow_succ]
        omega
      · have hother : (!(parityBit (shortcutCollatz^[k] r))) = b := by
          generalize hlast : parityBit (shortcutCollatz^[k] r) = a at hbit ⊢
          cases a <;> cases b <;> simp_all
        rw [Papers.manoharan_finite_parity_words_collatz.Internal.parityWord_succ_snoc, next_parity_flip, hother]
        have hl : parityWord k (r + 2 ^ k) = parityWord k r := by
          simpa only [Nat.mul_one] using parityWord_lift k r 1
        rw [hl, hpar, hword]

end Papers.manoharan_finite_parity_words_collatz
