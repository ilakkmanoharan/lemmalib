module

public import Init

/-!
# Encoding · Digit

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

inductive Digit where
  | even | left | right
  deriving DecidableEq

end CollatzQuota
