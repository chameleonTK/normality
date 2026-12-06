module

public import Normality.BasePowers

@[expose] public section

namespace Normality

open Filter MeasureTheory Set
open scoped BoundedContinuousFunction Topology

local instance rationalAffineFactPosOne : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
local instance rationalAffineHaarProbability : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  ⟨UnitAddCircle.measure_univ⟩

private noncomputable def circleGridPoint (m : ℕ) (j : Fin m) : UnitAddCircle :=
  (((j.val : ℝ) / m : ℝ) : UnitAddCircle)

private theorem exists_circleGridPoint_of_nsmul_zero {m : ℕ} (hm : 0 < m) {x : UnitAddCircle}
    (h : m • x = 0) : ∃ j : Fin m, circleGridPoint m j = x := by
  obtain ⟨j, hj, he⟩ := (AddCircle.nsmul_eq_zero_iff (p := (1 : ℝ)) hm).1 h
  exact ⟨⟨j, hj⟩, by simpa only [circleGridPoint, mul_one] using he⟩

private theorem absolutelyContinuous_of_circle_nsmul_map_eq {m : ℕ} (hm : 0 < m)
    (μ : ProbabilityMeasure UnitAddCircle)
    (h : Measure.map (fun z : UnitAddCircle => m • z) (μ : Measure UnitAddCircle) = volume) :
    (μ : Measure UnitAddCircle) ≪ volume := by
  refine Measure.AbsolutelyContinuous.mk fun S hS hnull => ?_
  rw [hS.measure_eq_iSup_isCompact]
  simp only [ENNReal.iSup_eq_zero]
  intro K hKS hK
  have hKnull : volume K = 0 := measure_mono_null hKS hnull
  let T : UnitAddCircle → UnitAddCircle := fun z => m • z
  let I := T '' K
  have hI : MeasurableSet I := (hK.image (continuous_nsmul m)).isClosed.measurableSet
  have hTm : Measurable T := (continuous_nsmul m).measurable
  let V (j : Fin m) := (fun z : UnitAddCircle => z + -circleGridPoint m j) ⁻¹' K
  have hsub : T ⁻¹' I ⊆ ⋃ j, V j := by
    intro z hz
    obtain ⟨y, hy, he⟩ := (show T z ∈ T '' K from hz)
    have hz0 : m • (z - y) = 0 := by
      rw [nsmul_sub, sub_eq_zero]
      exact he.symm
    obtain ⟨j, hj⟩ := exists_circleGridPoint_of_nsmul_zero hm hz0
    refine mem_iUnion.2 ⟨j, ?_⟩
    change z + -circleGridPoint m j ∈ K
    rw [hj, sub_eq_add_neg, neg_add_rev]
    simpa using hy
  have hV (j : Fin m) : volume (V j) = 0 := by
    have hmp := measurePreserving_add_right (volume : Measure UnitAddCircle) (-circleGridPoint m j)
    have he := hmp.measure_preimage hK.isClosed.measurableSet.nullMeasurableSet
    exact he.trans hKnull
  have hI0 : volume I = 0 := by
    rw [← (measurePreserving_circle_nsmul hm).map_eq, Measure.map_apply hTm hI]
    exact measure_mono_null hsub (measure_iUnion_null hV)
  have hpre : (μ : Measure UnitAddCircle) (T ⁻¹' I) = 0 := by
    rw [← Measure.map_apply hTm hI, h]
    exact hI0
  have hKpre : K ⊆ T ⁻¹' I := fun y hy => mem_image_of_mem T hy
  exact measure_mono_null hKpre hpre

private theorem isUniformlyDistributedCircle_circle_nsmul_iff {b m : ℕ} (hb : 2 ≤ b)
    (hm : 0 < m) (x : UnitAddCircle) :
    isUniformlyDistributedCircle (fun n => b^n • (m • x)) ↔
      isUniformlyDistributedCircle (fun n => b^n • x) := by
  have hcomm (n : ℕ) : b^n • (m • x) = m • (b^n • x) := by
    rw [smul_smul, smul_smul, mul_comm]
  let T : UnitAddCircle → UnitAddCircle := fun z => m • z
  have hc : Continuous T := continuous_nsmul m
  constructor
  · intro h
    apply isUniformlyDistributedCircle_of_absolutelyContinuous_limits hb x
    intro φ hφ μ hweak
    have hmweak := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hweak hc
    let haar : ProbabilityMeasure UnitAddCircle := ⟨volume, inferInstance⟩
    have hhaar : Tendsto (fun n : ℕ =>
      (empiricalSequenceMeasure (fun j => b^j • x) (φ n)).map T) atTop (𝓝 haar) := by
      apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.2
      intro f
      have hl := ((isUniformlyDistributedCircle_iff_testAverage _).1 h f).comp hφ
      simp only [Function.comp_def, hcomm] at hl
      simp_rw [ProbabilityMeasure.toMeasure_map,
        integral_map hc.measurable.aemeasurable f.continuous.aestronglyMeasurable,
        integral_empiricalSequenceMeasure]
      exact hl
    have heq := congrArg ProbabilityMeasure.toMeasure (tendsto_nhds_unique hmweak hhaar)
    rw [ProbabilityMeasure.toMeasure_map] at heq
    exact absolutelyContinuous_of_circle_nsmul_map_eq hm μ heq
  · intro h
    simpa only [hcomm] using isUniformlyDistributedCircle_comp_of_measurePreserving h hc
      (measurePreserving_circle_nsmul hm)

/-- Multiplication by a nonzero natural integer preserves and reflects normality. -/
theorem isNormalReal_nat_mul_iff {b m : ℕ} (hb : 2 ≤ b) (hm : 0 < m) (x : ℝ) :
    isNormalReal b ((m : ℝ) * x) ↔ isNormalReal b x := by
  rw [isNormalReal_iff_isUniformlyDistributedCircle_power hb,
    isNormalReal_iff_isUniformlyDistributedCircle_power hb]
  simpa only [← nsmul_eq_mul (α := ℝ), AddCircle.coe_nsmul] using
    isUniformlyDistributedCircle_circle_nsmul_iff hb hm (x : UnitAddCircle)

private theorem isNormalReal_neg_iff {b : ℕ} (hb : 2 ≤ b) (x : ℝ) :
    isNormalReal b (-x) ↔ isNormalReal b x := by
  have hp : MeasurePreserving (fun y : UnitAddCircle => -y) volume volume := by
    simpa only [neg_zsmul, one_zsmul] using
      Measure.measurePreserving_zsmul (volume : Measure UnitAddCircle)
        (n := (-1 : ℤ)) (by decide : (-1 : ℤ) ≠ 0)
  have hf (z : ℝ) (hz : isNormalReal b z) : isNormalReal b (-z) := by
    have h := (isNormalReal_iff_isUniformlyDistributedCircle_power hb z).1 hz
    apply (isNormalReal_iff_isUniformlyDistributedCircle_power hb (-z)).2
    simpa only [AddCircle.coe_neg, smul_neg] using
      isUniformlyDistributedCircle_comp_of_measurePreserving h
        (T := fun y : UnitAddCircle => -y) continuous_neg hp
  exact ⟨fun h => by simpa using hf (-x) h, hf x⟩

/-- Multiplication by a nonzero integer preserves and reflects normality. -/
theorem isNormalReal_int_mul_iff {b : ℕ} (hb : 2 ≤ b) (m : ℤ) (hm : m ≠ 0) (x : ℝ) :
    isNormalReal b ((m : ℝ) * x) ↔ isNormalReal b x := by
  obtain ⟨r, rfl | rfl⟩ := Int.eq_nat_or_neg m
  · rw [Int.cast_natCast]
    exact isNormalReal_nat_mul_iff hb (by omega) x
  · rw [Int.cast_neg, Int.cast_natCast, neg_mul, isNormalReal_neg_iff hb]
    exact isNormalReal_nat_mul_iff hb (by omega) x

/-- Multiplication by a nonzero rational preserves and reflects normality. -/
theorem isNormalReal_rat_mul_iff {b : ℕ} (hb : 2 ≤ b) (q : ℚ) (hq : q ≠ 0) (x : ℝ) :
    isNormalReal b ((q : ℝ) * x) ↔ isNormalReal b x := by
  have he : (q.den : ℝ) * ((q : ℝ) * x) = (q.num : ℝ) * x := by
    rw [Rat.cast_def, ← mul_assoc, mul_comm (q.den : ℝ), div_mul_cancel₀ _ (by positivity)]
  have hn : q.num ≠ 0 := by
    intro h
    exact hq (Rat.num_eq_zero.mp h)
  rw [← isNormalReal_nat_mul_iff hb q.den_pos ((q : ℝ) * x), he,
    isNormalReal_int_mul_iff hb _ hn]

private theorem isNormalReal_add_rat_of_isNormalReal {b : ℕ} (hb : 2 ≤ b) (x : ℝ)
    (q : ℚ) (h : isNormalReal b x) :
    isNormalReal b (x + q) := by
  classical
  let m := q.den
  let t : UnitAddCircle := ((q : ℝ) : UnitAddCircle)
  have ht : m • t = 0 := by
    change m • ((q : ℝ) : UnitAddCircle) = 0
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Rat.cast_def,
      mul_comm (m : ℝ), div_mul_cancel₀ _ (by positivity)]
    exact (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨q.num, by simp⟩
  have hm : 0 < m := q.den_pos
  have hx := (isNormalReal_iff_isUniformlyDistributedCircle_power hb x).1 h
  apply (isNormalReal_iff_isUniformlyDistributedCircle_power hb (x + q)).2
  apply isUniformlyDistributedCircle_of_eventuallyDominatesOrbitTests hb _ (C := (m : ℝ)) (by positivity)
  intro f hf ε hε
  let z : ℕ → UnitAddCircle := fun n => b^n • (x : UnitAddCircle)
  let F (j : Fin m) (n : ℕ) := f (z n + circleGridPoint m j)
  have hlim (j : Fin m) :
      Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N.succ, F j n) / (N.succ : ℝ)) atTop
        (𝓝 (∫ x, f x)) := by
    have hj := isUniformlyDistributedCircle_comp_of_measurePreserving hx
      (continuous_id.add continuous_const)
      (measurePreserving_add_right (volume : Measure UnitAddCircle) (circleGridPoint m j))
    exact (isUniformlyDistributedCircle_iff_testAverage _).1 hj f
  have hsum : Tendsto (fun N : ℕ => ∑ j : Fin m,
      (∑ n ∈ Finset.range N.succ, F j n) / (N.succ : ℝ)) atTop
      (𝓝 ((m : ℝ) * ∫ x, f x)) := by
    have he : (∑ _ : Fin m, ∫ x, f x) = (m : ℝ) * ∫ x, f x := by simp [nsmul_eq_mul]
    rw [← he]
    exact tendsto_finsetSum _ fun j _ => hlim j
  filter_upwards [(tendsto_order.1 hsum).2 _ (lt_add_of_pos_right _ hε)] with N hN
  rw [integral_empiricalSequenceMeasure]
  apply le_trans _ hN.le
  rw [← Finset.sum_div, Finset.sum_comm]
  apply div_le_div_of_nonneg_right _ (by positivity)
  apply Finset.sum_le_sum
  intro n _
  have hnt : m • (b^n • t) = 0 := by rw [smul_smul, mul_comm, ← smul_smul, ht, nsmul_zero]
  obtain ⟨j, hj⟩ := exists_circleGridPoint_of_nsmul_zero hm hnt
  simp only [AddCircle.coe_add, nsmul_add]
  change f (z n + b^n • t) ≤ ∑ j, F j n
  rw [← hj]
  change F j n ≤ ∑ k, F k n
  exact Finset.single_le_sum (f := fun k => F k n)
    (fun k _ => hf (z n + circleGridPoint m k)) (Finset.mem_univ j)

/-- Rational translations preserve and reflect base normality. -/
theorem isNormalReal_add_rat_iff {b : ℕ} (hb : 2 ≤ b) (x : ℝ) (q : ℚ) :
    isNormalReal b (x + q) ↔ isNormalReal b x := by
  constructor
  · intro h
    have he := isNormalReal_add_rat_of_isNormalReal hb (x + q) (-q) h
    simpa only [Rat.cast_neg, add_neg_cancel_right] using he
  · exact isNormalReal_add_rat_of_isNormalReal hb x q

/-- The full rational-affine invariance, including negative coefficients
and rational denominators sharing factors with the radix base. -/
theorem isNormalReal_rat_affine_iff {b : ℕ} (hb : 2 ≤ b) (q r : ℚ)
    (hq : q ≠ 0) (x : ℝ) :
    isNormalReal b ((q : ℝ) * x + r) ↔ isNormalReal b x :=
  (isNormalReal_add_rat_iff hb _ r).trans (isNormalReal_rat_mul_iff hb q hq x)

end Normality
