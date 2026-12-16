module

public import Init
public import Solution.Encoding.Cost
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.SeedValid
public import Solution.Encoding.Weight
public import Solution.Inverse.Child
public import Solution.Inverse.ChildSpec

/-!
# Encoding · WeightedSize

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- The upper size bound tracks both code depth and the number of odd steps. -/
theorem weighted_size (w : List Digit) :
    3 ^ weight w * seed w ≤ 5 * 64 ^ w.length := by
  induction w with
  | nil => decide
  | cons d w ih =>
    have h := (CollatzQuota.Internal.child_spec (CollatzQuota.Internal.seed_valid w).1 (CollatzQuota.Internal.seed_valid w).2 d).2.2.2.2
    change 3 ^ (cost d + weight w) * child (seed w) d ≤ 5 * 64 ^ (w.length + 1)
    rw [Nat.pow_add, Nat.pow_succ]
    calc
      _ = 3 ^ weight w * (3 ^ cost d * child (seed w) d) := by ac_rfl
      _ ≤ 3 ^ weight w * (64 * seed w) := Nat.mul_le_mul_left _ h
      _ = (3 ^ weight w * seed w) * 64 := by ac_rfl
      _ ≤ (5 * 64 ^ w.length) * 64 := Nat.mul_le_mul_right _ ih
      _ = _ := by ac_rfl

end CollatzQuota
