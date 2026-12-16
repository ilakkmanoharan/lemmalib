import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State3
import CollatzArchive.FrontierDelay.Count3

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L61-L65
-/

namespace CollatzFrontierDelay

theorem count4 (q : Nat) : evenCount 4 (2048*q+41) = 2 := by
  unfold evenCount
  rw [count3, state3]
  split <;> omega

end CollatzFrontierDelay
