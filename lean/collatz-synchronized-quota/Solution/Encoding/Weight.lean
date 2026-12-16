module

public import Init
public import Solution.Encoding.Cost
public import Solution.Encoding.Digit

/-!
# Encoding · Weight

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def weight : List Digit → Nat
  | [] => 0
  | d :: w => cost d + weight w

end CollatzQuota
