module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.Shortcut
public import Solution.Encoding.Cost
public import Solution.Encoding.Digit
public import Solution.Inverse.Child
public import Solution.Inverse.Exponent
public import Solution.Inverse.ExponentValid
public import Solution.Inverse.OddChild
public import Solution.Inverse.OddChildSpec
public import Solution.Inverse.Padding

/-!
# Inverse · ChildSpec

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.child_spec {x : Nat} (hx : 5 ≤ x) (hu : x % 3 ≠ 0) (d : Digit) :
    16 * x ≤ child x d ∧ child x d % 3 ≠ 0 ∧
    iterate shortcut (child x d) 6 = x ∧ oddCount (child x d) 6 = cost d ∧
    3 ^ cost d * child x d ≤ 64 * x := by
  cases d with
  | even =>
    have h := CollatzQuota.Internal.padding x 6
    exact ⟨by simp [child]; omega, by simp [child]; omega,
      h.1, h.2, by simp [child, cost]⟩
  | left =>
    obtain ⟨h1, h2, hr⟩ := CollatzQuota.Internal.exponent_valid hu false
    obtain ⟨hl, hm, hs, ho, hb⟩ := CollatzQuota.Internal.odd_child_spec hx h1 h2 hr
    refine ⟨hl, hm, hs, ho, ?_⟩
    change 3 * oddChild x (exponent x false) ≤ _
    rw [← hb]
    exact Nat.le_add_right _ _
  | right =>
    obtain ⟨h1, h2, hr⟩ := CollatzQuota.Internal.exponent_valid hu true
    obtain ⟨hl, hm, hs, ho, hb⟩ := CollatzQuota.Internal.odd_child_spec hx h1 h2 hr
    refine ⟨hl, hm, hs, ho, ?_⟩
    change 3 * oddChild x (exponent x true) ≤ _
    rw [← hb]
    exact Nat.le_add_right _ _

end CollatzQuota
