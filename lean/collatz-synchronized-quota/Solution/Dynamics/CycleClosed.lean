module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.Ordinary

/-!
# Dynamics · CycleClosed

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.cycle_closed (x n : Nat) (h : x = 1 ∨ x = 2 ∨ x = 4) :
    iterate ordinary x n = 1 ∨ iterate ordinary x n = 2 ∨ iterate ordinary x n = 4 := by
  induction n with
  | zero => exact h
  | succ n ih =>
    change ordinary (iterate ordinary x n) = 1 ∨
      ordinary (iterate ordinary x n) = 2 ∨ ordinary (iterate ordinary x n) = 4
    rcases ih with hi | hi | hi <;> rw [hi] <;> decide

end CollatzQuota
