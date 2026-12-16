import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed
import Formal.Fractal59.Models.Rule56
import Formal.Fractal59.Vicsek.CenterIdentity
import Formal.Fractal59.Vicsek.ContractionLower

/-!
# Vicsek · GrowthThenContract

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem vicsekCross_growth_then_contract (n k : Nat) (hk : 0 < k)
    (hg : ∀ j : Nat, j < k → iterate rule56.step j n % 5 = 2)
    (hs : iterate rule56.step k n % 5 ≠ 2) :
    n < rule56.step (iterate rule56.step k n) := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
      have hcenter := vicsekCross_center_identity n (hg 0 (by omega))
      change n < rule56.step (iterate rule56.step k (rule56.step n))
      by_cases hz : k = 0
      · subst k
        have hcontract := vicsekCross_contraction_lower (rule56.step n) hs
        change n < rule56.step (rule56.step n)
        omega
      · have htail := ih (rule56.step n) (by omega)
          (fun j hj => hg (j + 1) (by omega)) hs
        omega

end Fractal59
