import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.OddAffine
import CollatzArchive.OrbitIntersection.EvenAffine

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L22-L54
-/

namespace CollatzOrbitIntersection

theorem mixed_intersection (q : Nat) :
    orbit 6 (64*q+15) = orbit 1 (54*q+13) ∧
      0 < 54*q+13 ∧ 54*q+13 < 64*q+15 ∧ (54*q+13)%3 = 1 ∧
      (∀ k, k ≤ 6 → 64*q+15 ≤ orbit k (64*q+15)) := by
  have h1 : step (64*q+15) = 96*q+23 := by
    have h := odd_affine (32*q) 7
    simpa [← Nat.mul_assoc] using h
  have h2 : step (96*q+23) = 144*q+35 := by
    have h := odd_affine (48*q) 11
    simpa [← Nat.mul_assoc] using h
  have h3 : step (144*q+35) = 216*q+53 := by
    have h := odd_affine (72*q) 17
    simpa [← Nat.mul_assoc] using h
  have h4 : step (216*q+53) = 324*q+80 := by
    have h := odd_affine (108*q) 26
    simpa [← Nat.mul_assoc] using h
  have h5 : step (324*q+80) = 162*q+40 := by
    have h := even_affine (162*q) 40
    simpa [← Nat.mul_assoc] using h
  have h6 : step (162*q+40) = 81*q+20 := by
    have h := even_affine (81*q) 20
    simpa [← Nat.mul_assoc] using h
  have hm : step (54*q+13) = 81*q+20 := by
    have h := odd_affine (27*q) 6
    simpa [← Nat.mul_assoc] using h
  refine ⟨?_, by omega, by omega, by omega, ?_⟩
  · simp only [orbit, h1, h2, h3, h4, h5, h6, hm]
  · intro k hk
    have casesK : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by
      omega
    rcases casesK with h | h | h | h | h | h | h <;> subst k <;>
      simp only [orbit, h1, h2, h3, h4, h5, h6] <;> omega

end CollatzOrbitIntersection
