import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L16-L16
-/

namespace ResidueDescent

def shortcut (n : ℕ) := if n % 2 = 0 then n / 2 else (3*n+1)/2

end ResidueDescent
