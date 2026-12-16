import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.IterateAdd
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.Ordinary
import Formal.OddWindowArithmetic.Quota.OrdinaryPrefix
import Formal.OddWindowArithmetic.Quota.PositiveOddWindow
import Formal.OddWindowArithmetic.Quota.PositiveWindowForcesDescent
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.Quota.ShortcutHitsOneBelow500
import Formal.OddWindowArithmetic.Quota.ShortcutIteratePos
import Formal.OddWindowArithmetic.SmallOrbit.Iterate
import Formal.OddWindowArithmetic.SmallOrbit.Shortcut

/-!
# Quota · OrdinaryHitsOneOfWindow

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem ordinary_hits_one_of_window (h : PositiveOddWindow) :
    ∀ x : Nat, 0 < x → ∃ m : Nat, iterate ordinary x m = 1 := by
  intro x
  induction x using Nat.strongRecOn with
  | ind x ih =>
    intro hx
    by_cases hsmall : x < 500
    · obtain ⟨t, _, ht⟩ := shortcut_hits_one_below_500 x hx hsmall
      exact ⟨t + oddCount x t, (ordinary_prefix x t).trans ht⟩
    · obtain ⟨k, hk, hodd⟩ := h x (by omega)
      obtain ⟨j, _, hj⟩ := positive_window_forces_descent (by omega) hk hodd
      obtain ⟨t, ht⟩ := ih (iterate shortcut x j) hj (CollatzOddArithmetic.Internal.shortcut_iterate_pos x j hx)
      exact ⟨(j + oddCount x j) + t, by rw [iterate_add, ordinary_prefix, ht]⟩

end CollatzOddArithmetic
