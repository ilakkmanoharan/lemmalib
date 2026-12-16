import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State12
import CollatzArchive.FrontierDelay.Count12

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L160-L164
-/

namespace CollatzFrontierDelay

theorem count13 (q : Nat) : evenCount 13 (2048*q+41) = 7 := by
  unfold evenCount
  rw [count12, state12]
  split <;> omega

end CollatzFrontierDelay
