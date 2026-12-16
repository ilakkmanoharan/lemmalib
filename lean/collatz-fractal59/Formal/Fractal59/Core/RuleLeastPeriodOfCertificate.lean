import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.TraceGetElemEqSome
import Formal.Fractal59.Core.WellFormed

/-!
# Core · RuleLeastPeriodOfCertificate

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem Rule.leastPeriod_of_certificate (rule : Rule) (hc : rule.CycleCertificate) :
    0 < rule.cycle.length ∧
      iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
      ∀ j : Nat, 0 < j → j < rule.cycle.length →
        iterate rule.step j rule.cycle.head! ≠ rule.cycle.head! := by
  refine ⟨List.length_pos_iff.mpr hc.1, hc.2.2.2.2.1, ?_⟩
  intro j hj hlt hr
  cases j with
  | zero => omega
  | succ j =>
      have ht := trace_getElem?_eq_some rule.step rule.cycle.length rule.cycle.head!
        (j + 1) hlt
      rw [hc.2.2.2.2.2, hr] at ht
      cases he : rule.cycle with
      | nil => exact False.elim (hc.1 he)
      | cons n ns =>
          rw [he] at ht
          have hs : ns[j]? = some n := ht
          have hn : n ∈ ns := List.mem_iff_getElem?.mpr ⟨j, hs⟩
          exact (List.nodup_cons.mp (he ▸ hc.2.2.1)).1 hn

end Fractal59
