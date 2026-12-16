import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Allowed
import CollatzArchive.FourBlockRigidity.Block

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L25-L28
-/

namespace CollatzFourBlock

def survives : ℕ → ℕ → Prop
  | 0, _ => True
  | k + 1, n => allowed n ∧ survives k (block n)

end CollatzFourBlock
