import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State17

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L209-L214
-/

namespace CollatzFrontierDelay

theorem state18 (q : Nat) : iterate 18 (2048*q+41) = 13122*q+274 := by
  unfold iterate
  rw [state17]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
