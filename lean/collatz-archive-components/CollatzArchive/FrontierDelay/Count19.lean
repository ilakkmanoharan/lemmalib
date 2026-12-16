import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State18
import CollatzArchive.FrontierDelay.Count18

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L226-L230
-/

namespace CollatzFrontierDelay

theorem count19 (q : Nat) : evenCount 19 (2048*q+41) = 11 := by
  unfold evenCount
  rw [count18, state18]
  split <;> omega

end CollatzFrontierDelay
