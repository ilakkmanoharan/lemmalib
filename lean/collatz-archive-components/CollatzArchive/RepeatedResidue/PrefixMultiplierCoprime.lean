import CollatzArchive.RepeatedResidue.Coprime
import CollatzArchive.RepeatedResidue.CoprimeMulLeft
import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState
import CollatzArchive.RepeatedResidue.SystemPrefixMultiplier

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L128-L133
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem prefix_multiplier_coprime (S : System) (seed : ℤ) (k : ℕ) :
    Coprime (S.prefixMultiplier seed k) S.modulus := by
  induction k with
  | zero => exact ⟨1, 0, by simp [System.prefixMultiplier]⟩
  | succ k ih => exact (S.coprime _).mul_left ih

end RepeatedResidue
