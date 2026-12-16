import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.Admissible

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem exists_admissible_dvd (n : ℕ) (hn : 2 < n) :
    ∃ d, Admissible d ∧ d ∣ n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hfour : 4 ∣ n
    · exact ⟨4, Or.inl rfl, hfour⟩
    have hp := Nat.minFac_prime (n := n) (by omega)
    by_cases htwo : n.minFac = 2
    · have hd : 2 ∣ n := htwo ▸ Nat.minFac_dvd n
      obtain ⟨k, hk⟩ := hd
      have hkgt : 2 < k := by
        by_contra h
        have : k = 2 := by omega
        exact hfour ⟨1, by omega⟩
      obtain ⟨d, had, hd⟩ := ih k (by omega) hkgt
      exact ⟨d, had, dvd_trans hd ⟨2, by omega⟩⟩
    · exact ⟨n.minFac, Or.inr ⟨hp, by have := hp.two_le; omega⟩, Nat.minFac_dvd n⟩

end BealResearch
