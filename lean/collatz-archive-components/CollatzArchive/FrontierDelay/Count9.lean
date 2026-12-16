import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State8
import CollatzArchive.FrontierDelay.Count8

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L116-L120
-/

namespace CollatzFrontierDelay

theorem count9 (q : Nat) : evenCount 9 (2048*q+41) = 5 := by
  unfold evenCount
  rw [count8, state8]
  split <;> omega

end CollatzFrontierDelay
