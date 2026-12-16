module

public import Init
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Inverse.Child
public import Solution.Inverse.ChildSpec

/-!
# Encoding · SeedValid

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.seed_valid (w : List Digit) : 5 ≤ seed w ∧ seed w % 3 ≠ 0 := by
  induction w with
  | nil => decide
  | cons d w ih =>
    obtain ⟨hl, hm, _⟩ := CollatzQuota.Internal.child_spec ih.1 ih.2 d
    exact ⟨by change 5 ≤ child (seed w) d; omega, hm⟩

end CollatzQuota
