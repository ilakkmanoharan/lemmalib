import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Orbit
import CollatzArchive.HalvingBlocks.OrbitAdd
import CollatzArchive.HalvingBlocks.OddPair

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L83-L98
-/

namespace CollatzFoundations

theorem odd_run (x r u : ℕ) (hx : x + 1 = 2 ^ r * u) :
    orbit x (2 * r) + 1 = 3 ^ r * u := by
  induction r generalizing x u with
  | zero => simpa [orbit] using hx
  | succ r ih =>
    have hfactor : x + 1 = 2 * (2 ^ r * u) := by
      calc
        x + 1 = 2 ^ (r + 1) * u := hx
        _ = 2 * (2 ^ r * u) := by rw [pow_succ]; ring
    have hnext : orbit x 2 + 1 = 2 ^ r * (3 * u) := by
      rw [odd_pair x (by omega), hfactor]
      rw [show 2 ^ r * (3 * u) = 3 * (2 ^ r * u) by ring]
      omega
    rw [show 2 * (r + 1) = 2 + 2 * r by omega, orbit_add, ih _ _ hnext, pow_succ]
    ring

end CollatzFoundations
