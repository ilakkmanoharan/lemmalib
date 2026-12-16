import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.OrdinaryOrbit
import CollatzArchive.OrbitIntersection.OrdinaryOrbitAdd
import CollatzArchive.OrbitIntersection.OrdinarySimulatesStep

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L80-L88
-/

namespace CollatzOrbitIntersection

theorem ordinary_simulates_orbit (k n : Nat) :
    ∃ t, ordinaryOrbit t n = orbit k n := by
  induction k with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    obtain ⟨i, hi⟩ := ih
    obtain ⟨j, hj⟩ := ordinary_simulates_step (orbit k n)
    exact ⟨i+j, by rw [ordinaryOrbit_add, hi, hj]; rfl⟩

end CollatzOrbitIntersection
