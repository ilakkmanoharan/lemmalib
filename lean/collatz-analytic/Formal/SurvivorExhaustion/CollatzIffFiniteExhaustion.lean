import Init
import Formal.SurvivorExhaustion.AllHitIffFiniteExhaustion
import Formal.SurvivorExhaustion.Ordinary
import Formal.SurvivorExhaustion.OrdinaryPos
import Formal.SurvivorExhaustion.Survives
import Formal.SurvivorExhaustion.Walk

/-!
# CollatzIffFiniteExhaustion

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

theorem collatz_iff_finiteExhaustion :
    (∀ n, 0 < n → ∃ j, walk ordinary j n = 1) ↔
      ∀ N, ∃ k, ∀ n ≤ N, ¬ Survives ordinary k n :=
  allHit_iff_finiteExhaustion ordinary ordinary_pos

end CollatzSurvivorExhaustion
