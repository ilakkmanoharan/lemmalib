import Lean
import CollatzArchive.FrontierDelay.Iterate

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L16-L18
-/

namespace CollatzFrontierDelay

theorem state0 (q : Nat) : iterate 0 (2048*q+41) = 2048*q+41 := by
  rfl

end CollatzFrontierDelay
