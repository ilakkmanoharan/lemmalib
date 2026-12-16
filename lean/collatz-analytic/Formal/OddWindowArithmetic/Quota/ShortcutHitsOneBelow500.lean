import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.MatchesPriorShortcutIterate
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.SmallOrbit.Iterate
import Formal.OddWindowArithmetic.SmallOrbit.Shortcut
import Formal.OddWindowArithmetic.SmallOrbit.Table

/-!
# Quota · ShortcutHitsOneBelow500

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem shortcut_hits_one_below_500 (x : Nat) (hx : 0 < x) (hbound : x < 500) :
    ∃ j ≤ 129, iterate shortcut x j = 1 := by
  obtain ⟨j, hj, hit⟩ := CollatzSmallOrbit.hits_one_below_500 x hx hbound
  exact ⟨j, hj, (CollatzOddArithmetic.Internal.matches_prior_shortcut_iterate x j).trans hit⟩

end CollatzOddArithmetic
