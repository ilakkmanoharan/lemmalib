import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State2

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L44-L49
-/

namespace CollatzFrontierDelay

theorem state3 (q : Nat) : iterate 3 (2048*q+41) = 1536*q+31 := by
  unfold iterate
  rw [state2]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
