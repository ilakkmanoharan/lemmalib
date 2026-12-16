module

public import Init
public import Solution.Encoding.Digit

/-!
# Encoding · Cost

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def cost : Digit → Nat
  | .even => 0
  | _ => 1

end CollatzQuota
