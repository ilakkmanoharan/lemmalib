module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.IterateAdd
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.OddCountAdd
public import Solution.Dynamics.Shortcut

/-!
# Inverse · Padding

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.padding (x p : Nat) :
    iterate shortcut (2 ^ p * x) p = x ∧ oddCount (2 ^ p * x) p = 0 := by
  induction p with
  | zero => simp [iterate, oddCount]
  | succ p ih =>
    have hnum : 2 ^ (p + 1) * x = 2 * (2 ^ p * x) := by
      rw [Nat.pow_succ]; ac_rfl
    have hs : shortcut (2 * (2 ^ p * x)) = 2 ^ p * x := by
      unfold shortcut
      have he : 2 * (2 ^ p * x) % 2 = 0 := by omega
      rw [if_pos he]
      omega
    have hlen : p + 1 = 1 + p := by omega
    constructor
    · rw [hnum, hlen, CollatzQuota.Internal.iterate_add]
      change iterate shortcut (shortcut (2 * (2 ^ p * x))) p = x
      rw [hs]
      exact ih.1
    · rw [hnum, hlen, CollatzQuota.Internal.oddCount_add]
      change oddCount (2 * (2 ^ p * x)) 1 +
        oddCount (shortcut (2 * (2 ^ p * x))) p = 0
      rw [hs, ih.2]
      have he : 2 * (2 ^ p * x) % 2 = 0 := by omega
      simp [oddCount, iterate, he]

end CollatzQuota
