import Init

/-!
Finite shortcut-orbit certificate and contraction margin for Collatz.
Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.
-/

namespace CollatzSmallOrbit

def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def iterate (n : Nat) : Nat → Nat
  | 0 => n
  | t + 1 => shortcut (iterate n t)

theorem ratio_margin : (3 : Nat) ^ 63 * 1000 ^ 100 < 2 ^ 100 * 999 ^ 100 := by
  decide

theorem multiplicative_margin : (1501 : Nat) ^ 63 < 2 ^ 100 * 500 ^ 63 := by
  decide

private def at128 (n : Nat) : Bool :=
  let last := iterate n 128
  last == 1 || last == 2

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
private theorem checked_table : (List.range 499).all (fun n => at128 (n + 1)) = true := by
  decide

/-- Every positive seed below 500 visits 1 within 129 shortcut steps. -/
theorem hits_one_below_500 (n : Nat) (hn : 0 < n) (hbound : n < 500) :
    ∃ t ≤ 129, iterate n t = 1 := by
  cases n with
  | zero => exact (Nat.lt_irrefl 0 hn).elim
  | succ n =>
    have hmem : n ∈ List.range 499 := List.mem_range.mpr (Nat.lt_of_succ_lt_succ hbound)
    have hend : iterate (n + 1) 128 = 1 ∨ iterate (n + 1) 128 = 2 := by
      simpa [at128] using List.all_eq_true.mp checked_table n hmem
    rcases hend with h | h
    · exact ⟨128, by decide, h⟩
    · refine ⟨129, Nat.le_refl _, ?_⟩
      change shortcut (iterate (n + 1) 128) = 1
      rw [h]
      decide

#print axioms ratio_margin
#print axioms multiplicative_margin
#print axioms hits_one_below_500

end CollatzSmallOrbit
