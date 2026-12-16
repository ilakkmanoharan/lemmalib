module

public import Init

/-!
# Dynamics · PowLe

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.pow_le (p q : Nat) (h : p ≤ q) : 2 ^ p ≤ 2 ^ q := by
  induction q with
  | zero =>
    have hp : p = 0 := by omega
    simp [hp]
  | succ q ih =>
    by_cases ht : p = q + 1
    · simp [ht]
    · have hr := ih (by omega)
      rw [Nat.pow_succ]
      omega

end CollatzQuota
