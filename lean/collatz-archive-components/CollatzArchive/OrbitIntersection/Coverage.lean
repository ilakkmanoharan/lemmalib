import Lean
import CollatzArchive.OrbitIntersection.CoveredClass
import CollatzArchive.OrbitIntersection.CoverageQuotient

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L650-L662
-/

namespace CollatzOrbitIntersection

theorem coverage (r : Fin 4608) (h : r.val % 36 ∈ ([7,19,23,31] : List Nat)) :
    coveredClass r.val := by
  have hq : r.val / 36 < 128 := by have := r.isLt; omega
  have hh := coverageQuotient ⟨r.val / 36, hq⟩
  have hr : 36*(r.val/36)+r.val%36 = r.val := by omega
  rw [←hr]
  simp at h
  rcases h with h|h|h|h <;> rw [h]
  · exact hh.1
  · exact hh.2.1
  · exact hh.2.2.1
  · exact hh.2.2.2

end CollatzOrbitIntersection
