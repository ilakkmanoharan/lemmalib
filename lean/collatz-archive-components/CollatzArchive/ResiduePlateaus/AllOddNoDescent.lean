import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Value
import CollatzArchive.ResiduePlateaus.Coefficient
import CollatzArchive.ResiduePlateaus.AllOdd

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L67-L73
-/

namespace ResidueDescent

theorem allOddNoDescent (k d : ℕ) (hk : k ≤ d) :
    2^d-1 ≤ value k (2^d-1) := by
  have hpow : 2^d = 2^k*2^(d-k) := by rw [← pow_add, Nat.add_sub_of_le hk]
  have hfactor : 2^k ≤ 3^k := Nat.pow_le_pow_left (by decide) _
  conv_rhs => rw [hpow, (allOdd k (2^(d-k)) (Nat.two_pow_pos _)).1]
  exact Nat.sub_le_sub_right (hpow ▸ Nat.mul_le_mul_right (2^(d-k)) hfactor) 1

end ResidueDescent
