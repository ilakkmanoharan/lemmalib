import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State3

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L55-L60
-/

namespace CollatzFrontierDelay

theorem state4 (q : Nat) : iterate 4 (2048*q+41) = 4608*q+94 := by
  unfold iterate
  rw [state3]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
