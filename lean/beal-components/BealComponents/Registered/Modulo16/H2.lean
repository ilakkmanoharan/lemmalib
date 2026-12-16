import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

/-- The first summand has even base. The other base is fixed modulo 16 by the cubic exception. -/
def H2 : Prop :=
  ∀ {p q a b w : ℕ}, p.Prime → q.Prime → 2 < p → p ≤ q →
    0 < a → 0 < b → 2 ≤ w →
    a.Coprime b → a.Coprime w → b.Coprime w →
    (2 ∣ a ∧ b % 2 = 1 ∧ w % 2 = 1 ∧ b % 8 = 1 ∧ 8 ∣ a ^ p) →
    (((4 ≤ p ∨ a % 4 = 0) ∧ b % 16 = 1) ∨ (p = 3 ∧ a % 4 = 2 ∧ b % 16 = 9)) →
    a ^ p + b ^ q ≠ w ^ 4

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
