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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock.Comp
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineBlock.Identity
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.AffineCorrection
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWord
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ToAffineBlock
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ToAffineBlockAppend
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ToAffineBlockDenominator

/-!
# AffineCorrectionAppendBit

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

theorem affineCorrection_append_bit (w : ParityWord) (b : Bool) :
    affineCorrection (w ++ [b]) =
      (if b then 3 else 1) * affineCorrection w + 2 ^ w.length * (if b then 1 else 0) := by
  simp [affineCorrection, toAffineBlock_append, toAffineBlock, AffineBlock.comp,
    AffineBlock.bit, AffineBlock.identity, toAffineBlock_denominator]

end Papers.manoharan_finite_parity_words_collatz
