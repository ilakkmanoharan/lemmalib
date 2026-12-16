import Init

/-!
# Ordinary

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

def ordinary (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1

end CollatzSurvivorExhaustion
