module

import Normality.BlockDiscrepancy
import Normality.RadixIntervalRefinement
import Normality.LiouvilleAssembly
import Normality.R17LimitTransfer
import Normality.BluhmPrimes
import Normality.BluhmBump
import Normality.BluhmBumpDecay
import Normality.BluhmStepOne

/- Public theorem audit for the 7 December 2026 T22/T15 drafts.
   Status when written: NOT YET RUN. The modules were written without compilation at the
   user's request; save the output as research/checks/T22-T15-axioms.txt after a pinned build. -/

-- BlockDiscrepancy.lean (shared: R15 Lemmas 3.1, 3.3, Corollary 3.2; R17 Lemma 13 fact)
#print axioms Normality.SmallDiscrepancy.mono
#print axioms Normality.abs_count_sub_length_div_le
#print axioms Normality.SmallDiscrepancy.append
#print axioms Normality.SmallDiscrepancy.append_take
#print axioms Normality.SmallDiscrepancy.prepend
#print axioms Normality.SmallDiscrepancy.flatten_take

-- RadixIntervalRefinement.lean (shared: R15 Lemma 3.4; canonical digit extraction)
#print axioms Normality.exists_radixInterval_subset
#print axioms Normality.floor_pow_mul_eq_of_mem_Icc_of_irrational
#print axioms Normality.radixDigits_val_eq_of_mem_Icc_of_irrational
#print axioms Normality.binaryNormalityPrefix_eq_of_mem_Icc_of_irrational

-- LiouvilleAssembly.lean (T22)
#print axioms Normality.irrational_of_isAbsolutelyNormal
#print axioms Normality.liouville_of_forall_meetsLiouvilleCondition
#print axioms Normality.existsUnique_absolutelyNormal_liouville_of_intervals
#print axioms Normality.pow_card_primes_ge_dvd_le

-- R17LimitTransfer.lean (T22: Lemmas 12–13 counting cores, grid → normality, T22 reduction)
#print axioms Normality.intervalCountError_zero_eq
#print axioms Normality.card_filter_mono_interval
#print axioms Normality.isUniformlyDistributed_of_grid
#print axioms Normality.isNormalReal_of_grid
#print axioms Normality.abs_fract_sub_le_of_mem
#print axioms Normality.card_filter_fract_le_of_close
#print axioms Normality.card_filter_fract_ge_of_close
#print axioms Normality.card_filter_not_close_le_of_tail
#print axioms Normality.abs_pow_mul_sub_pow_mul_le
#print axioms Normality.abs_intervalCountError_append_le
#print axioms Normality.existsUnique_absolutelyNormal_liouville_of_grid

-- BluhmPrimes.lean (T22: Chebyshev count in (M,4M], Bluhm set, Liouville link)
#print axioms Normality.card_primes_Ioc_four_mul_mul_log_ge
#print axioms Normality.exists_liouville_approx_of_mem_bluhmSet
#print axioms Normality.meetsLiouvilleCondition_of_subset_bluhmSet

-- BluhmBump.lean (T22: Bluhm's bump normalization and coefficient bounds)
#print axioms Normality.hasDerivAt_bluhmBumpPrimitive
#print axioms Normality.integral_bluhmBumpPoly
#print axioms Normality.bluhmBumpCoeff_zero
#print axioms Normality.norm_bluhmBumpCoeff_le_one

-- BluhmBumpDecay.lean (T22: coefficient decay by interval integration by parts)
#print axioms Normality.hasDerivAt_bluhmBumpPoly
#print axioms Normality.hasDerivAt_bluhmBumpDeriv
#print axioms Normality.hasDerivAt_bluhmPhase
#print axioms Normality.integral_mul_bluhmPhase_ibp
#print axioms Normality.norm_bluhmBumpCoeff_le
#print axioms Normality.norm_bluhmBumpCoeff_le_inv_sq

-- BluhmStepOne.lean (T22: Bluhm Step 1 coefficient bounds)
#print axioms Normality.norm_bluhmGCoeff_le_of_bound
#print axioms Normality.norm_bluhmGCoeff_le_count
#print axioms Normality.pow_card_bluhmPrimes_dvd_le
#print axioms Normality.norm_bluhmGCoeff_le_decay
