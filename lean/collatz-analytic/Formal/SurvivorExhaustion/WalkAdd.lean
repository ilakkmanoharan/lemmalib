import Init
import Formal.SurvivorExhaustion.Walk

/-!
# WalkAdd

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

theorem walk_add (step : Nat → Nat) (i j n : Nat) :
    walk step (i + j) n = walk step i (walk step j n) := by
  induction i with
  | zero => rw [Nat.zero_add]; rfl
  | succ i ih => rw [Nat.succ_add]; simp only [walk, ih]

end CollatzSurvivorExhaustion
