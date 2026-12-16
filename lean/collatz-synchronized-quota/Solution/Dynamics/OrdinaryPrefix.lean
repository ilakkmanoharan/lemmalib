module

public import Init
public import Solution.Dynamics.Iterate
public import Solution.Dynamics.IterateAdd
public import Solution.Dynamics.OddCount
public import Solution.Dynamics.Ordinary
public import Solution.Dynamics.Shortcut

/-!
# Dynamics · OrdinaryPrefix

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

theorem Internal.ordinary_prefix (x j : Nat) :
    iterate ordinary x (j + oddCount x j) = iterate shortcut x j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    let y := iterate shortcut x j
    by_cases hy : y % 2 = 0
    · have ht : j + 1 + oddCount x (j + 1) = (j + oddCount x j) + 1 := by
        change j + 1 + (oddCount x j + (if y % 2 = 0 then 0 else 1)) = _
        rw [if_pos hy]
        omega
      rw [ht, CollatzQuota.Internal.iterate_add, ih]
      change ordinary y = shortcut y
      simp [ordinary, shortcut, hy]
    · have he : (3 * y + 1) % 2 = 0 := by omega
      have ht : j + 1 + oddCount x (j + 1) = (j + oddCount x j) + 2 := by
        change j + 1 + (oddCount x j + (if y % 2 = 0 then 0 else 1)) = _
        rw [if_neg hy]
        omega
      rw [ht, CollatzQuota.Internal.iterate_add, ih]
      change ordinary (ordinary y) = shortcut y
      have ho : ordinary y = 3 * y + 1 := by simp [ordinary, hy]
      rw [ho]
      simp [ordinary, shortcut, he, hy]

end CollatzQuota
