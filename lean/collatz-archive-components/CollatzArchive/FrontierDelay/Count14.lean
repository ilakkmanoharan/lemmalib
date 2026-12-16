import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State13
import CollatzArchive.FrontierDelay.Count13

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L171-L175
-/

namespace CollatzFrontierDelay

theorem count14 (q : Nat) : evenCount 14 (2048*q+41) = 8 := by
  unfold evenCount
  rw [count13, state13]
  split <;> omega

end CollatzFrontierDelay
