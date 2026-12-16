module

public import Init
public import Solution.Bounds.ShortcutClock
public import Solution.Dynamics.CycleClosed
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.IterateAdd
public import Solution.Dynamics.Ordinary
public import Solution.Dynamics.OrdinaryPrefix
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.Weight

/-!
# Bounds · ExactStoppingTime

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- The ordinary map first reaches 1 after exactly six steps per digit, one additional step per odd input, and five final steps. -/
theorem exact_stopping_time (w : List Digit) :
    iterate ordinary (seed w) (6 * w.length + weight w + 5) = 1 ∧
    ∀ t < 6 * w.length + weight w + 5, iterate ordinary (seed w) t ≠ 1 := by
  let n := 6 * w.length + weight w
  have hroot : iterate ordinary (seed w) n = 5 := by
    change iterate ordinary (seed w) (6 * w.length + weight w) = 5
    rw [← (shortcut_clock w).2, CollatzQuota.Internal.ordinary_prefix, (shortcut_clock w).1]
  constructor
  · change iterate ordinary (seed w) (n + 5) = _
    rw [CollatzQuota.Internal.iterate_add, hroot]
    decide
  · intro t ht hhit
    change t < n + 5 at ht
    by_cases hle : t ≤ n
    · have hh : t + (n - t) = n := by omega
      have hc := CollatzQuota.Internal.cycle_closed 1 (n - t) (Or.inl rfl)
      rw [← hhit, ← CollatzQuota.Internal.iterate_add, hh, hroot] at hc
      omega
    · have hh : n + (t - n) = t := by omega
      rw [← hh, CollatzQuota.Internal.iterate_add, hroot] at hhit
      have hr : t - n = 1 ∨ t - n = 2 ∨ t - n = 3 ∨ t - n = 4 := by omega
      rcases hr with h | h | h | h <;> rw [h] at hhit <;> contradiction

end CollatzQuota
