import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · RuleDistinctFromHasWitness

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem Rule.DistinctFrom.has_witness {left right : Rule} (h : left.DistinctFrom right) :
    ∃ n : Nat, 0 < n ∧ left.step n ≠ right.step n := by
  rcases h with hm | ⟨k, hk⟩
  · exact ⟨max 1 (left.modulus * right.modulus), by omega, hm⟩
  · exact ⟨k.val + 1, by omega, hk⟩

end Fractal59
