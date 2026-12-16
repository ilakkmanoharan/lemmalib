module

public import Init
public import Solution.Bounds.ExactStoppingTime
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.Ordinary
public import Solution.Encoding.Cost
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.Weight

/-!
# Bounds · StoppingTimeBound

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- Every depth-`d` seed reaches `1` within `7 * d + 5` ordinary Collatz steps. -/
theorem stopping_time_bound (w : List Digit) :
    ∃ t ≤ 7 * w.length + 5, iterate ordinary (seed w) t = 1 := by
  have hw : weight w ≤ w.length := by
    induction w with
    | nil => decide
    | cons d w ih =>
      have hd : cost d ≤ 1 := by cases d <;> decide
      change cost d + weight w ≤ w.length + 1
      omega
  exact ⟨6 * w.length + weight w + 5, by omega, (exact_stopping_time w).1⟩

end CollatzQuota
