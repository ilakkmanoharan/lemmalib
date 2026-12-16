import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.Ordinary
import CollatzArchive.TailDensity.Shortcut
import CollatzArchive.TailDensity.OddCount
import CollatzArchive.TailDensity.EvenCount
import CollatzArchive.TailDensity.CountAdd
import CollatzArchive.TailDensity.CountOne
import CollatzArchive.TailDensity.EvenStep
import CollatzArchive.TailDensity.OddStep

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L46-L81
-/

namespace CollatzTailDensity
open Function

theorem shortcut_prefix (t x : ℕ) :
    ordinary^[t + oddCount t x] x = shortcut^[t] x ∧
      evenCount (t + oddCount t x) x = t := by
  induction t generalizing x with
  | zero => simp [oddCount, evenCount]
  | succ t ih =>
    by_cases hx : x % 2 = 0
    · have hs : ordinary x = shortcut x := by simp [shortcut, hx, even_step x hx]
      obtain ⟨hsuffix, hc⟩ := ih (shortcut x)
      have hm : t + 1 + oddCount (t + 1) x = 1 + (t + oddCount t (shortcut x)) := by
        simp only [oddCount, hx, if_true, Nat.zero_add]
        omega
      rw [hm]
      constructor
      · rw [Nat.add_comm 1, Function.iterate_add_apply, Function.iterate_one, hs, hsuffix,
          Function.iterate_succ_apply]
      · rw [count_add, count_one, Function.iterate_one, hs, hc, if_pos hx]
        omega
    · have he : (3 * x + 1) % 2 = 0 := by omega
      have hs : ordinary^[2] x = shortcut x := by
        rw [show 2 = 1 + 1 by decide, Function.iterate_add_apply, Function.iterate_one,
          odd_step x hx, even_step _ he]
        simp [shortcut, hx]
      have hc2 : evenCount 2 x = 1 := by
        rw [show 2 = 1 + 1 by decide, count_add, count_one, count_one, Function.iterate_one,
          odd_step x hx, if_neg hx, if_pos he]
      obtain ⟨hsuffix, hc⟩ := ih (shortcut x)
      have hm : t + 1 + oddCount (t + 1) x = 2 + (t + oddCount t (shortcut x)) := by
        simp only [oddCount, hx, if_false]
        omega
      rw [hm]
      constructor
      · rw [Nat.add_comm 2, Function.iterate_add_apply, hs, hsuffix, Function.iterate_succ_apply]
      · rw [count_add, hc2, hs, hc]
        omega

end CollatzTailDensity
