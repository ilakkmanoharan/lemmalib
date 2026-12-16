import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem square_progression_of_darmon_merel
    (noProgression : ∀ a b c n : Nat, 3 ≤ n →
      0 < a → 0 < b → 0 < c → a ≠ b →
      a.Coprime b → a.Coprime c → b.Coprime c →
      a ^ n + b ^ n ≠ 2 * c ^ n)
    {u v w p : Nat} (hp : 3 ≤ p) (hv : 0 < v) (hvu : v < u) (hw : 0 < w)
    (huv : u.Coprime v) (huw : u.Coprime w) (hvw : v.Coprime w) :
    (u ^ 2) ^ p + (v ^ 2) ^ p ≠ 2 * w ^ p := by
  have hu := Nat.lt_trans hv hvu
  have hsq : v ^ 2 < u ^ 2 := Nat.pow_lt_pow_left hvu (by decide)
  exact noProgression (u ^ 2) (v ^ 2) w p hp
    (Nat.pow_pos hu) (Nat.pow_pos hv) hw (Nat.ne_of_gt hsq)
    (Nat.Coprime.pow 2 2 huv) (Nat.Coprime.pow_left 2 huw) (Nat.Coprime.pow_left 2 hvw)

end BealResearch
