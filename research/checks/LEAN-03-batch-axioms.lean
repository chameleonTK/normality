import Normality
import Lean

-- AbsoluteNormalBorel
#print axioms Normality.normalReal_isPi03
#print axioms Normality.absolutelyNormal_isPi03

-- BaileyCrandall
#print axioms Normality.isNormalReal_baileyCrandall
#print axioms Normality.isNormalReal_baileyCrandall_from_zero

-- BaileyCrandallGrowth
#print axioms Normality.baileyCrandall_gapRatio_eventually_pos
#print axioms Normality.tendsto_baileyCrandall_halfPower_div_gap

-- BaileyCrandallOrbit
#print axioms Normality.summable_baileyCrandallTerm
#print axioms Normality.baileyCrandallNumerator_modEq_one
#print axioms Normality.baileyCrandallNumerator_coprime
#print axioms Normality.baileyCrandall_scaled_prefix
#print axioms Normality.baileyCrandall_scaled_tail
#print axioms Normality.baileyCrandallTruncatedOrbit_on_range
#print axioms Normality.tendsto_dist_baileyCrandallTruncatedOrbit
#print axioms Normality.isNormalReal_baileyCrandall_of_range_cancellation

-- BasePrescription
#print axioms Normality.commonBasePower_equivalence
#print axioms Normality.normalBaseSpectrum_saturated
#print axioms Normality.normalBaseSpectrum_ratCast
#print axioms Normality.ae_normalBaseSpectrum_eq_univ

-- CantorNormality
#print axioms Normality.measurable_cantorPoint01
#print axioms Normality.measurable_cantorPoint02
#print axioms Normality.cantorPoint02_eq_two_mul
#print axioms Normality.cantorMeasure01_map_two_mul
#print axioms Normality.ae_cantorMeasure02_mem_cantorSet
#print axioms Normality.ae_isNormalReal_cantorMeasure02_iff

-- ConcatenationAggregate
#print axioms Normality.isNormalStream_of_aggregateInternalFrequency
#print axioms Normality.concatenation_ratios_of_halfLength
#print axioms Normality.numeralConcatenation_ratios_of_polynomialGrowth
#print axioms Normality.isNormalStream_concatenateNumerals_of_aggregateFrequency
#print axioms Normality.isNormalReal_concatenateNumerals_of_aggregateFrequency

-- ConcatenationBandCounts
#print axioms Normality.monotone_powerBandBudget
#print axioms Normality.tendsto_powerBandBudget_atTop
#print axioms Normality.eventually_powerBandBudget_lt_succ
#print axioms Normality.eventually_powerBandBudget_width_lt
#print axioms Normality.tendsto_powerBandBudget_div
#print axioms Normality.tendsto_powerBand_initialCutoff
#print axioms Normality.powerBand_count_envelope

-- ConcatenationBandEnumeration
#print axioms Normality.powerBandTermIndex_spec
#print axioms Normality.powerBandTermIndex_tendsto
#print axioms Normality.powerBandNumeral_offset_lt
#print axioms Normality.powerBandNumeral_pos
#print axioms Normality.powerBandNumeral_strictMono
#print axioms Normality.powerBandNumeral_at
#print axioms Normality.selectedNumeralCount_powerBandNumeral
#print axioms Normality.selectedNumeralCount_powerBandNumeral_bounds
#print axioms Normality.selectedNumeralCount_powerBandNumeral_bounds_inclusive

-- ConcatenationBias
#print axioms Normality.constantRun_le_finiteWordOccurrenceCount
#print axioms Normality.not_isNormalStream_concatenateWords_of_constantRuns
#print axioms Normality.numeralWord_pow_add_zero_run
#print axioms Normality.not_isNormalReal_ofDigits_concatenateWords_of_constantRuns

-- ContinuedFractionMeasure
#print axioms Normality.measurable_gaussMap
#print axioms Normality.gaussMap_mem_unitInterval
#print axioms Normality.measurable_gaussDigit
#print axioms Normality.measurableSet_continuedFractionCylinder
#print axioms Normality.gaussMeasure_absolutelyContinuous
#print axioms Normality.restrict_volume_absolutelyContinuous_gaussMeasure
#print axioms Normality.gaussMeasure_Icc
#print axioms Normality.gaussMeasure_univ

-- ContinuedFractionNormality
#print axioms Normality.irrational_gaussMap
#print axioms Normality.continuedFractionDigit_pos
#print axioms Normality.mem_continuedFractionCylinder_iterate_iff
#print axioms Normality.birkhoffAverage_continuedFractionCylinder
#print axioms Normality.exists_absolutelyNormal_and_continuedFractionNormal_of_cylinderLimits

-- EffectiveNormality
#print axioms Normality.binaryNormalityPrefix_length
#print axioms Normality.hasComputableBinaryPrefixes_of_polyTime
#print axioms Normality.isAbsolutelyNormal_iff_simplyNormal_in_all_bases

-- FactorComplexity
#print axioms Normality.exists_long_repeat_of_factorComplexity_le
#print axioms Normality.exists_unbounded_repetitions_of_frequently_factorComplexity_le

-- FiniteStateCompression
#print axioms Normality.FiniteStateCompressor.toSequentialTable_ofSequentialTable
#print axioms Normality.FiniteStateCompressor.toSequentialTable_runFrom
#print axioms Normality.FiniteStateCompressor.lossless_iff_finiteLossless
#print axioms Normality.FiniteStateCompressor.normalizedRate_eq_streamRate
#print axioms Normality.isNormalStream_iff_finiteStateIncompressible

-- FiniteStateCompressionDraft
#print axioms Normality.FiniteStateCompressor.recordFrom_append
#print axioms Normality.FiniteStateCompressor.injective_recordFrom_reachable
#print axioms Normality.FiniteStateCompressor.card_fixed_output_length_le

-- FiniteStateDimension
#print axioms Normality.isNormalStream_binary_iff_finiteStateDimension

-- FiniteStateSelection
#print axioms Normality.agafonov_blockCount_eq_occurrenceCount
#print axioms Normality.isNormalStream_iff_agafonov_isNormal
#print axioms Normality.finiteStateSelection_prefix_succ
#print axioms Normality.finiteStateSelection_preserves_normality
#print axioms Normality.finiteStateSelection_existsUnique_normal_output

-- GaussInvariance
#print axioms Normality.hasSum_gaussInverseBranch_measure
#print axioms Normality.gaussMap_preimage_Ico_inter
#print axioms Normality.ae_gaussMeasure_Ico
#print axioms Normality.gaussMeasure_preimage_Ico

-- GaussMeasurePreserving
#print axioms Normality.measurePreserving_gaussMap

-- LiouvilleApproximation
#print axioms Normality.liouville_iff_integerMultiple
#print axioms Normality.existsUnique_mem_shrinking_intervals

-- QuadraticNumeralCounts
#print axioms Normality.quadraticNumeralCount_main_term

-- QuantitativeDiscrepancy
#print axioms Normality.intervalCountError_append
#print axioms Normality.intervalCountError_split
#print axioms Normality.intervalCountError_eq_card
#print axioms Normality.isNormalReal_of_sqrt_intervalCountError
#print axioms Normality.isAbsolutelyNormal_of_sqrt_intervalCountError

-- Shiokawa
#print axioms Normality.not_isNormalReal_concatenateNumerals_of_small_offsets
#print axioms Normality.exists_nonnormalConcatenation_powerCounts

-- NormalStreamReal
#print axioms Normality.radixDigits_ofDigits_of_small_digits
#print axioms Normality.isNormalReal_of_normalStream

-- StonehamCancellation
#print axioms Normality.stoneham_range_cancellation_all_lengths
#print axioms Normality.stoneham_range_cancellation
#print axioms Normality.isNormalReal_stoneham
#print axioms Normality.stoneham_two_three_eq
#print axioms Normality.isNormalReal_stoneham23_baseTwo

-- StonehamPhase
#print axioms Normality.stoneham_fourier_stride
#print axioms Normality.stoneham_fourier_geometric_den_le
#print axioms Normality.stoneham_fourier_nat_ratio
#print axioms Normality.stoneham_norm_geometric_sum_le

-- Earlier Stoneham declarations affected through shared modules
#print axioms Normality.summable_stonehamTerm
#print axioms Normality.stonehamNumerator_modEq_one
#print axioms Normality.stonehamNumerator_coprime
#print axioms Normality.stoneham_scaled_prefix
#print axioms Normality.stoneham_scaled_tail
#print axioms Normality.stonehamTruncatedOrbit_on_range
#print axioms Normality.tendsto_dist_stonehamTruncatedOrbit
#print axioms Normality.isNormalReal_stoneham_of_range_cancellation
#print axioms Normality.stoneham_factorization_pow_sub_one
#print axioms Normality.stoneham_exists_returnTime_multiplier
#print axioms Normality.stoneham_exists_returnTime_bound
#print axioms Normality.stoneham_exists_lift
#print axioms Normality.stoneham_one_add_mul_pow_modEq
#print axioms Normality.stoneham_exists_stride_residue_spacing

-- Pinned upstream entry points
#print axioms Agafonov.Becher.A2.finiteRecordCharacterizationStatement_holds
#print axioms Agafonov.FSD.compressionCharacterization_holds
#print axioms Agafonov.agafonov
#print axioms Agafonov.existsUnique_normal_output
#print axioms Agafonov.isNormal_iff_blockFrequency_tendsto

-- Reject unexpected dependencies in the project and its vendored source graph.
open Lean Elab Command in
set_option maxHeartbeats 20000000 in
run_cmd do
  let env ← getEnv
  let mut localCount : Nat := 0
  let mut agafonovCount : Nat := 0
  let mut doobCount : Nat := 0
  for (decl, _) in env.constants.toList do
    let some idx := env.getModuleIdxFor? decl | continue
    let some moduleName := env.header.moduleNames[idx.toNat]? | continue
    if (`Normality).isPrefixOf moduleName then
      localCount := localCount + 1
    else if (`Agafonov).isPrefixOf moduleName then
      agafonovCount := agafonovCount + 1
    else if (`DoobSelection).isPrefixOf moduleName then
      doobCount := doobCount + 1
    else continue
    for ax in ← collectAxioms decl do
      unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
        throwError "unexpected axiom {ax} in {decl} ({moduleName})"
  if localCount == 0 || agafonovCount == 0 || doobCount == 0 then
    throwError "incomplete local or vendor dependency graph"
  logInfo m!"Audited transitive axioms for {localCount} Normality, {agafonovCount} Agafonov, and {doobCount} DoobSelection declarations."
