import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L18-L19
-/

namespace CollatzFourBlock

def shortcut (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

end CollatzFourBlock
