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
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.ParityWordLength
public import Papers.manoharan_finite_parity_words_collatz.ParityWord.UniqueParityResidue

/-!
# ParityResidueEquiv

Collatz research modules extracted from `Papers.manoharan_finite_parity_words_collatz.ParityWord`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_finite_parity_words_collatz

/-- The length-`k` Boolean words are in bijection with the residues modulo `2^k`. -/
@[expose] noncomputable def parityResidueEquiv (k : ℕ) :
    Fin (2 ^ k) ≃ {w : ParityWord // w.length = k} := by
  refine Equiv.ofBijective (fun r => ⟨parityWord k r, parityWord_length k r⟩) ⟨?_, ?_⟩
  · intro r s h
    exact Fin.ext (parityWord_injective_below k r.isLt s.isLt (congrArg Subtype.val h))
  · intro w
    obtain ⟨r, hr, _⟩ := unique_parity_residue k w.val w.property
    exact ⟨⟨r, hr.1⟩, Subtype.ext hr.2⟩

end Papers.manoharan_finite_parity_words_collatz
