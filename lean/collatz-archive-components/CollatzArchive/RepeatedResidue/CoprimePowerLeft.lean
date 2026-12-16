import CollatzArchive.RepeatedResidue.Coprime
import CollatzArchive.RepeatedResidue.CoprimeMulLeft

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L60-L65
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem coprime_power_left {a b : ℤ} (coprime : Coprime a b) (k : ℕ) :
    Coprime (a ^ k) b := by
  induction k with
  | zero => exact ⟨1, 0, by simp⟩
  | succ k ih => rw [Int.pow_succ]; exact ih.mul_left coprime

end RepeatedResidue
