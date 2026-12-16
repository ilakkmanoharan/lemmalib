import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L5-L7
-/

namespace CollatzFrontierDelay

def ordinary (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3*n+1

end CollatzFrontierDelay
