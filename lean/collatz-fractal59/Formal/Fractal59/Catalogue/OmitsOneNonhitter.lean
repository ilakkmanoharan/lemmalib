import Lean
import Formal.Fractal59.Catalogue.CycleCertificate
import Formal.Fractal59.Catalogue.Models
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.RuleIterateMemCycle
import Formal.Fractal59.Core.WellFormed

/-!
# Catalogue · OmitsOneNonhitter

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem catalogue_omitsOne_nonhitter (rule : Rule) (h : rule ∈ catalogue)
    (hnot : 1 ∉ rule.cycle) : ∃ n : Nat, 0 < n ∧ ∀ k : Nat, iterate rule.step k n ≠ 1 := by
  have hc := catalogue_cycleCertificate rule h
  have hn : rule.cycle.head! ∈ rule.cycle := by
    cases he : rule.cycle with
    | nil => exact False.elim (hc.1 he)
    | cons n ns =>
        change n ∈ n :: ns
        simp
  refine ⟨rule.cycle.head!, of_decide_eq_true ((List.all_eq_true.mp hc.2.1) _ hn), ?_⟩
  intro k he
  have hm := rule.iterate_mem_cycle hc.2.2.2.1 hn k
  rw [he] at hm
  exact hnot hm

end Fractal59
