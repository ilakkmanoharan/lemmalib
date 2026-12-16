import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Shortcut

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L19-L22
-/

namespace ResidueDescent

def value : ℕ → ℕ → ℕ
  | 0, n => n
  | k+1, n => shortcut (value k n)

end ResidueDescent
