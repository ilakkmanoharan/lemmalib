import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Value
import CollatzArchive.ResiduePlateaus.Coefficient
import CollatzArchive.ResiduePlateaus.AllOdd
import CollatzArchive.ResiduePlateaus.ValueAdd
import CollatzArchive.ResiduePlateaus.LowerAfterSteps
import CollatzArchive.ResiduePlateaus.AllOddNoDescent
import CollatzArchive.ResiduePlateaus.EvenDepthPowerGap

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L89-L105
-/

namespace ResidueDescent

theorem plateauNoDescent (m k : ℕ) (hk : k ≤ 3*m) :
    2^(2*m)-1 ≤ value k (2^(2*m)-1) := by
  by_cases he : k ≤ 2*m
  · exact allOddNoDescent k (2*m) he
  · let j := k-2*m
    have hj : j ≤ m := by dsimp [j]; omega
    have hsplit : 2*m+j = k := by dsimp [j]; omega
    have ho : value (2*m) (2^(2*m)-1)=3^(2*m)-1 := by
      simpa using (allOdd (2*m) 1 (by decide)).1
    rw [← hsplit, value_add, ho]
    have hg : 2^j*(2^(2*m)-1) ≤ 3^(2*m)-1 :=
      (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hj)).trans
        (evenDepthPowerGap m)
    have hs := hg.trans (lowerAfterSteps j (3^(2*m)-1))
    by_contra! h
    exact (not_lt_of_ge hs) (Nat.mul_lt_mul_of_pos_left h (Nat.two_pow_pos _))

end ResidueDescent
