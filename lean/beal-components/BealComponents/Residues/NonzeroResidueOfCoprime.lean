import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.nonzero_residue_of_coprime {a c m : Nat} (hm : 1 < m)
    (hac : a.Coprime c) (hc : c % m = 0) : a % m ≠ 0 := by
  intro ha
  have hg := Nat.dvd_gcd (Nat.dvd_of_mod_eq_zero ha) (Nat.dvd_of_mod_eq_zero hc)
  change a.gcd c = 1 at hac
  rw [hac] at hg
  have := Nat.le_of_dvd (by decide : 0 < 1) hg
  omega

end BealResearch
