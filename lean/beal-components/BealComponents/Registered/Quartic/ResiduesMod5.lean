import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch.QuarticResidues

theorem zero_quartic_residues_mod_5 :
    ∀ x y : Fin 5,
    let r := (x.val ^ 4 % 5 + y.val ^ 4 % 5) % 5; (r = 0 ∨ r = 3 ∨ r = 4) → x.val = 0 ∧ y.val = 0 := by decide

end BealResearch.QuarticResidues
