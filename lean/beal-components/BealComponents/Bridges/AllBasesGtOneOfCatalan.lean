import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem all_bases_gt_one_of_catalan
    (noConsecutive : ∀ a c x z : Nat, 1 < a → 1 < c → 2 < x → 2 < z →
      a ^ x + 1 ≠ c ^ z)
    {a b c x y z : Nat} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hx : 2 < x) (hy : 2 < y) (hz : 2 < z)
    (heq : a ^ x + b ^ y = c ^ z) : 1 < a ∧ 1 < b ∧ 1 < c := by
  have hapos : 0 < a ^ x := Nat.pow_pos ha
  have hbpos : 0 < b ^ y := Nat.pow_pos hb
  have hc' : 1 < c := by
    by_cases hc1 : c = 1
    · simp [hc1] at heq
      omega
    · omega
  have hcz : 4 ≤ c ^ z := by
    have h2c : 2 ≤ c := by omega
    exact Nat.le_trans (Nat.pow_le_pow_left h2c 2)
      (Nat.pow_le_pow_right hc (by omega : 2 ≤ z))
  have hab : ¬ (a = 1 ∧ b = 1) := by
    rintro ⟨rfl, rfl⟩
    simp at heq
    omega
  refine ⟨?_, ?_, hc'⟩
  · by_cases ha1 : a = 1
    · have hb' : 1 < b := by omega
      exact False.elim (noConsecutive b c y z hb' hc' hy hz
        (by simpa [ha1, Nat.add_comm] using heq))
    · omega
  · by_cases hb1 : b = 1
    · have ha' : 1 < a := by omega
      exact False.elim (noConsecutive a c x z ha' hc' hx hz (by simpa [hb1] using heq))
    · omega

end BealResearch
