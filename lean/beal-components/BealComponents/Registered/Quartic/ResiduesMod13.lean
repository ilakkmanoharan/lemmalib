import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch.QuarticResidues

theorem zero_quartic_residues_mod_13 :
    ∀ x y : Fin 13,
    let r := (x.val ^ 4 % 13 + y.val ^ 4 % 13) % 13; (r = 0 ∨ r = 7 ∨ r = 8 ∨ r = 11) → x.val = 0 ∧ y.val = 0 := by decide

end BealResearch.QuarticResidues
