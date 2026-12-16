import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Ordinary
import CollatzArchive.HalvingBlocks.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L61-L76
-/

namespace CollatzFoundations

/-- Two successive halvings after the initial odd step give three-step descent. -/
theorem descent_mod_four_one (q : ℕ) (hq : 0 < q) :
    orbit (4 * q + 1) 3 < 4 * q + 1 := by
  have h₁ : ordinary (4 * q + 1) = 4 * (3 * q + 1) := by
    simp only [ordinary, if_neg (show (4 * q + 1) % 2 ≠ 0 by omega)]
    omega
  have h₂ : ordinary (4 * (3 * q + 1)) = 2 * (3 * q + 1) := by
    simp only [ordinary, if_pos (show (4 * (3 * q + 1)) % 2 = 0 by omega)]
    omega
  have h₃ : ordinary (2 * (3 * q + 1)) = 3 * q + 1 := by
    simp only [ordinary, if_pos (show (2 * (3 * q + 1)) % 2 = 0 by omega)]
    omega
  change ordinary (ordinary (ordinary (4 * q + 1))) < 4 * q + 1
  rw [h₁, h₂, h₃]
  omega

end CollatzFoundations
