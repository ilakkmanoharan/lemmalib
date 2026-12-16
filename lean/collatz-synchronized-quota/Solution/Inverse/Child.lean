module

public import Init
public import Solution.Encoding.Digit
public import Solution.Inverse.Exponent
public import Solution.Inverse.OddChild

/-!
# Inverse · Child

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def child (x : Nat) : Digit → Nat
  | .even => 64 * x
  | .left => oddChild x (exponent x false)
  | .right => oddChild x (exponent x true)

end CollatzQuota
