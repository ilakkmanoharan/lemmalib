module

public import Init
public import Solution.Dynamics.Iterate

/-!
# Dynamics · IterateAdd

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.iterate_add (step : Nat → Nat) (x a b : Nat) :
    iterate step x (a + b) = iterate step (iterate step x a) b := by
  induction b with
  | zero => rfl
  | succ b ih => exact congrArg step ih

end CollatzQuota
