import Init.Data.Nat.Coprime
import Init.Data.Int.Pow
import BealComponents.Bridges.SignedExclusion

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

abbrev SignedQuarticExclusion (p q : Nat) : Prop := SignedExclusion p q 4

end BealResearch
