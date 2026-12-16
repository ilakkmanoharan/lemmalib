import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Ordinary
import CollatzArchive.HalvingBlocks.Orbit
import CollatzArchive.HalvingBlocks.OrbitAdd

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L126-L139
-/

namespace CollatzFoundations

theorem even_run (s v : ℕ) : orbit (2 ^ s * v) s = v := by
  induction s with
  | zero => simp [orbit]
  | succ s ih =>
    have hfactor : 2 ^ (s + 1) * v = 2 * (2 ^ s * v) := by rw [pow_succ]; ring
    have hstep : orbit (2 ^ (s + 1) * v) 1 = 2 ^ s * v := by
      rw [hfactor]
      simp [orbit, ordinary]
    calc
      orbit (2 ^ (s + 1) * v) (s + 1) = orbit (2 ^ (s + 1) * v) (1 + s) := by
        rw [Nat.add_comm 1 s]
      _ = orbit (orbit (2 ^ (s + 1) * v) 1) s := orbit_add _ _ _
      _ = v := by rwa [hstep]

end CollatzFoundations
