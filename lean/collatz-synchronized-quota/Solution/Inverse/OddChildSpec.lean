module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.IterateAdd
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.OddCountAdd
public import Solution.Dynamics.PowLe
public import Solution.Dynamics.Shortcut
public import Solution.Inverse.OddChild
public import Solution.Inverse.Padding

/-!
# Inverse · OddChildSpec

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.odd_child_spec {x p : Nat} (hx : 5 ≤ x)
    (hp : 1 ≤ p) (hp' : p ≤ 6) (hr : 2 ^ p * x % 9 = 4 ∨ 2 ^ p * x % 9 = 7) :
    16 * x ≤ oddChild x p ∧
    oddChild x p % 3 ≠ 0 ∧
    iterate shortcut (oddChild x p) 6 = x ∧
    oddCount (oddChild x p) 6 = 1 ∧
    3 * oddChild x p + 2 ^ (6-p) = 64 * x := by
  let z := (2 ^ p * x - 1) / 3
  let a := 6 - p
  let b := p - 1
  have hab : a + (1 + b) = 6 := by omega
  have hpb : p = b + 1 := by omega
  have ha2 : 2 ^ a ≤ 32 := by
    have h := CollatzQuota.Internal.pow_le a 5 (by omega)
    exact h
  have hn : 0 < 2 ^ p * x := Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
  have hm : 3 * z + 1 = 2 ^ p * x := by
    have h := Nat.mod_add_div (2 ^ p * x) 9
    dsimp [z]
    omega
  have hz3 : z % 3 ≠ 0 := by
    rw [← hm] at hr
    omega
  have hz2 : z % 2 ≠ 0 := by
    have hpow : 2 ^ p * x = 2 * (2 ^ b * x) := by
      rw [hpb, Nat.pow_succ]; ac_rfl
    rw [hpow] at hm
    omega
  have hstep : shortcut z = 2 ^ b * x := by
    rw [shortcut, if_neg hz2, hm, hpb, Nat.pow_succ]
    have hmul : 2 ^ b * 2 * x = 2 * (2 ^ b * x) := by ac_rfl
    rw [hmul]
    omega
  have hweight : 3 * oddChild x p + 2 ^ a = 64 * x := by
    change 3 * (2 ^ a * z) + 2 ^ a = _
    calc
      _ = (3 * z) * 2 ^ a + 1 * 2 ^ a := by simp only [Nat.one_mul]; ac_rfl
      _ = (3 * z + 1) * 2 ^ a := (Nat.add_mul ..).symm
      _ = (2 ^ a * 2 ^ p) * x := by rw [hm]; ac_rfl
      _ = _ := by
        rw [← Nat.pow_add]
        have htotal : a + p = 6 := by omega
        rw [htotal]
  have hmod : oddChild x p % 3 ≠ 0 := by
    change (2 ^ a * z) % 3 ≠ 0
    rw [Nat.mul_mod]
    have ha : a ≤ 5 := by omega
    have cases : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 := by omega
    rcases cases with h | h | h | h | h | h <;>
      rw [h] <;> simp (config := { decide := true }) <;> omega
  have hpad := CollatzQuota.Internal.padding z a
  have htail := CollatzQuota.Internal.padding x b
  have hiter : iterate shortcut (oddChild x p) 6 = x := by
    change iterate shortcut (2 ^ a * z) 6 = x
    rw [← hab, CollatzQuota.Internal.iterate_add, hpad.1, CollatzQuota.Internal.iterate_add]
    change iterate shortcut (shortcut z) b = x
    rw [hstep]
    exact htail.1
  have hcount : oddCount (oddChild x p) 6 = 1 := by
    change oddCount (2 ^ a * z) 6 = 1
    rw [← hab, CollatzQuota.Internal.oddCount_add, hpad.1, hpad.2, CollatzQuota.Internal.oddCount_add]
    change 0 + (oddCount z 1 + oddCount (shortcut z) b) = 1
    rw [hstep, htail.2]
    simp [oddCount, iterate, hz2]
  exact ⟨by omega, hmod, hiter, hcount, hweight⟩

end CollatzQuota
