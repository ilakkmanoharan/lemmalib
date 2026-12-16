module

public import Init
public import Solution.Encoding.Digit
public import Solution.Inverse.Child

/-!
# Encoding · Seed

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def seed : List Digit → Nat
  | [] => 5
  | d :: w => child (seed w) d

end CollatzQuota
