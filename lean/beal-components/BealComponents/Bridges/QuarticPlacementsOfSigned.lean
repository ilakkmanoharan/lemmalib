import Init.Data.Nat.Coprime
import Init.Data.Int.Pow
import BealComponents.Bridges.SignedQuarticExclusion
import BealComponents.Bridges.PositivePlacementsOfSigned

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem quartic_placements_of_signed {p q a b w : Nat}
    (hp : p % 2 = 1) (hq : q % 2 = 1) (noSigned : SignedQuarticExclusion p q)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    (a ^ p + b ^ q ≠ w ^ 4) ∧ (a ^ p + w ^ 4 ≠ b ^ q) ∧ (b ^ q + w ^ 4 ≠ a ^ p) :=
  positive_placements_of_signed hp hq noSigned ha hb hw hab haw hbw

end BealResearch
