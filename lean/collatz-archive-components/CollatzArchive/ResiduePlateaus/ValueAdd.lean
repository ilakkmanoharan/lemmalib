import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Shortcut
import CollatzArchive.ResiduePlateaus.Value

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L47-L54
-/

namespace ResidueDescent

theorem value_add (k j n : ℕ) :
    value (k+j) n = value j (value k n) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change shortcut (value (k+j) n) = shortcut (value j (value k n))
    rw [ih]

end ResidueDescent
