import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.OrbitAdd
import CollatzArchive.OrbitIntersection.MeetsSmaller

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L92-L129
-/

namespace CollatzOrbitIntersection

theorem coprime_convergence_of_intersections
    (h : ∀ n, 1 < n → n % 3 ≠ 0 → MeetsSmaller n) :
    ∀ n, n % 3 ≠ 0 → ∃ k, orbit k n = 1 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases small : n ≤ 1
    · have one : n = 1 := by omega
      exact ⟨0, one⟩
    · obtain ⟨m, i, j, _, hmn, hm3, meet⟩ := h n (by omega) hn
      obtain ⟨k, hk⟩ := ih m hmn hm3
      by_cases hjk : j ≤ k
      · refine ⟨i+(k-j), ?_⟩
        rw [orbit_add, meet, ← orbit_add]
        have eq : j+(k-j)=k := by omega
        rw [eq, hk]
      · have eq : j = k+(j-k) := by omega
        have atOne : orbit j m = orbit (j-k) 1 := by
          calc
            orbit j m = orbit (k+(j-k)) m := congrArg (fun t => orbit t m) eq
            _ = orbit (j-k) (orbit k m) := orbit_add k (j-k) m
            _ = orbit (j-k) 1 := by rw [hk]
        have onCycle : ∀ t, orbit t 1 = 1 ∨ orbit t 1 = 2 := by
          intro t
          induction t with
          | zero => exact Or.inl rfl
          | succ t ih =>
            simp only [orbit]
            rcases ih with h1 | h2
            · exact Or.inr (by rw [h1]; decide)
            · exact Or.inl (by rw [h2]; decide)
        rcases onCycle (j-k) with h1 | h2
        · exact ⟨i, meet.trans (atOne.trans h1)⟩
        · refine ⟨i+1, ?_⟩
          rw [orbit_add, meet, atOne, h2]
          decide

end CollatzOrbitIntersection
