import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Ordinary
import CollatzArchive.HalvingBlocks.Orbit
import CollatzArchive.HalvingBlocks.OrbitPos
import CollatzArchive.HalvingBlocks.OrbitAdd

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L41-L60
-/

namespace CollatzFoundations

/-- The ordinary eventual descent criterion, with the positive seed explicit. -/
theorem eventual_descent_iff :
    (∀ n : ℕ, 1 < n → ∃ k : ℕ, 0 < k ∧ orbit n k < n) ↔
      ∀ n : ℕ, 0 < n → ∃ k : ℕ, orbit n k = 1 := by
  constructor
  · intro descent n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hOne : n = 1
      · exact ⟨0, hOne⟩
      · obtain ⟨i, _, hi⟩ := descent n (by omega)
        obtain ⟨j, hj⟩ := ih (orbit n i) hi (orbit_pos n i hn)
        exact ⟨i + j, (orbit_add n i j).trans hj⟩
  · intro reaches n hn
    obtain ⟨k, hk⟩ := reaches n (by omega)
    cases k with
    | zero => change n = 1 at hk; omega
    | succ k => exact ⟨k + 1, by omega, by rw [hk]; exact hn⟩

end CollatzFoundations
