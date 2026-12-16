import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State10
import CollatzArchive.FrontierDelay.Count10

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L138-L142
-/

namespace CollatzFrontierDelay

theorem count11 (q : Nat) : evenCount 11 (2048*q+41) = 6 := by
  unfold evenCount
  rw [count10, state10]
  split <;> omega

end CollatzFrontierDelay
