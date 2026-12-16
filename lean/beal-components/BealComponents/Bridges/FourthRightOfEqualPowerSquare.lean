import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem fourth_right_of_equal_power_square
    (noSquare : ∀ a b d n : Nat, 4 ≤ n → a ≠ 0 → b ≠ 0 → d ≠ 0 →
      a.Coprime b → a.Coprime d → b.Coprime d → a ^ n + b ^ n ≠ d ^ 2)
    {a b w n : Nat} (hn : 4 ≤ n) (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    a ^ n + b ^ n ≠ w ^ 4 := by
  have h := noSquare a b (w ^ 2) n hn ha hb
    (Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hw))) hab
    (Nat.Coprime.pow_right 2 haw) (Nat.Coprime.pow_right 2 hbw)
  simpa only [← Nat.pow_mul, show 2 * 2 = 4 by decide] using h

end BealResearch
