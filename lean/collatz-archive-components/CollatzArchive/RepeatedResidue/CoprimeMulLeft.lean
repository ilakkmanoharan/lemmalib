import CollatzArchive.RepeatedResidue.Coprime

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L19-L27
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem Coprime.mul_left {a b m : ℤ} (ha : Coprime a m) (hb : Coprime b m) :
    Coprime (a * b) m := by
  obtain ⟨u, v, huv⟩ := ha
  obtain ⟨s, t, hst⟩ := hb
  refine ⟨u * s, u * a * t + v * s * b + v * t * m, ?_⟩
  calc
    _ = (u * a + v * m) * (s * b + t * m) := by grind
    _ = 1 := by rw [huv, hst, Int.one_mul]

end RepeatedResidue
