import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

/-- The second summand has even base. The symmetric cubic exception fixes the first base. -/
def H3 : Prop :=
  ∀ {p q a b w : ℕ}, p.Prime → q.Prime → 2 < p → p ≤ q →
    0 < a → 0 < b → 2 ≤ w →
    a.Coprime b → a.Coprime w → b.Coprime w →
    (2 ∣ b ∧ a % 2 = 1 ∧ w % 2 = 1 ∧ a % 8 = 1 ∧ 8 ∣ b ^ q) →
    (((4 ≤ q ∨ b % 4 = 0) ∧ a % 16 = 1) ∨ (q = 3 ∧ b % 4 = 2 ∧ a % 16 = 9)) →
    a ^ p + b ^ q ≠ w ^ 4

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
