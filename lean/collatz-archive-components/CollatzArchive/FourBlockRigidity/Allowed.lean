import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L20-L22
-/

namespace CollatzFourBlock

def allowed (n : ℕ) : Prop :=
  n % 32 = 7 ∨ n % 32 = 9 ∨ n % 32 = 15 ∨ n % 32 = 27

end CollatzFourBlock
