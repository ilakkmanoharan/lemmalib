import Lean
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.Count19

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L231-L234
-/

namespace CollatzFrontierDelay

theorem deficitAt19 (q : Nat) :
    27*19+10 = 44*evenCount 19 (2048*q+41)+39 := by
  rw [count19]

end CollatzFrontierDelay
