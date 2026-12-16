

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L13-L14
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

def Coprime (a b : ℤ) : Prop := ∃ u v : ℤ, u * a + v * b = 1

end RepeatedResidue
