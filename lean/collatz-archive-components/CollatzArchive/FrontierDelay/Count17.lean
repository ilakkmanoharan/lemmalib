import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State16
import CollatzArchive.FrontierDelay.Count16

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L204-L208
-/

namespace CollatzFrontierDelay

theorem count17 (q : Nat) : evenCount 17 (2048*q+41) = 10 := by
  unfold evenCount
  rw [count16, state16]
  split <;> omega

end CollatzFrontierDelay
