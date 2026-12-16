import Init
import Formal.SurvivorExhaustion.Walk

/-!
# WalkPos

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

theorem walk_pos (step : Nat → Nat) (hpos : ∀ n, 0 < n → 0 < step n)
    (j n : Nat) (hn : 0 < n) : 0 < walk step j n := by
  induction j with
  | zero => exact hn
  | succ j ih => exact hpos (walk step j n) ih

end CollatzSurvivorExhaustion
