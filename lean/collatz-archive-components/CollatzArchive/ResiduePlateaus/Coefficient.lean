import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Multiplier
import CollatzArchive.ResiduePlateaus.Value

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L23-L26
-/

namespace ResidueDescent

def coefficient : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k+1, n => multiplier (value k n) * coefficient k n

end ResidueDescent
