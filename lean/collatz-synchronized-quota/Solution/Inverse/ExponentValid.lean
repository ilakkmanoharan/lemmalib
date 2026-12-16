module

public import Init
public import Solution.Inverse.Exponent

/-!
# Inverse · ExponentValid

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.exponent_valid {x : Nat} (hx : x % 3 ≠ 0) (side : Bool) :
    let p := exponent x side
    1 ≤ p ∧ p ≤ 6 ∧ (2 ^ p * x % 9 = 4 ∨ 2 ^ p * x % 9 = 7) := by
  have h := Nat.mod_add_div x 9
  have hr : x % 9 = 1 ∨ x % 9 = 2 ∨ x % 9 = 4 ∨ x % 9 = 5 ∨
      x % 9 = 7 ∨ x % 9 = 8 := by omega
  cases side <;> rcases hr with he | he | he | he | he | he <;>
    simp [exponent, he] <;> omega

end CollatzQuota
