import Init
import Formal.OddWindowArithmetic.Quota.RatioMargin

/-!
# Quota · RatioMarginAt

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem Internal.ratio_margin_at (M : Nat) (hM : 500 ≤ M) :
    2 * (3 * M + 1) ^ 756 ≤ 2 ^ 1200 * M ^ 756 := by
  have hcross : 500 * (3 * M + 1) ≤ 1501 * M := by omega
  have hpow := Nat.pow_le_pow_left hcross 756
  have hscaled : (2 * (3 * M + 1) ^ 756) * 500 ^ 756 ≤
      (2 ^ 1200 * M ^ 756) * 500 ^ 756 := by
    calc
      _ = 2 * (500 * (3 * M + 1)) ^ 756 := by rw [Nat.mul_pow]; ac_rfl
      _ ≤ 2 * (1501 * M) ^ 756 := Nat.mul_le_mul_left _ hpow
      _ = (2 * 1501 ^ 756) * M ^ 756 := by rw [Nat.mul_pow, Nat.mul_assoc]
      _ ≤ (2 ^ 1200 * 500 ^ 756) * M ^ 756 := Nat.mul_le_mul_right _ ratio_margin
      _ = _ := by ac_rfl
  exact Nat.le_of_mul_le_mul_right hscaled (Nat.pow_pos (by decide))

end CollatzOddArithmetic
