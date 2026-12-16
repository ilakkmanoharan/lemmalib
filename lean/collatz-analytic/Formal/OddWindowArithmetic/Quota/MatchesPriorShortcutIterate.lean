import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.SmallOrbit.Iterate
import Formal.OddWindowArithmetic.SmallOrbit.Shortcut

/-!
# Quota · MatchesPriorShortcutIterate

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem Internal.matches_prior_shortcut_iterate (x j : Nat) :
    iterate shortcut x j = CollatzSmallOrbit.iterate x j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change shortcut (iterate shortcut x j) =
      CollatzSmallOrbit.shortcut (CollatzSmallOrbit.iterate x j)
    exact congrArg shortcut ih

end CollatzOddArithmetic
