import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

def SignedExclusion (p q r : Nat) : Prop :=
  ∀ a b w : Int, a.natAbs ≠ 0 → b.natAbs ≠ 0 → w.natAbs ≠ 0 →
    a.natAbs.Coprime b.natAbs → a.natAbs.Coprime w.natAbs →
    b.natAbs.Coprime w.natAbs → a ^ p + b ^ q + w ^ r ≠ 0

end BealResearch
