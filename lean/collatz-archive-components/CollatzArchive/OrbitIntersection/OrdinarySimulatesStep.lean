import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Ordinary
import CollatzArchive.OrbitIntersection.OrdinaryOrbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L73-L79
-/

namespace CollatzOrbitIntersection

theorem ordinary_simulates_step (n : Nat) :
    ∃ t, ordinaryOrbit t n = step n := by
  by_cases he : n % 2 = 0
  · exact ⟨1, by simp [ordinaryOrbit, ordinary, step, he]⟩
  · have he' : (3*n+1) % 2 = 0 := by omega
    exact ⟨2, by simp [ordinaryOrbit, ordinary, step, he, he']⟩

end CollatzOrbitIntersection
