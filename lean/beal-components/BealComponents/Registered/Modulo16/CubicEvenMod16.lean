import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Registered.Modulo16.CubicEvenTable

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

theorem Internal.cubic_even_mod16 {a : ℕ} (ha : a % 2 = 0) :
    a ^ 3 % 16 = (if a % 4 = 2 then 8 else 0) := by
  rw [Nat.pow_mod a 3 16]
  have h := Internal.cubic_even_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    (by change a % 16 % 2 = 0; omega)
  change (a % 16) ^ 3 % 16 = (if a % 16 % 4 = 2 then 8 else 0) at h
  rwa [show a % 16 % 4 = a % 4 by omega] at h

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
