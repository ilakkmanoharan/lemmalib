module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.IterateAdd
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.OddCountAdd
public import Solution.Dynamics.Shortcut
public import Solution.Encoding.Cost
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.SeedValid
public import Solution.Encoding.Weight
public import Solution.Inverse.Child
public import Solution.Inverse.ChildSpec

/-!
# Bounds · ShortcutClock

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- The complete encoded prefix reaches the fixed root, spending exactly one odd input per nonzero digit. -/
theorem shortcut_clock (w : List Digit) :
    iterate shortcut (seed w) (6 * w.length) = 5 ∧
    oddCount (seed w) (6 * w.length) = weight w := by
  induction w with
  | nil => decide
  | cons d w ih =>
    obtain ⟨_, _, hi, ho, _⟩ := CollatzQuota.Internal.child_spec (CollatzQuota.Internal.seed_valid w).1 (CollatzQuota.Internal.seed_valid w).2 d
    have hn : 6 * (d :: w).length = 6 + 6 * w.length := by
      simp only [List.length_cons]; omega
    rw [hn, CollatzQuota.Internal.iterate_add, CollatzQuota.Internal.oddCount_add]
    change (iterate shortcut (iterate shortcut (child (seed w) d) 6) (6 * w.length) = 5) ∧
      (oddCount (child (seed w) d) 6 +
        oddCount (iterate shortcut (child (seed w) d) 6) (6 * w.length) = cost d + weight w)
    rw [hi, ho, ih.1, ih.2]
    exact ⟨rfl, rfl⟩

end CollatzQuota
