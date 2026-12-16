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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock.CompSpec
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock.Identity
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineCorrection
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCleared
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ToAffineBlock

/-!
# ParityWordAffine

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem parityWord_affine (k n : ℕ) :
    (toAffineBlock (parityWord k n)).denominator * shortcutCollatz^[k] n =
      (toAffineBlock (parityWord k n)).multiplier * n + affineCorrection (parityWord k n) := by
  unfold affineCorrection
  induction k generalizing n with
  | zero => simp [parityWord, toAffineBlock, AffineBlock.identity]
  | succ k ih =>
    simp only [parityWord, toAffineBlock, iterate_succ_apply]
    exact AffineBlock.comp_spec _ _ _ _ _ (Papers.manoharan_finite_parity_words_collatz.Internal.shortcut_cleared n) (ih (shortcutCollatz n))

end Papers.manoharan_finite_parity_words_collatz
