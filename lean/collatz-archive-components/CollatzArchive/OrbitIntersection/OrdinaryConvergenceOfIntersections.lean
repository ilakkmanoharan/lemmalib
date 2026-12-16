import Lean
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.OrdinaryOrbit
import CollatzArchive.OrbitIntersection.OrdinarySimulatesOrbit
import CollatzArchive.OrbitIntersection.MeetsSmaller
import CollatzArchive.OrbitIntersection.CoprimeConvergenceOfIntersections
import CollatzArchive.OrbitIntersection.AllConvergenceOfCoprime

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L148-L157
-/

namespace CollatzOrbitIntersection

theorem ordinary_convergence_of_intersections
    (h : ∀ n, 1 < n → n % 3 ≠ 0 → MeetsSmaller n) :
    ∀ n, 0 < n → ∃ t, ordinaryOrbit t n = 1 := by
  intro n hn
  obtain ⟨k, hk⟩ := all_convergence_of_coprime (coprime_convergence_of_intersections h) n hn
  obtain ⟨t, ht⟩ := ordinary_simulates_orbit k n
  exact ⟨t, ht.trans hk⟩


/- The finite sieve checks affine identities uniformly in the free parameter. -/

end CollatzOrbitIntersection
