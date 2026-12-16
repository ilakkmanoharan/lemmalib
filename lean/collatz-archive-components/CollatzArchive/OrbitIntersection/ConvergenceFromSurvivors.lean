import Lean
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.OrdinaryOrbit
import CollatzArchive.OrbitIntersection.MeetsSmaller
import CollatzArchive.OrbitIntersection.OrdinaryConvergenceOfIntersections
import CollatzArchive.OrbitIntersection.Survivors
import CollatzArchive.OrbitIntersection.Covered
import CollatzArchive.OrbitIntersection.OutsideMod36MeetsSmaller

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L699-L710
-/

namespace CollatzOrbitIntersection

theorem convergence_from_survivors
    (h : ∀ n, n % 4608 ∈ survivors → MeetsSmaller n) :
    ∀ n, 0 < n → ∃ t, ordinaryOrbit t n = 1 := by
  apply ordinary_convergence_of_intersections
  intro n hn hn3
  by_cases hc : n % 36 ∈ ([7,19,23,31] : List Nat)
  · by_cases hs : n % 4608 ∈ survivors
    · exact h n hs
    · obtain ⟨m, i, j, hm, hmn, hm3, hmeet⟩ := covered n hc hs
      exact ⟨m, i, j, hm, hmn, hm3, hmeet⟩
  · exact outside_mod36_meets_smaller n hn hn3 hc

end CollatzOrbitIntersection
