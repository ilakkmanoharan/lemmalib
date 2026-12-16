import BealComponents.Arithmetic.Admissible
import BealComponents.SignatureAssembly.NoPrimitiveCounterexample

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

def DistinctOddPrimeSignatureExclusion : Prop :=
  ∀ x y z, Nat.Prime x → Nat.Prime y → Nat.Prime z →
      2 < x → 2 < y → 2 < z →
      x ≠ y → x ≠ z → y ≠ z → NoPrimitiveCounterexample x y z

end BealResearch
