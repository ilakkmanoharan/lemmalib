import Lean
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.AffineOrbit
import CollatzArchive.OrbitIntersection.AffineOrbitApply
import CollatzArchive.OrbitIntersection.Certificate
import CollatzArchive.OrbitIntersection.Valid

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L220-L232
-/

namespace CollatzOrbitIntersection

theorem valid_sound (modulus r q : Nat) (c : Certificate) (h : valid modulus r c) :
    ∃ m f b : Nat, 0 < m ∧ m < modulus*q+r ∧ m%3 ≠ 0 ∧
      orbit f (modulus*q+r) = orbit b m := by
  obtain ⟨ha, hp, hl, hmul, hc, he, hn⟩ := h
  cases hx : affineOrbit c.forward (modulus,r) with
  | none => exact (hn hx).elim
  | some pair =>
    obtain ⟨x,y⟩ := pair
    refine ⟨c.slope*q+c.offset, c.forward, c.backward, by omega, ?_, ?_, ?_⟩
    · have := Nat.mul_le_mul_right q ha
      omega
    · simpa [Nat.add_mod, Nat.mul_mod, hmul] using hc
    · rw [affineOrbit_apply _ _ _ _ _ _ hx, affineOrbit_apply _ _ _ _ _ _ (he.symm.trans hx)]

end CollatzOrbitIntersection
