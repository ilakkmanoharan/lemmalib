import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R1_H1_R1

/-- `C^p ≡ 0, 7, 8, 11 (mod 13)`, excluded modulo `13`. -/
def H3 : Prop := ∀ A B C p : ℕ, A ≠ 0 → B ≠ 0 → C ≠ 0 → 2 < p → p.Prime → A.Coprime B →
    (C ^ p % 13 = 0 ∨ C ^ p % 13 = 7 ∨ C ^ p % 13 = 8 ∨ C ^ p % 13 = 11) → A ^ 4 + B ^ 4 ≠ C ^ p

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R1_H1_R1
