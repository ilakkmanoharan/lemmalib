import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Ordinary
import CollatzArchive.HalvingBlocks.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L77-L82
-/

namespace CollatzFoundations

theorem odd_pair (x : ℕ) (hx : x % 2 = 1) :
    orbit x 2 + 1 = 3 * (x + 1) / 2 := by
  simp only [orbit, ordinary]
  simp [show x % 2 ≠ 0 by omega, show (3 * x + 1) % 2 = 0 by omega]
  omega

end CollatzFoundations
