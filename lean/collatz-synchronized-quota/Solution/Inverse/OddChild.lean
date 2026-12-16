module

public import Init

/-!
# Inverse · OddChild

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def oddChild (x p : Nat) : Nat :=
  2 ^ (6 - p) * ((2 ^ p * x - 1) / 3)

end CollatzQuota
