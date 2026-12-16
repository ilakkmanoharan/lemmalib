import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

theorem Internal.cubic_even_table : ∀ a : Fin 16,
    a.val % 2 = 0 → a.val ^ 3 % 16 = (if a.val % 4 = 2 then 8 else 0) := by decide

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
