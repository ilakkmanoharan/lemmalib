import Init
import Formal.SurvivorExhaustion.Walk

/-!
# Survives

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

def Survives (step : Nat → Nat) (k n : Nat) : Prop :=
  0 < n ∧ ∀ j ≤ k, n ≤ walk step j n ∧ walk step j n ≠ 1

end CollatzSurvivorExhaustion
