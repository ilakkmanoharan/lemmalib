import Init
import Formal.OddWindowArithmetic.Quota.DyadicWindowForcesBelow
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.IterateAdd
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.OddCountLe
import Formal.OddWindowArithmetic.Quota.Ordinary
import Formal.OddWindowArithmetic.Quota.OrdinaryPrefix
import Formal.OddWindowArithmetic.Quota.ShortcutHitsOneBelow500
import Formal.OddWindowArithmetic.Quota.ShortcutIteratePos
import Formal.OddWindowArithmetic.SmallOrbit.Iterate

/-!
# Quota · DyadicWindowHitsOneBy

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem dyadic_window_hits_one_by {x k : Nat} (hx : 0 < x)
    (hsize : x < 500 * 2 ^ k) (hodd : oddCount x (1200 * k) ≤ 756 * k) :
    ∃ m ≤ 2400 * k + 258, iterate ordinary x m = 1 := by
  obtain ⟨j, hjtime, hj⟩ := dyadic_window_forces_below hsize hodd
  obtain ⟨t, httime, ht⟩ := shortcut_hits_one_below_500 _ (CollatzOddArithmetic.Internal.shortcut_iterate_pos x j hx) hj
  refine ⟨(j + t) + oddCount x (j + t), ?_, ?_⟩
  · have hc := CollatzOddArithmetic.Internal.oddCount_le x (j + t)
    omega
  · rw [ordinary_prefix, iterate_add, ht]

end CollatzOddArithmetic
