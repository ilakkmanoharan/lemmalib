import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.OddCount

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L21-L26
-/

namespace CollatzTailDensity
open Function

/-- A fixed positive rational slack below 17/27 at arbitrarily large times.
The denominator b scales the slack in the parity score to 1/b. -/
def DensitySlack (x : ℕ) : Prop :=
  ∃ b : ℕ, 0 < b ∧ ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧
    b * (27 * oddCount t x) + t ≤ b * (17 * t)

end CollatzTailDensity
