import BealComponents.Arithmetic.Admissible
import BealComponents.SignatureAssembly.NoPrimitiveCounterexample

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

def DistinctFourthSignatureExclusion : Prop :=
  ∀ x y z, Admissible x → Admissible y → Admissible z →
      x ≠ y → x ≠ z → y ≠ z →
      (x = 4 ∨ y = 4 ∨ z = 4) → NoPrimitiveCounterexample x y z

end BealResearch
