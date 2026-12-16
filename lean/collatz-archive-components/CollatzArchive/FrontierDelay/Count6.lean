import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State5
import CollatzArchive.FrontierDelay.Count5

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L83-L87
-/

namespace CollatzFrontierDelay

theorem count6 (q : Nat) : evenCount 6 (2048*q+41) = 3 := by
  unfold evenCount
  rw [count5, state5]
  split <;> omega

end CollatzFrontierDelay
