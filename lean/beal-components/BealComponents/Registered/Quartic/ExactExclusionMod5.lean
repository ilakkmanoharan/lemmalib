import BealComponents.Registered.ParentQuartic.H2
import BealComponents.Registered.Quartic.ResiduesMod5

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch.QuarticResidues

theorem registered_mod_5_exclusion : OMA.R_BealConjecture_beal_conjecture_R1_H2_R1_H1_R1.H2 := by
  intro a b _ _ _ _ _ _ _ hab h he
  rw [← he, Nat.add_mod, Nat.pow_mod a, Nat.pow_mod b] at h
  obtain ⟨ha,hb⟩ : a % 5 = 0 ∧ b % 5 = 0 := zero_quartic_residues_mod_5
    ⟨a % 5, by omega⟩ ⟨b % 5, by omega⟩ h
  have := Nat.dvd_gcd (by omega : 5 ∣ a) (by omega : 5 ∣ b)
  change a.gcd b = 1 at hab
  omega


end BealResearch.QuarticResidues
