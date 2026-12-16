import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.OrbitAdd

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L130-L147
-/

namespace CollatzOrbitIntersection

theorem all_convergence_of_coprime
    (h : ∀ n, n % 3 ≠ 0 → ∃ k, orbit k n = 1) :
    ∀ n, 0 < n → ∃ k, orbit k n = 1 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases he : n % 2 = 0
    · have hs : step n = n/2 := by simp [step, he]
      obtain ⟨k, hk⟩ := ih (n/2) (by omega) (by omega)
      exact ⟨1+k, by rw [orbit_add]; change orbit k (step n) = 1; rwa [hs]⟩
    · have hs : step n % 3 = 2 := by
        unfold step
        rw [if_neg he]
        omega
      obtain ⟨k, hk⟩ := h (step n) (by omega)
      exact ⟨1+k, by rw [orbit_add]; exact hk⟩

end CollatzOrbitIntersection
