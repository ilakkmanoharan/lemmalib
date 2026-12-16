import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Allowed
import CollatzArchive.FourBlockRigidity.Block
import CollatzArchive.FourBlockRigidity.BlockFormula
import CollatzArchive.FourBlockRigidity.BlockValues

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L65-L70
-/

namespace CollatzFourBlock

theorem lifted_residues (n : ℕ) (h : allowed n) (hnext : (block n) % 2 = 1) :
    n % 64 = 27 ∨ n % 64 = 39 ∨ n % 64 = 41 ∨ n % 64 = 47 := by
  have hf := block_formula n h
  rcases block_values with ⟨h7, h9, h15, h27⟩
  rcases h with h | h | h | h <;> simp only [h, h7, h9, h15, h27] at hf <;> omega

end CollatzFourBlock
