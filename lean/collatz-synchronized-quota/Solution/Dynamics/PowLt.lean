module

public import Init
public import Solution.Dynamics.PowLe

/-!
# Dynamics · PowLt

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.pow_lt (p q : Nat) (h : p < q) : 2 ^ p < 2 ^ q := by
  have hm := CollatzQuota.Internal.pow_le (p + 1) q (by omega)
  have hp : 0 < 2 ^ p := Nat.pow_pos (by decide)
  rw [Nat.pow_succ] at hm
  omega

end CollatzQuota
