import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.Ordinary
import CollatzArchive.TailDensity.Shortcut
import CollatzArchive.TailDensity.OddCount
import CollatzArchive.TailDensity.EvenCount
import CollatzArchive.TailDensity.DensitySlack
import CollatzArchive.TailDensity.ShortcutPrefix

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L82-L94
-/

namespace CollatzTailDensity
open Function

theorem densitySlack_pays (x D : ℕ) (h : DensitySlack x) :
    ∃ m, 27 * m + D ≤ 44 * evenCount m x := by
  obtain ⟨b, hb, h⟩ := h
  obtain ⟨t, ht, hs⟩ := h (b * D)
  have scaled : b * (27 * oddCount t x + D) ≤ b * (17 * t) := by
    rw [Nat.mul_add]
    omega
  have unscaled : 27 * oddCount t x + D ≤ 17 * t :=
    Nat.le_of_mul_le_mul_left scaled hb
  refine ⟨t + oddCount t x, ?_⟩
  rw [(shortcut_prefix t x).2]
  omega

end CollatzTailDensity
