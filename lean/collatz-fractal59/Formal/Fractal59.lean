import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.TraceGetElemEqSome
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed
import Formal.Fractal59.Core.CycleEdges
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Models.DeletedCells
import Formal.Fractal59.Models.ThueMorse
import Formal.Fractal59.Models.Rule01
import Formal.Fractal59.Models.Rule02
import Formal.Fractal59.Models.Rule03
import Formal.Fractal59.Models.Rule04
import Formal.Fractal59.Models.Rule05
import Formal.Fractal59.Models.Rule06
import Formal.Fractal59.Models.Rule07
import Formal.Fractal59.Models.Rule08
import Formal.Fractal59.Models.Rule09
import Formal.Fractal59.Models.Rule10
import Formal.Fractal59.Models.Rule11
import Formal.Fractal59.Models.Rule12
import Formal.Fractal59.Models.Rule13
import Formal.Fractal59.Models.Rule14
import Formal.Fractal59.Models.Rule15
import Formal.Fractal59.Models.Rule16
import Formal.Fractal59.Models.Rule17
import Formal.Fractal59.Models.Rule18
import Formal.Fractal59.Models.Rule19
import Formal.Fractal59.Models.Rule20
import Formal.Fractal59.Models.Rule21
import Formal.Fractal59.Models.Rule22
import Formal.Fractal59.Models.Rule23
import Formal.Fractal59.Models.Rule24
import Formal.Fractal59.Models.Rule25
import Formal.Fractal59.Models.Rule26
import Formal.Fractal59.Models.Rule27
import Formal.Fractal59.Models.Rule28
import Formal.Fractal59.Models.Rule29
import Formal.Fractal59.Models.Rule30
import Formal.Fractal59.Models.Rule31
import Formal.Fractal59.Models.Rule32
import Formal.Fractal59.Models.Rule33
import Formal.Fractal59.Models.Rule34
import Formal.Fractal59.Models.Rule35
import Formal.Fractal59.Models.Rule36
import Formal.Fractal59.Models.Rule37
import Formal.Fractal59.Models.Rule38
import Formal.Fractal59.Models.Rule39
import Formal.Fractal59.Models.Rule40
import Formal.Fractal59.Models.Rule41
import Formal.Fractal59.Models.Rule42
import Formal.Fractal59.Models.Rule43
import Formal.Fractal59.Models.Rule44
import Formal.Fractal59.Models.Rule45
import Formal.Fractal59.Models.Rule46
import Formal.Fractal59.Models.Rule47
import Formal.Fractal59.Models.Rule48
import Formal.Fractal59.Models.Rule49
import Formal.Fractal59.Models.Rule50
import Formal.Fractal59.Models.Rule51
import Formal.Fractal59.Models.Rule52
import Formal.Fractal59.Models.Rule53
import Formal.Fractal59.Models.Rule54
import Formal.Fractal59.Models.Rule55
import Formal.Fractal59.Models.Rule56
import Formal.Fractal59.Models.Rule57
import Formal.Fractal59.Models.Rule58
import Formal.Fractal59.Models.Rule59
import Formal.Fractal59.Catalogue.Models
import Formal.Fractal59.Catalogue.WellFormedCheck
import Formal.Fractal59.Catalogue.CycleCheck
import Formal.Fractal59.Catalogue.CycleCertificate
import Formal.Fractal59.Core.RuleStepPositive
import Formal.Fractal59.Catalogue.Positive
import Formal.Fractal59.Core.RuleLeastPeriodOfCertificate
import Formal.Fractal59.Catalogue.LeastPeriod
import Formal.Fractal59.Core.RuleIterateMemCycle
import Formal.Fractal59.Catalogue.OmitsOneNonhitter
import Formal.Fractal59.Catalogue.ContainsOneCount
import Formal.Fractal59.Catalogue.OmitsOneCount
import Formal.Fractal59.Catalogue.ExactDistinct
import Formal.Fractal59.Core.RuleDistinctFromHasWitness
import Formal.Fractal59.Vicsek.CenterIdentity
import Formal.Fractal59.Vicsek.ContractionLower
import Formal.Fractal59.Vicsek.GrowthThenContract
import Formal.Fractal59.Certificates.Rule30
import Formal.Fractal59.Certificates.Rule31
import Formal.Fractal59.Certificates.Rule32
import Formal.Fractal59.Certificates.Rule33
import Formal.Fractal59.Certificates.Rule34
import Formal.Fractal59.Certificates.Rule35
import Formal.Fractal59.Certificates.Rule36
import Formal.Fractal59.Certificates.Rule37
import Formal.Fractal59.Certificates.Rule38
import Formal.Fractal59.Certificates.Rule39
import Formal.Fractal59.Certificates.Rule40
import Formal.Fractal59.Certificates.Rule41
import Formal.Fractal59.Certificates.Rule42
import Formal.Fractal59.Certificates.Rule43
import Formal.Fractal59.Certificates.Rule44
import Formal.Fractal59.Certificates.Rule45
import Formal.Fractal59.Certificates.Rule46
import Formal.Fractal59.Certificates.Rule47
import Formal.Fractal59.Certificates.Rule48
import Formal.Fractal59.Certificates.Rule49
import Formal.Fractal59.Certificates.Rule50
import Formal.Fractal59.Certificates.Rule51
import Formal.Fractal59.Certificates.Rule52
import Formal.Fractal59.Certificates.Rule53
import Formal.Fractal59.Certificates.Rule54
import Formal.Fractal59.Certificates.Rule55
import Formal.Fractal59.Certificates.Rule56
import Formal.Fractal59.Certificates.Rule57
import Formal.Fractal59.Certificates.Rule58
import Formal.Fractal59.Certificates.Rule59

/-! Collatz research modules extracted from `Formal.Fractal59`. This module preserves the original import path. -/

#print axioms Fractal59.rule30_certificate
#print axioms Fractal59.rule31_certificate
#print axioms Fractal59.rule32_certificate
#print axioms Fractal59.rule33_certificate
#print axioms Fractal59.rule34_certificate
#print axioms Fractal59.rule35_certificate
#print axioms Fractal59.rule36_certificate
#print axioms Fractal59.rule37_certificate
#print axioms Fractal59.rule38_certificate
#print axioms Fractal59.rule39_certificate
#print axioms Fractal59.rule40_certificate
#print axioms Fractal59.rule41_certificate
#print axioms Fractal59.rule42_certificate
#print axioms Fractal59.rule43_certificate
#print axioms Fractal59.rule44_certificate
#print axioms Fractal59.rule45_certificate
#print axioms Fractal59.rule46_certificate
#print axioms Fractal59.rule47_certificate
#print axioms Fractal59.rule48_certificate
#print axioms Fractal59.rule49_certificate
#print axioms Fractal59.rule50_certificate
#print axioms Fractal59.rule51_certificate
#print axioms Fractal59.rule52_certificate
#print axioms Fractal59.rule53_certificate
#print axioms Fractal59.rule54_certificate
#print axioms Fractal59.rule55_certificate
#print axioms Fractal59.rule56_certificate
#print axioms Fractal59.rule57_certificate
#print axioms Fractal59.rule58_certificate
#print axioms Fractal59.rule59_certificate
#print axioms Fractal59.catalogue_size
#print axioms Fractal59.catalogue_wellFormed_check
#print axioms Fractal59.catalogue_cycle_check
#print axioms Fractal59.catalogue_cycleCertificate
#print axioms Fractal59.trace_getElem?_eq_some
#print axioms Fractal59.Rule.step_positive
#print axioms Fractal59.catalogue_positive
#print axioms Fractal59.Rule.leastPeriod_of_certificate
#print axioms Fractal59.catalogue_leastPeriod
#print axioms Fractal59.Rule.iterate_mem_cycle
#print axioms Fractal59.catalogue_omitsOne_nonhitter
#print axioms Fractal59.catalogue_containsOne_count
#print axioms Fractal59.catalogue_omitsOne_count
#print axioms Fractal59.catalogue_exact_distinct
#print axioms Fractal59.Rule.DistinctFrom.has_witness
#print axioms Fractal59.vicsekCross_center_identity
#print axioms Fractal59.vicsekCross_contraction_lower
#print axioms Fractal59.vicsekCross_growth_then_contract
