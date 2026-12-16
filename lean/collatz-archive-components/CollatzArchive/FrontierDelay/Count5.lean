import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State4
import CollatzArchive.FrontierDelay.Count4

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L72-L76
-/

namespace CollatzFrontierDelay

theorem count5 (q : Nat) : evenCount 5 (2048*q+41) = 3 := by
  unfold evenCount
  rw [count4, state4]
  split <;> omega

end CollatzFrontierDelay
