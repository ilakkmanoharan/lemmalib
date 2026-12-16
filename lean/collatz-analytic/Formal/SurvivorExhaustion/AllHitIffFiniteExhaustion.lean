import Init
import Formal.SurvivorExhaustion.Survives
import Formal.SurvivorExhaustion.Walk
import Formal.SurvivorExhaustion.WalkAdd
import Formal.SurvivorExhaustion.WalkPos

/-!
# AllHitIffFiniteExhaustion

Collatz research modules extracted from `Formal.SurvivorExhaustion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzSurvivorExhaustion

theorem allHit_iff_finiteExhaustion (step : Nat → Nat)
    (hpos : ∀ n, 0 < n → 0 < step n) :
    (∀ n, 0 < n → ∃ j, walk step j n = 1) ↔
      ∀ N, ∃ k, ∀ n ≤ N, ¬ Survives step k n := by
  constructor
  · intro hall N
    induction N with
    | zero =>
      exact ⟨0, fun n hn hs => (Nat.not_lt_of_ge hn) hs.1⟩
    | succ N ih =>
      obtain ⟨k, hk⟩ := ih
      obtain ⟨j, hj⟩ := hall (N + 1) (Nat.succ_pos N)
      refine ⟨max k j, fun n hn hs => ?_⟩
      by_cases hsN : n ≤ N
      · exact hk n hsN ⟨hs.1, fun i hi => hs.2 i (Nat.le_trans hi (Nat.le_max_left k j))⟩
      · have heq : n = N + 1 := by omega
        subst n
        exact (hs.2 j (Nat.le_max_right k j)).2 hj
  · intro hex n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hhit : ∃ j, walk step j n = 1
      · exact hhit
      · have hmin : ∀ j, n ≤ walk step j n := by
          intro j
          by_cases hsmall : walk step j n < n
          · obtain ⟨i, hi⟩ := ih _ hsmall (walk_pos step hpos j n hn)
            exact False.elim (hhit ⟨i + j, by rw [walk_add]; exact hi⟩)
          · omega
        obtain ⟨k, hk⟩ := hex n
        exact False.elim (hk n (Nat.le_refl _) ⟨hn, fun j _ => ⟨hmin j, fun hj => hhit ⟨j, hj⟩⟩⟩)

end CollatzSurvivorExhaustion
