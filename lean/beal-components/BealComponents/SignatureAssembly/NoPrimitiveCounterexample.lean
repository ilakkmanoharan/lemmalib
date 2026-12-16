import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

def NoPrimitiveCounterexample (x y z : ℕ) : Prop :=
  ∀ {a b c : ℕ}, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    a ^ x + b ^ y = c ^ z → 1 < Finset.gcd {a, b, c} id

end BealResearch
