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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock.Comp

/-!
# AffineBlock · CompSpec

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz.AffineBlock

theorem comp_spec (u v : AffineBlock) (x y z : ℕ)
    (hu : u.denominator * y = u.multiplier * x + u.correction)
    (hv : v.denominator * z = v.multiplier * y + v.correction) :
    (u.comp v).denominator * z = (u.comp v).multiplier * x + (u.comp v).correction := by
  calc
    _ = u.denominator * (v.denominator * z) := by
      simp only [comp]
      ring
    _ = v.multiplier * (u.denominator * y) + u.denominator * v.correction := by rw [hv]; ring
    _ = _ := by rw [hu]; simp only [comp]; ring

end Papers.manoharan_finite_parity_words_collatz.AffineBlock
