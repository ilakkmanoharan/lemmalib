import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State9
import CollatzArchive.FrontierDelay.Count9

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L127-L131
-/

namespace CollatzFrontierDelay

theorem count10 (q : Nat) : evenCount 10 (2048*q+41) = 5 := by
  unfold evenCount
  rw [count9, state9]
  split <;> omega

end CollatzFrontierDelay
