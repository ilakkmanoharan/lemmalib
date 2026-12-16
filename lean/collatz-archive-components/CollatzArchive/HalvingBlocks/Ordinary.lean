import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L18-L20
-/

namespace CollatzFoundations

def ordinary (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

end CollatzFoundations
