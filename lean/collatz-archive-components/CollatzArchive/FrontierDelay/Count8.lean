import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State7
import CollatzArchive.FrontierDelay.Count7

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L105-L109
-/

namespace CollatzFrontierDelay

theorem count8 (q : Nat) : evenCount 8 (2048*q+41) = 4 := by
  unfold evenCount
  rw [count7, state7]
  split <;> omega

end CollatzFrontierDelay
