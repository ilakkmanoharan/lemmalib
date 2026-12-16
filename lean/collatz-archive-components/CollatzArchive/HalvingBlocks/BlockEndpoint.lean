import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Orbit
import CollatzArchive.HalvingBlocks.OrbitAdd
import CollatzArchive.HalvingBlocks.OddRun
import CollatzArchive.HalvingBlocks.ShortcutOddRunParities
import CollatzArchive.HalvingBlocks.EvenRun

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L140-L148
-/

namespace CollatzFoundations

/-- `x + 1 = 2 ^ r * u` and `3 ^ r * u - 1 = 2 ^ s * v` give the block endpoint.
Odd `u` and `v` give the maximal runs, as in `shortcut_odd_run_parities`. -/
theorem block_endpoint (x r u s v : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hcontract : 3 ^ r * u = 2 ^ s * v + 1) :
    orbit x (2 * r + s) = v := by
  have hrun := odd_run x r u hx
  have hend : orbit x (2 * r) = 2 ^ s * v := by omega
  rw [orbit_add, hend, even_run]

end CollatzFoundations
