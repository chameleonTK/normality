module

public import Normality.RectangleAverages
public import Normality.OrbitMeasures

@[expose] public section

namespace Normality

open Filter MeasureTheory
open scoped BoundedContinuousFunction ENNReal Topology

variable {X : Type*} [MeasurableSpace X]

/-- Empirical probability on the first `(M + 1) × (N + 1)` points of an array. -/
noncomputable def empiricalRectangleMeasure (x : ℕ → ℕ → X) (M N : ℕ) :
    ProbabilityMeasure X :=
  ⟨(((M.succ * N.succ : ℕ) : ℝ≥0∞)⁻¹) •
    ∑ p ∈ (Finset.range M.succ ×ˢ Finset.range N.succ), Measure.dirac (x p.1 p.2), by
    refine ⟨?_⟩
    rw [Measure.smul_apply, Measure.finsetSum_apply]
    simp only [Measure.dirac_apply_of_mem (Set.mem_univ _), Finset.sum_const, nsmul_eq_mul,
      Finset.card_product, Finset.card_range, mul_one]
    exact ENNReal.inv_mul_cancel (by positivity) (ENNReal.natCast_ne_top _)⟩

/-- Integration against the empirical rectangle is the rectangular average. -/
theorem integral_empiricalRectangleMeasure [MeasurableSingletonClass X]
    (x : ℕ → ℕ → X) (M N : ℕ) (f : X → ℝ) :
    ∫ y, f y ∂(empiricalRectangleMeasure x M N : Measure X) =
      rectangleAverage (fun m n => f (x m n)) M.succ N.succ := by
  change ∫ y, f y ∂((((M.succ * N.succ : ℕ) : ℝ≥0∞)⁻¹) •
    ∑ p ∈ (Finset.range M.succ ×ˢ Finset.range N.succ), Measure.dirac (x p.1 p.2)) = _
  rw [integral_smul_measure, integral_finsetSum_measure (fun _ _ => integrable_dirac (by simp)),
    Finset.sum_product, rectangleAverage]
  simp only [ENNReal.toReal_inv, ENNReal.toReal_mul, ENNReal.toReal_natCast, Nat.cast_mul, smul_eq_mul,
    integral_dirac, div_eq_inv_mul]

variable [MetricSpace X] [BorelSpace X]

private theorem measurePreserving_of_tendsto_empiricalRectangleMeasure_first
    {ι : Type*} {l : Filter ι} [l.NeBot] {M N : ι → ℕ}
    (hM : Tendsto M l atTop) (x : ℕ → ℕ → X)
    (T : X → X) (hT : Continuous T) (hshift : ∀ m n, T (x m n) = x (m + 1) n)
    (μ : ProbabilityMeasure X)
    (hμ : Tendsto (fun k => empiricalRectangleMeasure x (M k) (N k)) l (𝓝 μ)) :
    MeasurePreserving T (μ : Measure X) (μ : Measure X) := by
  have hmap := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ hT
  have hmapToSelf :
      Tendsto (fun k => (empiricalRectangleMeasure x (M k) (N k)).map T) l (𝓝 μ) := by
    apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.2
    intro f
    have htest := ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.1 hμ f
    have hdiff : Tendsto (fun k =>
        (∫ y, f y ∂((empiricalRectangleMeasure x (M k) (N k)).map T : Measure X)) -
          ∫ y, f y ∂(empiricalRectangleMeasure x (M k) (N k) : Measure X)) l (𝓝 0) := by
      simp_rw [ProbabilityMeasure.toMeasure_map,
        integral_map hT.measurable.aemeasurable f.continuous.aestronglyMeasurable,
        integral_empiricalRectangleMeasure, hshift]
      have hbound : Tendsto (fun k => 2 * ‖f‖ / ((M k).succ : ℝ)) l (𝓝 0) :=
        tendsto_const_nhds.div_atTop
          (((tendsto_add_atTop_iff_nat 1).2 tendsto_natCast_atTop_atTop).comp hM)
      refine squeeze_zero_norm (fun k => ?_) hbound
      rw [Real.norm_eq_abs]
      exact abs_rectangleAverage_shift_first_le (fun m n => f (x m n)) _ _
        (fun m n => by simpa only [Real.norm_eq_abs] using f.norm_coe_le_norm (x m n))
        (Nat.succ_pos _)
    simpa only [sub_add_cancel, zero_add] using hdiff.add htest
  exact ⟨hT.measurable, congrArg ProbabilityMeasure.toMeasure
    (tendsto_nhds_unique hmap hmapToSelf)⟩

/-- If each coordinate shift is induced by a continuous self-map, then any
weak empirical limit with both side lengths diverging is invariant under both maps. -/
theorem measurePreserving_of_tendsto_empiricalRectangleMeasure
    {ι : Type*} {l : Filter ι} [l.NeBot] {M N : ι → ℕ}
    (hM : Tendsto M l atTop) (hN : Tendsto N l atTop) (x : ℕ → ℕ → X)
    (T U : X → X) (hT : Continuous T) (hU : Continuous U)
    (hfirst : ∀ m n, T (x m n) = x (m + 1) n)
    (hsecond : ∀ m n, U (x m n) = x m (n + 1))
    (μ : ProbabilityMeasure X)
    (hμ : Tendsto (fun k => empiricalRectangleMeasure x (M k) (N k)) l (𝓝 μ)) :
    MeasurePreserving T (μ : Measure X) (μ : Measure X) ∧
      MeasurePreserving U (μ : Measure X) (μ : Measure X) := by
  refine ⟨measurePreserving_of_tendsto_empiricalRectangleMeasure_first
    hM x T hT hfirst μ hμ, ?_⟩
  apply measurePreserving_of_tendsto_empiricalRectangleMeasure_first
    (N := M) hN (fun n m => x m n) U hU (fun n m => hsecond m n) μ
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.2
  intro f
  have htest := ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.1 hμ f
  simp_rw [integral_empiricalRectangleMeasure, rectangleAverage] at htest ⊢
  convert htest using 2 with k
  rw [Finset.sum_comm, mul_comm ((N k).succ : ℝ)]

/-- In particular, a given weak rectangular limit of multiplication by two
fixed bases on the circle is invariant under each multiplication. -/
theorem measurePreserving_circleMul_of_tendsto_empiricalRectangleMeasure
    {ι : Type*} {l : Filter ι} [l.NeBot] {M N : ι → ℕ}
    (hM : Tendsto M l atTop) (hN : Tendsto N l atTop) (a b : ℕ) (x : UnitAddCircle)
    (μ : ProbabilityMeasure UnitAddCircle)
    (hμ : Tendsto (fun k =>
      empiricalRectangleMeasure (fun m n => (a ^ m * b ^ n) • x) (M k) (N k)) l (𝓝 μ)) :
    MeasurePreserving (fun y : UnitAddCircle => a • y) (μ : Measure UnitAddCircle)
        (μ : Measure UnitAddCircle) ∧
      MeasurePreserving (fun y : UnitAddCircle => b • y) (μ : Measure UnitAddCircle)
        (μ : Measure UnitAddCircle) := by
  apply measurePreserving_of_tendsto_empiricalRectangleMeasure
    hM hN _ _ _ (continuous_nsmul a) (continuous_nsmul b) ?_ ?_ μ hμ
  · intro m n
    rw [smul_smul, pow_succ]
    congr 1
    ac_rfl
  · intro m n
    rw [smul_smul, pow_succ]
    congr 1
    ac_rfl

end Normality
