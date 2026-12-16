import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Allowed

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L71-L75
-/

namespace CollatzFourBlock

theorem final_gap (a d : ℕ) (ha : allowed a) (hb : allowed (a + d))
    (hc : allowed (a + 2 * d)) : 4 ∣ d := by
  unfold allowed at *
  omega

end CollatzFourBlock
