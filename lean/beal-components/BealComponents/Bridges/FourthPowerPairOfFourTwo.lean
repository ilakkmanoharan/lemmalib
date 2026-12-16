import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem fourth_power_pair_of_four_two
    (fourTwo : ∀ a b c n : Nat, 4 ≤ n → a ≠ 0 → b ≠ 0 → c ≠ 0 →
      a.Coprime b → a.Coprime c → b.Coprime c → a ^ 4 + b ^ 2 ≠ c ^ n)
    {a b c n : Nat} (hn : 4 ≤ n) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hab : a.Coprime b) (hac : a.Coprime c) (hbc : b.Coprime c) :
    a ^ 4 + b ^ 4 ≠ c ^ n := by
  have h := fourTwo a (b ^ 2) c n hn ha (Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hb))) hc
    (Nat.Coprime.pow_right 2 hab) hac (Nat.Coprime.pow_left 2 hbc)
  simpa only [← Nat.pow_mul, show 2 * 2 = 4 by decide] using h

end BealResearch
