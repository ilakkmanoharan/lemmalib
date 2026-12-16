import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.CycleEdges
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · RuleIterateMemCycle

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem Rule.iterate_mem_cycle (rule : Rule) (hc : rule.CycleEdges)
    {n : Nat} (hn : n ∈ rule.cycle) (k : Nat) :
    iterate rule.step k n ∈ rule.cycle := by
  induction k generalizing n with
  | zero => exact hn
  | succ k ih =>
      apply ih
      have he : rule.step n ∈ rule.cycle.map rule.step := List.mem_map_of_mem hn
      rw [hc] at he
      rcases List.mem_append.mp he with hd | ht
      · exact List.mem_of_mem_drop hd
      · exact List.mem_of_mem_take ht

end Fractal59
