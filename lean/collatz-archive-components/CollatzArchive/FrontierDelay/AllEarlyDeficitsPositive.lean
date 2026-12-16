import Lean
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.Count0
import CollatzArchive.FrontierDelay.Count1
import CollatzArchive.FrontierDelay.Count2
import CollatzArchive.FrontierDelay.Count3
import CollatzArchive.FrontierDelay.Count4
import CollatzArchive.FrontierDelay.Count5
import CollatzArchive.FrontierDelay.Count6
import CollatzArchive.FrontierDelay.Count7
import CollatzArchive.FrontierDelay.Count8
import CollatzArchive.FrontierDelay.Count9
import CollatzArchive.FrontierDelay.Count10
import CollatzArchive.FrontierDelay.Count11
import CollatzArchive.FrontierDelay.Count12
import CollatzArchive.FrontierDelay.Count13
import CollatzArchive.FrontierDelay.Count14
import CollatzArchive.FrontierDelay.Count15
import CollatzArchive.FrontierDelay.Count16
import CollatzArchive.FrontierDelay.Count17
import CollatzArchive.FrontierDelay.Count18
import CollatzArchive.FrontierDelay.Count19

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L235-L259
-/

namespace CollatzFrontierDelay

theorem allEarlyDeficitsPositive (q m : Nat) (hm : m ≤ 19) :
    44*evenCount m (2048*q+41) < 27*m+10 := by
  have cases : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 ∨ m = 13 ∨ m = 14 ∨ m = 15 ∨ m = 16 ∨ m = 17 ∨ m = 18 ∨ m = 19 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rw [count0] <;> decide
  · rw [count1] <;> decide
  · rw [count2] <;> decide
  · rw [count3] <;> decide
  · rw [count4] <;> decide
  · rw [count5] <;> decide
  · rw [count6] <;> decide
  · rw [count7] <;> decide
  · rw [count8] <;> decide
  · rw [count9] <;> decide
  · rw [count10] <;> decide
  · rw [count11] <;> decide
  · rw [count12] <;> decide
  · rw [count13] <;> decide
  · rw [count14] <;> decide
  · rw [count15] <;> decide
  · rw [count16] <;> decide
  · rw [count17] <;> decide
  · rw [count18] <;> decide
  · rw [count19] <;> decide

end CollatzFrontierDelay
