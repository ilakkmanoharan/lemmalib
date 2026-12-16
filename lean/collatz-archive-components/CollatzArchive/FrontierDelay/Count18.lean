import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State17
import CollatzArchive.FrontierDelay.Count17

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L215-L219
-/

namespace CollatzFrontierDelay

theorem count18 (q : Nat) : evenCount 18 (2048*q+41) = 10 := by
  unfold evenCount
  rw [count17, state17]
  split <;> omega

end CollatzFrontierDelay
