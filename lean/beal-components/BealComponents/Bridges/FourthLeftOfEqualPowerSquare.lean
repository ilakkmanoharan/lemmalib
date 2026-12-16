import Init.Data.Nat.Coprime
import Init.Data.Int.Pow
import BealComponents.Bridges.IntOddPowerNeg
import BealComponents.Bridges.CastPowerSum

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem fourth_left_of_equal_power_square
    (noSquare : ∀ a b d : Int, ∀ n : Nat, 4 ≤ n →
      a.natAbs ≠ 0 → b.natAbs ≠ 0 → d.natAbs ≠ 0 →
      a.natAbs.Coprime b.natAbs → a.natAbs.Coprime d.natAbs →
      b.natAbs.Coprime d.natAbs → a ^ n + b ^ n ≠ d ^ 2)
    {a b w n : Nat} (hn : 4 ≤ n) (hodd : n % 2 = 1)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    b ^ n + w ^ 4 ≠ a ^ n := by
  intro h
  have heq := Internal.cast_power_sum h
  have hw' : w ^ 2 ≠ 0 := Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hw))
  apply noSquare (a : Int) (-(b : Int)) ((w ^ 2 : Nat) : Int) n hn
    (by simpa using ha) (by simpa using hb) (by simpa using hw')
    (by simpa using hab) (by simpa using Nat.Coprime.pow_right 2 haw)
    (by simpa using Nat.Coprime.pow_right 2 hbw)
  rw [Internal.int_odd_power_neg _ hodd, Int.natCast_pow, ← Int.pow_mul]
  change (a : Int) ^ n + -((b : Int) ^ n) = (w : Int) ^ 4
  omega

end BealResearch
