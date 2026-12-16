import Init.Data.Nat.Coprime
import Init.Data.Int.Pow
import BealComponents.Bridges.SignedExclusion
import BealComponents.Bridges.IntOddPowerNeg
import BealComponents.Bridges.CastPowerSum

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem positive_placements_of_signed {p q r a b w : Nat}
    (hp : p % 2 = 1) (hq : q % 2 = 1) (noSigned : SignedExclusion p q r)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    (a ^ p + b ^ q ≠ w ^ r) ∧ (a ^ p + w ^ r ≠ b ^ q) ∧
      (b ^ q + w ^ r ≠ a ^ p) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have heq := Internal.cast_power_sum h
    apply noSigned (-(a : Int)) (-(b : Int)) (w : Int)
      (by simpa using ha) (by simpa using hb) (by simpa using hw)
      (by simpa using hab) (by simpa using haw) (by simpa using hbw)
    rw [Internal.int_odd_power_neg _ hp, Internal.int_odd_power_neg _ hq]
    omega
  · intro h
    have heq := Internal.cast_power_sum h
    apply noSigned (a : Int) (-(b : Int)) (w : Int)
      (by simpa using ha) (by simpa using hb) (by simpa using hw)
      (by simpa using hab) (by simpa using haw) (by simpa using hbw)
    rw [Internal.int_odd_power_neg _ hq]
    omega
  · intro h
    have heq := Internal.cast_power_sum h
    apply noSigned (-(a : Int)) (b : Int) (w : Int)
      (by simpa using ha) (by simpa using hb) (by simpa using hw)
      (by simpa using hab) (by simpa using haw) (by simpa using hbw)
    rw [Internal.int_odd_power_neg _ hp]
    omega

end BealResearch
