module

import Normality.AlgebraicComplexity

/- Public theorem audit for the T23 bridges and the conditional divergence theorem.
   The two reused repetition declarations from FactorComplexity.lean are included. -/

-- FactorComplexity.lean (reused)
#print axioms Normality.exists_long_repeat_of_factorComplexity_le
#print axioms Normality.exists_unbounded_repetitions_of_frequently_factorComplexity_le

-- AlgebraicComplexity.lean
#print axioms Normality.tendsto_div_atTop_iff_forall_eventually_lt
#print axioms Normality.exists_frequently_le_mul_of_not_tendsto
#print axioms Normality.isAlgebraic_fract_iff
#print axioms Normality.irrational_fract_iff
#print axioms Normality.isAlgebraic_ofDigits_radixDigits_iff
#print axioms Normality.irrational_ofDigits_radixDigits_iff
#print axioms Normality.radixFloor_eq_of_radixDigits_eq
#print axioms Normality.abs_radixOrbit_sub_lt_of_radixDigits_eq
#print axioms Normality.abs_pow_mul_sub_lt_of_radixDigits_eq
#print axioms Normality.exists_strictMono_repetitions_of_frequently_factorComplexity_le
#print axioms Normality.forall_periodic_of_repeat
#print axioms Normality.exists_small_linear_forms_of_frequently_factorComplexity_le
#print axioms Normality.repetitionTranscendence_of_criterion
#print axioms Normality.tendsto_factorComplexity_div_of_repetitionTranscendence
#print axioms Normality.tendsto_factorComplexity_div_of_stammeringCriterion

-- Hypothesis definitions (statements only; no proof content)
#print axioms Normality.StammeringTranscendenceCriterion
#print axioms Normality.RepetitionTranscendence
