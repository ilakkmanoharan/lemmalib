module

public import Init
public import Solution.Dynamics.PowLt
public import Solution.Encoding.Digit
public import Solution.Inverse.Child
public import Solution.Inverse.ChildSpec
public import Solution.Inverse.Exponent
public import Solution.Inverse.ExponentOrder
public import Solution.Inverse.ExponentValid
public import Solution.Inverse.OddChildSpec

/-!
# Inverse · ChildInjective

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.child_injective {x : Nat} (hx : 5 ≤ x) (hu : x % 3 ≠ 0) :
    ∀ {a b : Digit}, child x a = child x b → a = b := by
  obtain ⟨h1, h2, hr⟩ := CollatzQuota.Internal.exponent_valid hu false
  obtain ⟨i1, i2, ir⟩ := CollatzQuota.Internal.exponent_valid hu true
  have hA := (CollatzQuota.Internal.odd_child_spec hx h1 h2 hr).2.2.2.2
  have hB := (CollatzQuota.Internal.odd_child_spec hx i1 i2 ir).2.2.2.2
  have hlt := CollatzQuota.Internal.exponent_order hu
  have hp := CollatzQuota.Internal.pow_lt (6 - exponent x true) (6 - exponent x false) (by omega)
  have neLeft : child x .even ≠ child x .left := by
    intro h
    have hEven := (CollatzQuota.Internal.child_spec hx hu .even).2.2.2.1
    have hLeft := (CollatzQuota.Internal.child_spec hx hu .left).2.2.2.1
    rw [h, hLeft] at hEven
    contradiction
  have neRight : child x .even ≠ child x .right := by
    intro h
    have hEven := (CollatzQuota.Internal.child_spec hx hu .even).2.2.2.1
    have hRight := (CollatzQuota.Internal.child_spec hx hu .right).2.2.2.1
    rw [h, hRight] at hEven
    contradiction
  intro a b hab
  cases a <;> cases b
  all_goals
    first
    | rfl
    | exact False.elim (neLeft hab)
    | exact False.elim (neLeft hab.symm)
    | exact False.elim (neRight hab)
    | exact False.elim (neRight hab.symm)
    | exfalso
      simp only [child] at hab
      omega

end CollatzQuota
