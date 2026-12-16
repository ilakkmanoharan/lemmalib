import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.PositiveFinsetGcd

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem common_prime_iff_gcd_gt_one {a b c : ℕ} (ha : a ≠ 0) :
    (∃ p : ℕ, Nat.Prime p ∧ p ∣ a ∧ p ∣ b ∧ p ∣ c) ↔
      1 < Finset.gcd {a, b, c} id := by
  constructor
  · rintro ⟨p, hp, hpa, hpb, hpc⟩
    have hd : p ∣ Finset.gcd {a, b, c} id := by
      apply Finset.dvd_gcd
      intro u hu
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl | rfl
      · exact hpa
      · exact hpb
      · exact hpc
    exact lt_of_lt_of_le hp.one_lt (Nat.le_of_dvd (Internal.positive_finset_gcd ha) hd)
  · intro hg
    let g := Finset.gcd {a, b, c} id
    have hg' : 1 < g := hg
    have hp := Nat.minFac_prime (n := g) (by omega)
    have hd := Nat.minFac_dvd g
    have hga : g ∣ a := Finset.gcd_dvd (by simp)
    have hgb : g ∣ b := Finset.gcd_dvd (by simp)
    have hgc : g ∣ c := Finset.gcd_dvd (by simp)
    exact ⟨g.minFac, hp, dvd_trans hd hga, dvd_trans hd hgb, dvd_trans hd hgc⟩

end BealResearch
