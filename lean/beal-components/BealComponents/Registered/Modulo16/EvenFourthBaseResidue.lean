import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Residues.Modulo16.OddBasePowerPeriodMod16
import BealComponents.Registered.Modulo16.OddPairMod16Table

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

theorem Internal.even_fourth_base_residue {a b p q : ℕ}
    (ha : a % 2 = 1) (hb : b % 2 = 1) (hp : p % 2 = 1) (hq : q % 2 = 1)
    (hsum : 16 ∣ a ^ p + b ^ q) :
    b % 16 = (16 - (a % 16) ^ ((p % 4) * (q % 4)) % 16) % 16 := by
  have hpa := (BealResearch.odd_base_power_period_mod16 (n := p) ha).trans (Nat.pow_mod a (p % 4) 16)
  have hqb := (BealResearch.odd_base_power_period_mod16 (n := q) hb).trans (Nat.pow_mod b (q % 4) 16)
  have hmod := Nat.mod_eq_zero_of_dvd hsum
  rw [Nat.add_mod, hpa, hqb, ← Nat.add_mod] at hmod
  exact Internal.odd_pair_mod16_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    ⟨b % 16, Nat.mod_lt _ (by decide)⟩ ⟨p % 4, Nat.mod_lt _ (by decide)⟩
    ⟨q % 4, Nat.mod_lt _ (by decide)⟩
    (by change a % 16 % 2 = 1; omega) (by change b % 16 % 2 = 1; omega)
    (by change p % 4 % 2 = 1; omega) (by change q % 4 % 2 = 1; omega) hmod

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
