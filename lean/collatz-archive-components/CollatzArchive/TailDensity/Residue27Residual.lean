import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.EvenCount
import CollatzArchive.TailDensity.DensitySlack
import CollatzArchive.TailDensity.DensitySlackPays

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L95-L99
-/

namespace CollatzTailDensity
open Function

theorem residue27_residual (v k e : ℕ) (h : DensitySlack v) :
    ∃ m, 27 * m + 39 + 10 * k ≤ 44 * evenCount m v + 17 * e := by
  obtain ⟨m, hm⟩ := densitySlack_pays v (39 + 10 * k - 17 * e) h
  exact ⟨m, by omega⟩

end CollatzTailDensity
