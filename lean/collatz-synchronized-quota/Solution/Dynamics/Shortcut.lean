module

public import Init

/-!
# Dynamics · Shortcut

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

end CollatzQuota
