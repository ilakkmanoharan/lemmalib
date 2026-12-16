module

public import Init

/-!
# Inverse · Exponent

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

@[expose] def exponent (x : Nat) (side : Bool) : Nat :=
  match x % 9 with
  | 1 => if side then 4 else 2
  | 2 => if side then 3 else 1
  | 4 => if side then 6 else 2
  | 5 => if side then 5 else 3
  | 7 => if side then 6 else 4
  | 8 => if side then 5 else 1
  | _ => 1

end CollatzQuota
