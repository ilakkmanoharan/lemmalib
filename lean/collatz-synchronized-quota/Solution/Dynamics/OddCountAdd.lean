module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.IterateAdd
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.Shortcut

/-!
# Dynamics · OddCountAdd

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.oddCount_add (x a b : Nat) :
    oddCount x (a + b) = oddCount x a + oddCount (iterate shortcut x a) b := by
  induction b with
  | zero => simp [oddCount]
  | succ b ih =>
    change oddCount x (a + b) +
        (if iterate shortcut x (a + b) % 2 = 0 then 0 else 1) =
      oddCount x a + (oddCount (iterate shortcut x a) b +
        (if iterate shortcut (iterate shortcut x a) b % 2 = 0 then 0 else 1))
    rw [ih, CollatzQuota.Internal.iterate_add, Nat.add_assoc]

end CollatzQuota
