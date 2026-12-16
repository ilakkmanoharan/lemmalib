import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.WellFormed
import Formal.Fractal59.Models.Rule56

/-!
# Vicsek · ContractionLower

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem vicsekCross_contraction_lower (n : Nat) (h : n % 5 ≠ 2) :
    3 * (2 * n + 1) + 2 ≤ 5 * (2 * rule56.step n + 1) := by
  have hr : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 3 ∨ n % 5 = 4 := by omega
  rcases hr with hr | hr | hr | hr <;>
    simp [Rule.step, rule56, Fractal59.Rule.literal, hr] <;> omega

end Fractal59
