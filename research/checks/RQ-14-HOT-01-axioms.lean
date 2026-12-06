import Normality.BBPEndpointArithmetic

#print axioms Normality.frontier_arc_subset
#print axioms Normality.dist_endpoint_le_of_arc_disagreement
#print axioms Normality.abs_circleVisitCount_sub_le_endpointVisitCount
#print axioms Normality.dist_bbpResidue_pow_mul_pi_le
#print axioms Normality.abs_circleVisitCount_bbpResidue_sub_le
#print axioms Normality.bbpResidueRat_cast
#print axioms Normality.bbpEndpointHit_iff
#print axioms Normality.bbpCellEndpointCount_eq
#print axioms Normality.abs_circleVisitCount_bbpResidue_sub_le_cellEndpointCount
#print axioms Normality.dist_pow_mul_radixEndpoint_le_iff
#print axioms Normality.radixEndpointVisitCount_eq_approximationCount
#print axioms Normality.exists_radixApproximation_of_bbpEndpointHit

-- Evaluate the executable arithmetic and check the expected outputs.
/-- info: true -/
#guard_msgs in
#eval Normality.bbpResidueRat 0 == (-13 : ℚ) / 15

/-- info: true -/
#guard_msgs in
#eval Normality.bbpCellEndpointCount (Finset.range 12) 1 2 == 1

/-- info: true -/
#guard_msgs in
#eval Normality.bbpCellEndpointCount (Finset.range 12) 1 8 == 0
