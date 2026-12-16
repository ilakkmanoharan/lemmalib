import CollatzArchive.RepeatedResidue.CoprimeSymm
import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState
import CollatzArchive.RepeatedResidue.BlockResiduesIff
import CollatzArchive.RepeatedResidue.SystemScaledGap
import CollatzArchive.RepeatedResidue.RepeatedResidueClass

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L184-L191
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem repeated_factor_iff (S : System) (knownSeed seed : ℤ) {i j length : ℕ} (ordered : i < j)
    (sameLabels : ∀ t < length,
      S.state knownSeed (i + t) % S.modulus = S.state knownSeed (j + t) % S.modulus) :
    S.modulus ^ (j + length) ∣ S.scaledGap knownSeed seed i j ↔
      ∀ t < j + length, S.state knownSeed t % S.modulus = S.state seed t % S.modulus := by
  have residues := block_residues_iff S knownSeed seed 0 0 (j + length)
  simpa [System.state] using (repeated_residue_class S knownSeed seed ordered sameLabels).trans residues.symm

end RepeatedResidue
