import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.AffineStep
import CollatzArchive.OrbitIntersection.AffineStepApply
import CollatzArchive.OrbitIntersection.AffineOrbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L186-L204
-/

namespace CollatzOrbitIntersection

theorem affineOrbit_apply (k a b c d q : Nat)
    (h : affineOrbit k (a,b) = some (c,d)) :
    orbit k (a*q+b) = c*q+d := by
  induction k generalizing c d with
  | zero =>
    simp [affineOrbit] at h
    obtain ⟨rfl,rfl⟩ := h
    rfl
  | succ k ih =>
    cases he : affineOrbit k (a,b) with
    | none => simp [affineOrbit, he] at h
    | some p =>
      obtain ⟨e,f⟩ := p
      by_cases ha : e % 2 = 0
      · have hh : affineStep e f = (c,d) := by
          simpa [affineOrbit, he, ha] using h
        rw [orbit, ih e f he, affineStep_apply _ _ _ ha, hh]
      · simp [affineOrbit, he, ha] at h

end CollatzOrbitIntersection
