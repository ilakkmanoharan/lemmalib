import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.Admissible
import BealComponents.SignatureAssembly.NormalizedBealIff
import BealComponents.SignatureAssembly.NoPrimitiveCounterexample
import FormalConjectures.Wikipedia.BealConjecture

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem beal_of_signature_branches
    (repeated : ∀ x y z, Admissible x → Admissible y → Admissible z →
      (x = y ∨ x = z ∨ y = z) → NoPrimitiveCounterexample x y z)
    (withFour : ∀ x y z, Admissible x → Admissible y → Admissible z →
      x ≠ y → x ≠ z → y ≠ z →
      (x = 4 ∨ y = 4 ∨ z = 4) → NoPrimitiveCounterexample x y z)
    (oddPrimes : ∀ x y z, Nat.Prime x → Nat.Prime y → Nat.Prime z →
      2 < x → 2 < y → 2 < z →
      x ≠ y → x ≠ z → y ≠ z → NoPrimitiveCounterexample x y z) :
    BealConjecture.bealConjecture := by
  apply normalized_beal_iff.mp
  intro a b c x y z ha hb hc hx hy hz heq
  by_cases hrepeated : x = y ∨ x = z ∨ y = z
  · exact repeated x y z hx hy hz hrepeated ha hb hc heq
  have hxy : x ≠ y := fun h => hrepeated (Or.inl h)
  have hxz : x ≠ z := fun h => hrepeated (Or.inr (Or.inl h))
  have hyz : y ≠ z := fun h => hrepeated (Or.inr (Or.inr h))
  by_cases hfour : x = 4 ∨ y = 4 ∨ z = 4
  · exact withFour x y z hx hy hz hxy hxz hyz hfour ha hb hc heq
  rcases hx with hx | ⟨hpx, hx⟩
  · exact False.elim (hfour (Or.inl hx))
  rcases hy with hy | ⟨hpy, hy⟩
  · exact False.elim (hfour (Or.inr (Or.inl hy)))
  rcases hz with hz | ⟨hpz, hz⟩
  · exact False.elim (hfour (Or.inr (Or.inr hz)))
  exact oddPrimes x y z hpx hpy hpz hx hy hz hxy hxz hyz ha hb hc heq

end BealResearch
