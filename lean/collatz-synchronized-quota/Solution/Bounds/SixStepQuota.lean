module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.OddCountAdd
public import Solution.Dynamics.Shortcut
public import Solution.Encoding.Cost
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.SeedValid
public import Solution.Inverse.Child
public import Solution.Inverse.ChildSpec

/-!
# Bounds · SixStepQuota

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- Every six-aligned window from an encoded seed satisfies the half-odd bound. -/
theorem six_step_quota (w : List Digit) (k : Nat) : oddCount (seed w) (6 * k) ≤ 3 * k := by
  have atOne : ∀ n, oddCount 1 (6 * n) = 3 * n := by
    intro n
    induction n with
    | zero => decide
    | succ n ih =>
      have h : 6 * (n + 1) = 6 + 6 * n := by omega
      have hone : iterate shortcut 1 6 = 1 := by decide
      have hcount : oddCount 1 6 = 3 := by decide
      rw [h, CollatzQuota.Internal.oddCount_add, hone, hcount, ih]
      omega
  induction w generalizing k with
  | nil =>
    change oddCount 5 (6 * k) ≤ 3 * k
    cases k with
    | zero => decide
    | succ k =>
      have h : 6 * (k + 1) = 6 + 6 * k := by omega
      have hhit : iterate shortcut 5 6 = 1 := by decide
      have hcount : oddCount 5 6 = 2 := by decide
      rw [h, CollatzQuota.Internal.oddCount_add, hhit, hcount, atOne k]
      omega
  | cons d w ih =>
    cases k with
    | zero => simp [oddCount]
    | succ k =>
      obtain ⟨_, _, hi, ho, _⟩ := CollatzQuota.Internal.child_spec (CollatzQuota.Internal.seed_valid w).1 (CollatzQuota.Internal.seed_valid w).2 d
      have h : 6 * (k + 1) = 6 + 6 * k := by omega
      rw [h, CollatzQuota.Internal.oddCount_add]
      change oddCount (child (seed w) d) 6 +
        oddCount (iterate shortcut (child (seed w) d) 6) (6 * k) ≤ 3 * (k + 1)
      rw [hi, ho]
      have hw : cost d ≤ 1 := by cases d <;> decide
      have hq := ih k
      omega

end CollatzQuota
