import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.FourthMod16
import BealComponents.Residues.Modulo16.OddBasePowerPeriodMod16
import BealComponents.Residues.Modulo16.OddPairMod16Table

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem mixed_fourth_mod16_of_even_fourth_base {a b w p q : Nat}
    (ha : a % 2 = 1) (hb : b % 2 = 1) (hw : w % 2 = 0)
    (hp : p % 2 = 1) (hq : q % 2 = 1) :
    (a ^ p + b ^ q = w ^ 4 →
      b % 16 = (16 - (a % 16) ^ ((p % 4) * (q % 4)) % 16) % 16) ∧
    (b ^ q + w ^ 4 = a ^ p →
      b % 16 = (a % 16) ^ ((p % 4) * (q % 4)) % 16) := by
  have hfour := (fourth_mod16 w).trans hw
  have hpa := (odd_base_power_period_mod16 (n := p) ha).trans (Nat.pow_mod a (p % 4) 16)
  have hqb := (odd_base_power_period_mod16 (n := q) hb).trans (Nat.pow_mod b (q % 4) 16)
  have htable := Internal.odd_pair_mod16_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    ⟨b % 16, Nat.mod_lt _ (by decide)⟩ ⟨p % 4, Nat.mod_lt _ (by decide)⟩
    ⟨q % 4, Nat.mod_lt _ (by decide)⟩
    (by change a % 16 % 2 = 1; omega) (by change b % 16 % 2 = 1; omega)
    (by change p % 4 % 2 = 1; omega) (by change q % 4 % 2 = 1; omega)
  constructor
  · intro heq
    apply htable.1
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hpa, hqb, hfour, ← Nat.add_mod] at h
    exact h
  · intro heq
    apply htable.2
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hqb, hfour, hpa] at h
    simpa using h.symm

end BealResearch
