import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L74-L88
-/

namespace ResidueDescent

theorem evenDepthPowerGap (m : ℕ) :
    2^m*(2^(2*m)-1) ≤ 3^(2*m)-1 := by
  have h8 : 2^m*2^(2*m)=8^m := by
    rw [pow_mul, ← mul_pow]
    rfl
  have h9 : 3^(2*m)=9^m := by rw [pow_mul]; rfl
  have h89 : 8^m ≤ 9^m := Nat.pow_le_pow_left (by decide) _
  have hp : 0 < 2^m := Nat.two_pow_pos _
  have hx : 2^m*(2^(2*m)-1)+2^m=8^m := by
    rw [← h8, ← Nat.mul_succ]
    congr 1
    have := Nat.two_pow_pos (2*m)
    omega
  omega

end ResidueDescent
