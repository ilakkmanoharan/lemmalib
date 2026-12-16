import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.Admissible

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

def NormalizedBeal : Prop :=
  ∀ {a b c x y z : ℕ}, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    Admissible x → Admissible y → Admissible z →
    a ^ x + b ^ y = c ^ z → 1 < Finset.gcd {a, b, c} id

end BealResearch
