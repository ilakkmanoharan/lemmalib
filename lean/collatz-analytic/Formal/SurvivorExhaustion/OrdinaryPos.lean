import Init
import Formal.SurvivorExhaustion.Ordinary

/-!
# OrdinaryPos

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

theorem ordinary_pos (n : Nat) (hn : 0 < n) : 0 < ordinary n := by
  unfold ordinary
  split <;> omega

end CollatzSurvivorExhaustion
