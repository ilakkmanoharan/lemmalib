import BealComponents.SignatureAssembly.BealOfSignatureBranches
import BealComponents.SignatureAssembly.Hypotheses.RepeatedSignatureExclusion
import BealComponents.SignatureAssembly.Hypotheses.DistinctFourthSignatureExclusion
import BealComponents.SignatureAssembly.Hypotheses.DistinctOddPrimeSignatureExclusion

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem beal_of_named_branches
    (repeated : RepeatedSignatureExclusion) (withFour : DistinctFourthSignatureExclusion)
    (oddPrimes : DistinctOddPrimeSignatureExclusion) : BealConjecture.bealConjecture :=
  beal_of_signature_branches repeated withFour oddPrimes

end BealResearch
