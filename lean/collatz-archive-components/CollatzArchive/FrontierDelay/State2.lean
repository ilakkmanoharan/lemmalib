import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State1

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L33-L38
-/

namespace CollatzFrontierDelay

theorem state2 (q : Nat) : iterate 2 (2048*q+41) = 3072*q+62 := by
  unfold iterate
  rw [state1]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
