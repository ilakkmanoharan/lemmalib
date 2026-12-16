import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State15
import CollatzArchive.FrontierDelay.Count15

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L193-L197
-/

namespace CollatzFrontierDelay

theorem count16 (q : Nat) : evenCount 16 (2048*q+41) = 9 := by
  unfold evenCount
  rw [count15, state15]
  split <;> omega

end CollatzFrontierDelay
