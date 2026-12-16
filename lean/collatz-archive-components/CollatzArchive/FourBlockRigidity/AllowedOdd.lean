import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Allowed

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L61-L64
-/

namespace CollatzFourBlock

theorem allowed_odd (n : ℕ) (h : allowed n) : n % 2 = 1 := by
  unfold allowed at h
  omega

end CollatzFourBlock
