module

public import Init
public import Solution.Bounds.SixStepQuota
public import Solution.Dynamics.OddCount
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed

/-!
# Bounds · OddStepQuota

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- Every window in the previously proposed quota holds unconditionally on the encoded seeds. -/
theorem odd_step_quota (w : List Digit) (k : Nat) :
    oddCount (seed w) (1200 * k) ≤ 600 * k := by
  have h := six_step_quota w (200 * k)
  have hLen : 6 * (200 * k) = 1200 * k := by omega
  rw [hLen] at h
  omega

end CollatzQuota
