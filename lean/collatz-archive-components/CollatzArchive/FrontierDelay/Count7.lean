import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State6
import CollatzArchive.FrontierDelay.Count6

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L94-L98
-/

namespace CollatzFrontierDelay

theorem count7 (q : Nat) : evenCount 7 (2048*q+41) = 4 := by
  unfold evenCount
  rw [count6, state6]
  split <;> omega

end CollatzFrontierDelay
