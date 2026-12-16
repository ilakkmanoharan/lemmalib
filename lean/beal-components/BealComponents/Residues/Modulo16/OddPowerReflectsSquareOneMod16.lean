import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.OddExponentResidueTable
import BealComponents.Residues.Modulo16.OddBasePowerPeriodMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem odd_power_reflects_square_one_mod16 {a n r : Nat}
    (ha : a % 2 = 1) (hn : n % 2 = 1)
    (hr : r = 1 ∨ r = 7 ∨ r = 9 ∨ r = 15) (heq : a ^ n % 16 = r) :
    a % 16 = r := by
  rw [odd_base_power_period_mod16 ha, Nat.pow_mod a (n % 4) 16] at heq
  have hrlt : r < 16 := by omega
  exact Internal.odd_exponent_residue_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    ⟨n % 4, Nat.mod_lt _ (by decide)⟩ ⟨r, hrlt⟩
    (by change n % 4 % 2 = 1; omega) hr heq

end BealResearch
