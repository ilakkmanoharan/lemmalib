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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ShortcutCollatz

/-!
# NoncontractingWordNoDescent

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem noncontracting_word_no_descent (k n : ℕ) (h : margin (parityWord k n) ≤ 0) :
    n ≤ shortcutCollatz^[k] n := by
  apply le_of_not_gt
  intro hdesc
  have hlt := (descent_iff_affine_inequality k n).mp hdesc
  have hmul := mul_nonpos_of_nonpos_of_nonneg h (show 0 ≤ (n : ℤ) by positivity)
  have hcorr : (0 : ℤ) ≤ affineCorrection (parityWord k n) := by positivity
  omega

end Papers.manoharan_finite_parity_words_collatz
