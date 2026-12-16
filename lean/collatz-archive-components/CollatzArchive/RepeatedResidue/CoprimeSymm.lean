import CollatzArchive.RepeatedResidue.Coprime

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L15-L18
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem Coprime.symm {a b : ℤ} (h : Coprime a b) : Coprime b a := by
  obtain ⟨u, v, huv⟩ := h
  exact ⟨v, u, by simpa [Int.add_comm] using huv⟩

end RepeatedResidue
