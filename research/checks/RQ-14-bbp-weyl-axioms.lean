import Normality.BBPFourier
import Normality.PrefixMarginals

open Normality

#print axioms fourierSubalgebra_separatesPoints
#print axioms fourier_neg
#print axioms span_fourier_closure_eq_top
#print axioms tendsto_probabilityMeasure_iff_fourier
#print axioms isUniformlyDistributed_of_circle
#print axioms isUniformlyDistributedCircle_of_intervals
#print axioms isNormalReal_iff_isUniformlyDistributedCircle_power
#print axioms isUniformlyDistributedCircle_iff_fourier_average
#print axioms isUniformlyDistributed_iff_fourier_average
#print axioms bbpScaledTail_eq_tsum
#print axioms abs_bbpScaledTail_le
#print axioms fract_pow_mul_pi_eq_bbpResidue_add_tail
#print axioms norm_bbpFourier_error_le
#print axioms norm_bbpFourier_mean_error_le
#print axioms tendsto_bbpFourier_mean_error
#print axioms isUniformlyDistributedCircle_pi16_iff_bbpResidue_fourier
#print axioms isNormalReal_pi16_iff_bbpResidue_fourier
#print axioms occurrenceCount_eq_sum_extensions
#print axioms isNormalStream_iff_cofinal_wordLengths

example : bbpResidue 0 = -(13 : ℝ) / 15 := by
  norm_num [bbpResidue, remainderFraction]
