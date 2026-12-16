import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Shortcut

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L29-L32
-/

namespace CollatzFourBlock

def multiplier : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k + 1, n => multiplier k (shortcut n) * (if n % 2 = 0 then 1 else 3)

end CollatzFourBlock
