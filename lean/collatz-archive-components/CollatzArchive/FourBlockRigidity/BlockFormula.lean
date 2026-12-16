import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Shortcut
import CollatzArchive.FourBlockRigidity.Allowed
import CollatzArchive.FourBlockRigidity.Block
import CollatzArchive.FourBlockRigidity.Multiplier
import CollatzArchive.FourBlockRigidity.IterateLift

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L49-L57
-/

namespace CollatzFourBlock

theorem block_formula (n : ℕ) (h : allowed n) :
    block n = 81 * (n / 32) + block (n % 32) := by
  have hn : n = n % 32 + 2 ^ 5 * (n / 32) := by omega
  have hm : multiplier 5 (n % 32) = 81 := by
    rcases h with h | h | h | h <;> rw [h] <;> decide
  conv_lhs => rw [hn]
  rw [block, iterate_lift, hm, Nat.add_comm]
  rfl

end CollatzFourBlock
