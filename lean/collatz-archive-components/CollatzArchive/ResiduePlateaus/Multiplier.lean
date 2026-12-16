import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L17-L18
-/

namespace ResidueDescent

def multiplier (n : ℕ) := if n % 2 = 0 then 1 else 3

end ResidueDescent
