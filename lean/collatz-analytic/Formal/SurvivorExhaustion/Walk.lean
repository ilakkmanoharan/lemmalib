import Init

/-!
# Walk

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

def walk (step : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | j + 1, n => step (walk step j n)

end CollatzSurvivorExhaustion
