import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.SmallOrbit.Iterate
import Formal.OddWindowArithmetic.SmallOrbit.Shortcut

/-!
# SmallOrbit · Table

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzSmallOrbit

def Internal.at128 (n : Nat) : Bool :=
  let last := iterate n 128
  last == 1 || last == 2

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem Internal.checked_table : (List.range 499).all (fun n => CollatzSmallOrbit.Internal.at128 (n + 1)) = true := by
  decide

/-- Every positive seed below 500 visits 1 within 129 shortcut steps. -/
theorem hits_one_below_500 (n : Nat) (hn : 0 < n) (hbound : n < 500) :
    ∃ t ≤ 129, iterate n t = 1 := by
  cases n with
  | zero => exact (Nat.lt_irrefl 0 hn).elim
  | succ n =>
    have hmem : n ∈ List.range 499 := List.mem_range.mpr (Nat.lt_of_succ_lt_succ hbound)
    have hend : iterate (n + 1) 128 = 1 ∨ iterate (n + 1) 128 = 2 := by
      simpa [CollatzSmallOrbit.Internal.at128] using List.all_eq_true.mp CollatzSmallOrbit.Internal.checked_table n hmem
    rcases hend with h | h
    · exact ⟨128, by decide, h⟩
    · refine ⟨129, Nat.le_refl _, ?_⟩
      change shortcut (iterate (n + 1) 128) = 1
      rw [h]
      decide

end CollatzSmallOrbit
