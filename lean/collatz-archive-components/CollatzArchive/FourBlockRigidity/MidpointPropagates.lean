import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Allowed
import CollatzArchive.FourBlockRigidity.Block
import CollatzArchive.FourBlockRigidity.Survives
import CollatzArchive.FourBlockRigidity.BlockFormula
import CollatzArchive.FourBlockRigidity.AllowedOdd
import CollatzArchive.FourBlockRigidity.LiftedResidues

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L76-L96
-/

namespace CollatzFourBlock

theorem midpoint_propagates (a d : ℕ) (ha : survives 2 a)
    (hb : survives 2 (a + d)) (hc : survives 2 (a + 2 * d)) :
    ∃ q : ℕ, d = 32 * q ∧
      block (a + d) = block a + 81 * q ∧
      block (a + 2 * d) = block a + 2 * (81 * q) := by
  obtain ⟨ha0, ha1, _⟩ := ha
  obtain ⟨hb0, hb1, _⟩ := hb
  obtain ⟨hc0, hc1, _⟩ := hc
  have ha64 := lifted_residues a ha0 (allowed_odd _ ha1)
  have hb64 := lifted_residues _ hb0 (allowed_odd _ hb1)
  have hc64 := lifted_residues _ hc0 (allowed_odd _ hc1)
  have hd : d % 32 = 0 := by omega
  have hab : (a + d) % 32 = a % 32 := by omega
  have hac : (a + 2 * d) % 32 = a % 32 := by omega
  have hfa := block_formula a ha0
  have hfb := block_formula (a + d) hb0
  have hfc := block_formula (a + 2 * d) hc0
  rw [hab] at hfb
  rw [hac] at hfc
  exact ⟨d / 32, by omega, by omega, by omega⟩

end CollatzFourBlock
