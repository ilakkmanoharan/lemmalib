import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.MeetsSmaller

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L671-L698
-/

namespace CollatzOrbitIntersection

theorem outside_mod36_meets_smaller (n : Nat) (hn : 1 < n) (hn3 : n % 3 ≠ 0)
    (hr : n % 36 ∉ ([7,19,23,31] : List Nat)) : MeetsSmaller n := by
  by_cases he : n % 2 = 0
  · refine ⟨n/2, 1, 0, by omega, by omega, by omega, ?_⟩
    simp [orbit, step, he]
  · by_cases h4 : n % 4 = 1
    · have ho : step n = (3*n+1)/2 := by simp [step, he]
      have hs : step (step n) = (3*n+1)/4 := by
        rw [ho]
        have he' : ((3*n+1)/2) % 2 = 0 := by omega
        unfold step
        rw [if_pos he']
        omega
      refine ⟨(3*n+1)/4, 2, 0, by omega, by omega, by omega, ?_⟩
      exact hs
    · have h2 : n % 3 = 2 := by
        simp only [List.mem_cons, List.mem_nil_iff, or_false, not_or] at hr
        omega
      have h9 : n % 9 ≠ 5 := by
        simp only [List.mem_cons, List.mem_nil_iff, or_false, not_or] at hr
        omega
      have hs : step ((2*n-1)/3) = n := by
        have hp : ((2*n-1)/3) % 2 ≠ 0 := by omega
        unfold step
        rw [if_neg hp]
        omega
      exact ⟨(2*n-1)/3, 0, 1, by omega, by omega, by omega, hs.symm⟩

end CollatzOrbitIntersection
