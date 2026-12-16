import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Registered.Modulo16.OddSummandResidue
import BealComponents.Registered.Modulo16.EvenFourthBaseResidue
import BealComponents.Registered.Modulo16.H1
import BealComponents.Registered.Modulo16.H2
import BealComponents.Registered.Modulo16.H3
import BealComponents.Registered.ParentModulo16.H1

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

theorem main : H1 → H2 → H3 →
    OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1.H1 := by
  intro h1 h2 h3 p q a b w hp hq hp2 hpq ha hb hw hab haw hbw hpar heq
  have hpodd : p % 2 = 1 := hp.eq_two_or_odd.resolve_left (by omega)
  have hqodd : q % 2 = 1 := hq.eq_two_or_odd.resolve_left (by omega)
  rcases hpar with heven | heven | heven
  · have hmod := Internal.even_fourth_base_residue heven.2.1 heven.2.2.1 hpodd hqodd heven.2.2.2.2
    exact h1 hp hq hp2 hpq ha hb hw hab haw hbw heven hmod heq
  · have hmod := Internal.odd_summand_residue (Nat.mod_eq_zero_of_dvd heven.1) hp2
      heven.2.1 hqodd heven.2.2.1 heq
    exact h2 hp hq hp2 hpq ha hb hw hab haw hbw heven hmod heq
  · have hswap : b ^ q + a ^ p = w ^ 4 := (Nat.add_comm _ _).trans heq
    have hmod := Internal.odd_summand_residue (Nat.mod_eq_zero_of_dvd heven.1) (by omega)
      heven.2.1 hpodd heven.2.2.1 hswap
    exact h3 hp hq hp2 hpq ha hb hw hab haw hbw heven hmod heq

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
