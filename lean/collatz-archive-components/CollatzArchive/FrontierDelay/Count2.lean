import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State1
import CollatzArchive.FrontierDelay.Count1

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L39-L43
-/

namespace CollatzFrontierDelay

theorem count2 (q : Nat) : evenCount 2 (2048*q+41) = 1 := by
  unfold evenCount
  rw [count1, state1]
  split <;> omega

end CollatzFrontierDelay
