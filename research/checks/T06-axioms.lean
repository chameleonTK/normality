module

import Normality.SchmidtSpectrum

/- Public theorem audit for the full T06 proof. -/

-- BasePrescription.lean
#print axioms Normality.commonBasePower_equivalence
#print axioms Normality.normalBaseSpectrum_saturated
#print axioms Normality.normalBaseSpectrum_ratCast
#print axioms Normality.ae_normalBaseSpectrum_eq_univ

-- SchmidtCosineDecay.lean
#print axioms Normality.schmidt_cosineProduct_le
#print axioms Normality.schmidt_crossBase_decay

-- SchmidtCosineTail.lean
#print axioms Normality.schmidt_cosine_tail_multipliable
#print axioms Normality.schmidt_cosine_tail_half_le
#print axioms Normality.schmidt_cosine_prod_range_mul_tail
#print axioms Normality.schmidt_cosine_prod_range_le_two_tprod
#print axioms Normality.restrictedDigit_characterSum_le_two_schmidt_tprod
#print axioms Normality.restrictedDigit_characterSum_le_two_schmidt_natAbs_tprod

-- SchmidtCutoff.lean
#print axioms Normality.schmidtGoodPair_shift
#print axioms Normality.schmidt_good_pairs_card_le_pred_add_two
#print axioms Normality.schmidtGoodPair_quotient
#print axioms Normality.schmidt_exists_bad_pair_block
#print axioms Normality.schmidt_bad_pair_block_mod
#print axioms Normality.schmidt_bad_pair_block_carry
#print axioms Normality.schmidt_bad_pair_block_count_transfer
#print axioms Normality.schmidt_good_pairs_above_cutoff_comparison
#print axioms Normality.schmidt_block_cutoff_exceptions_le_uncut

-- SchmidtCutoffEstimate.lean
#print axioms Normality.schmidt_fewAdjacentPairs_above_cutoff_le

-- SchmidtDigitAverages.lean
#print axioms Normality.restrictedDigit_average_factor
#print axioms Normality.evenDigit_characterSum_bound
#print axioms Normality.restrictedDigit_characterSum_cosine_bound
#print axioms Normality.restrictedDigit_meanSquare_le
#print axioms Normality.card_good_of_sum_le_half
#print axioms Normality.abs_cos_pi_le_of_away_endpoints
#print axioms Normality.cosineProduct_le_pow_of_away_endpoints
#print axioms Normality.radix_phase_away_endpoints_of_good_pair
#print axioms Normality.radix_cosineProduct_le_pow_of_good_pairs

-- SchmidtNestedCells.lean
#print axioms Normality.SchmidtCell.right_sub_left
#print axioms Normality.SchmidtCell.left_lt_right
#print axioms Normality.SchmidtCell.child_left
#print axioms Normality.SchmidtCell.child_right
#print axioms Normality.SchmidtCell.left_le_child_left
#print axioms Normality.SchmidtCell.child_right_le_right
#print axioms Normality.SchmidtCell.child_right_lt_right
#print axioms Normality.SchmidtCell.child_closed_subset
#print axioms Normality.SchmidtCell.child_interval_subset
#print axioms Normality.SchmidtCell.child_occursAt
#print axioms Normality.SchmidtCell.child_omits
#print axioms Normality.SchmidtCell.exists_strict_inside
#print axioms Normality.SchmidtCell.exists_mem_interval_of_nested

-- SchmidtNormalization.lean
#print axioms Normality.schmidt_exists_bounded_valuation
#print axioms Normality.schmidt_strip_count_eq_prime_quotient
#print axioms Normality.schmidt_normalized_progression_step
#print axioms Normality.schmidt_zero_run_high_quotient
#print axioms Normality.schmidt_max_run_high_quotient

-- SchmidtPairCounts.lean
#print axioms Normality.schmidtFewGoodPairs_card_le
#print axioms Normality.schmidtFewGoodPairs_radix_card_le
#print axioms Normality.schmidt_sum_le_exceptional_add_decay
#print axioms Normality.schmidt_progression_fewPairs_le
#print axioms Normality.schmidtFewGoodPairs_exp_card_le

-- SchmidtPrimePowers.lean
#print axioms Normality.exists_pow_modEq_one_schmidtPrimeModulus
#print axioms Normality.schmidt_padicValNat_pow_sub_pow
#print axioms Normality.schmidt_primePow_dvd_exponent_sub_of_multiplier
#print axioms Normality.schmidt_primePow_dvd_exponent_sub
#print axioms Normality.schmidt_radix_fiber_card_le_unordered
#print axioms Normality.schmidt_radix_fiber_card_le
#print axioms Normality.schmidt_primePow_fiber_card_le
#print axioms Normality.schmidt_normalized_ratio_ne_one

-- SchmidtRadix.lean
#print axioms Normality.commonBasePower_iff_factorization_products
#print axioms Normality.exists_prime_exponent_witness_of_not_commonBasePower

-- SchmidtRadixStages.lean
#print axioms Normality.schmidt_clog_power_bounds
#print axioms Normality.schmidt_exists_radix_cell
#print axioms Normality.schmidt_radix_word_extension_eq
#print axioms Normality.schmidt_radix_child_upper_lt

-- SchmidtSchedule.lean
#print axioms Normality.schmidtRunStart_pos
#print axioms Normality.schmidtRunStart_ge_threshold
#print axioms Normality.schmidtRunStart_double_le
#print axioms Normality.schmidtRunStart_strictMono
#print axioms Normality.schmidt_exists_next_run_start
#print axioms Normality.schmidtRunIndex_lt_next_start
#print axioms Normality.schmidtRunIndex_start_le
#print axioms Normality.schmidtRunIndex_eq_of_bounds
#print axioms Normality.schmidtRunIndex_at_start
#print axioms Normality.tendsto_schmidtRunIndex
#print axioms Normality.schmidtRecurrentIndex_cofinal
#print axioms Normality.schmidtRunIndex_threshold_le
#print axioms Normality.schmidtRecurrentIndex_le
#print axioms Normality.schmidtRecurrentIndex_subsequence

-- SchmidtSpectrum.lean
#print axioms Normality.exists_normalBaseSpectrum_eq

-- SchmidtSpectrumObstruction.lean
#print axioms Normality.not_tendsto_digit_frequency_of_omitted_intervals
#print axioms Normality.not_isSimplyNormalReal_of_omitted_intervals
#print axioms Normality.not_isNormalReal_of_omitted_intervals
#print axioms Normality.normalBaseSpectrum_eq_of_commonPower_representatives
#print axioms Normality.normalBaseSpectrum_eq_of_ge_three
#print axioms Normality.radixDigits_prefix_eq_of_same_radixInterval
#print axioms Normality.occursAt_of_mem_radix_extension_interval

-- SchmidtStageSelection.lean
#print axioms Normality.schmidt_stagePrecision_bounds
#print axioms Normality.schmidt_stagePrecision_monotone
#print axioms Normality.schmidt_stagePrecision_tendsto
#print axioms Normality.schmidt_stageLength_tendsto
#print axioms Normality.schmidt_stagePrecision_gap
#print axioms Normality.schmidt_choose_stage
#print axioms Normality.schmidt_stagePrecision_padding
#print axioms Normality.schmidt_stage_cancel_of_trimmed

-- SchmidtStages.lean
#print axioms Normality.schmidt_prefix_littleO_of_stages
#print axioms Normality.schmidt_norm_phase_sub_le
#print axioms Normality.schmidt_stage_phase_transport_le
#print axioms Normality.schmidt_isNormalReal_of_stages

-- SchmidtUniform.lean
#print axioms Normality.schmidt_normalized_fiber_le
#print axioms Normality.schmidt_normalized_fewPairs_le
#print axioms Normality.schmidt_fewAdjacentPairs_le
#print axioms Normality.schmidt_fewAdjacentPairs_log_le

-- SchmidtWeylEnergy.lean
#print axioms Normality.schmidt_symmetric_kernel_sum_le
#print axioms Normality.schmidt_restricted_weyl_energy_le
#print axioms Normality.schmidt_card_good_extensions
