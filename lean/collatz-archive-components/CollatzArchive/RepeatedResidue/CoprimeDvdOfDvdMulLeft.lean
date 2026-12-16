import CollatzArchive.RepeatedResidue.Coprime

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L28-L37
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem Coprime.dvd_of_dvd_mul_left {m a x : ℤ} (h : Coprime m a)
    (hd : m ∣ a * x) : m ∣ x := by
  obtain ⟨v, u, hvu⟩ := h
  obtain ⟨q, hq⟩ := hd
  refine ⟨v * x + u * q, ?_⟩
  calc
    x = (v * m + u * a) * x := by rw [hvu, Int.one_mul]
    _ = v * m * x + u * (a * x) := by grind
    _ = _ := by rw [hq]; grind

end RepeatedResidue
