import CollatzArchive.RepeatedResidue.System

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L47-L50
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

def System.state (S : System) (seed : ℤ) : ℕ → ℤ
  | 0 => seed
  | k + 1 => S.step (S.state seed k)

end RepeatedResidue
