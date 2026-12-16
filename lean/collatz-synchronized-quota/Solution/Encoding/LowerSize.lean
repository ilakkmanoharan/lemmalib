module

public import Init
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.SeedValid
public import Solution.Inverse.Child
public import Solution.Inverse.ChildSpec

/-!
# Encoding · LowerSize

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- A seed at depth `d` is at least `5 * 16^d`. -/
theorem lower_size (w : List Digit) : 5 * 16 ^ w.length ≤ seed w := by
  induction w with
  | nil => decide
  | cons d w ih =>
    have h := (CollatzQuota.Internal.child_spec (CollatzQuota.Internal.seed_valid w).1 (CollatzQuota.Internal.seed_valid w).2 d).1
    change 5 * 16 ^ (w.length + 1) ≤ child (seed w) d
    rw [Nat.pow_succ]
    calc
      _ = 16 * (5 * 16 ^ w.length) := by ac_rfl
      _ ≤ 16 * seed w := Nat.mul_le_mul_left _ ih
      _ ≤ _ := h

end CollatzQuota
