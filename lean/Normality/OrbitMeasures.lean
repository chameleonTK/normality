module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

@[expose] public section

/-!
# Invariance of weak limits of empirical orbit measures
-/

namespace Normality

open Filter MeasureTheory
open scoped BoundedContinuousFunction ENNReal Topology

variable {X : Type*} [MeasurableSpace X]

/-- The empirical probability measure on the first `N + 1` sequence values,
counting repetitions. Indexing by `N + 1` makes every prefix nonempty. -/
noncomputable def empiricalSequenceMeasure (x : ℕ → X) (N : ℕ) : ProbabilityMeasure X :=
  ⟨((N.succ : ℝ≥0∞)⁻¹) • ∑ n ∈ Finset.range N.succ, Measure.dirac (x n), by
    refine ⟨?_⟩
    rw [Measure.smul_apply, Measure.finsetSum_apply]
    simp [ENNReal.inv_mul_cancel]⟩

/-- The empirical probability measure on the first `N + 1` orbit points. -/
noncomputable def empiricalOrbitMeasure (T : X → X) (x : X) (N : ℕ) :
    ProbabilityMeasure X :=
  empiricalSequenceMeasure (fun n => (T^[n]) x) N

/-- Integration against an empirical sequence measure is a finite average. -/
theorem integral_empiricalSequenceMeasure [MeasurableSingletonClass X]
    (x : ℕ → X) (N : ℕ) (f : X → ℝ) :
    ∫ y, f y ∂(empiricalSequenceMeasure x N : Measure X) =
      (∑ n ∈ Finset.range N.succ, f (x n)) / (N.succ : ℝ) := by
  change ∫ y, f y ∂(((N.succ : ℝ≥0∞)⁻¹) •
      ∑ n ∈ Finset.range N.succ, Measure.dirac (x n)) = _
  rw [integral_smul_measure, integral_finsetSum_measure (fun _ _ => integrable_dirac (by simp))]
  simp only [ENNReal.toReal_inv, ENNReal.toReal_natCast, smul_eq_mul, integral_dirac,
    div_eq_inv_mul]

/-- On a compact metric space, sequences whose pointwise distance tends to
zero have the same weak empirical limit whenever either limit exists. -/
theorem tendsto_empiricalSequenceMeasure_iff_of_tendsto_dist [MetricSpace X] [CompactSpace X]
    [BorelSpace X] (x y : ℕ → X) (μ : ProbabilityMeasure X)
    (hxy : Tendsto (fun n => dist (x n) (y n)) atTop (𝓝 0)) :
    Tendsto (empiricalSequenceMeasure x) atTop (𝓝 μ) ↔
      Tendsto (empiricalSequenceMeasure y) atTop (𝓝 μ) := by
  simp only [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto,
    integral_empiricalSequenceMeasure]
  apply forall_congr'
  intro f
  have hdiff : Tendsto (fun n => f (x n) - f (y n)) atTop (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    have huc := CompactSpace.uniformContinuous_of_continuous f.continuous
    obtain ⟨δ, hδ, htest⟩ := Metric.uniformContinuous_iff.mp huc ε hε
    filter_upwards [(Metric.tendsto_nhds.mp hxy δ hδ)] with n hn
    have hdist : dist (x n) (y n) < δ := by
      simpa only [Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg] using hn
    simpa only [Real.dist_eq, sub_zero] using htest hdist
  have havg :
      Tendsto (fun N : ℕ =>
        (∑ n ∈ Finset.range N.succ, f (x n)) / (N.succ : ℝ) -
          (∑ n ∈ Finset.range N.succ, f (y n)) / (N.succ : ℝ)) atTop (𝓝 0) := by
    simpa only [div_eq_inv_mul, ← mul_sub, ← Finset.sum_sub_distrib] using
      (tendsto_add_atTop_iff_nat 1).2 hdiff.cesaro
  constructor
  · intro hx
    simpa only [sub_sub_cancel, sub_zero] using hx.sub havg
  · intro hy
    simpa only [sub_add_cancel, zero_add] using havg.add hy

/-- Equidistribution on the circle is weak empirical convergence to its
normalized Haar measure. -/
def isUniformlyDistributedCircle (x : ℕ → UnitAddCircle) : Prop :=
  Tendsto (empiricalSequenceMeasure x) atTop
    (𝓝 (⟨volume, ⟨UnitAddCircle.measure_univ⟩⟩ : ProbabilityMeasure UnitAddCircle))

/-- Moving every empirical orbit point forward once changes the average of a
bounded continuous test by a normalized endpoint difference. -/
private theorem tendsto_integral_map_sub_empiricalOrbitMeasure [MetricSpace X] [BorelSpace X]
    (T : X → X) (hT : Continuous T) (x : X) (f : X →ᵇ ℝ) :
    Tendsto (fun N : ℕ =>
      (∫ y, f y ∂((empiricalOrbitMeasure T x N).map T : Measure X)) -
        ∫ y, f y ∂(empiricalOrbitMeasure T x N : Measure X)) atTop (𝓝 0) := by
  have hformula (N : ℕ) :
      (∫ y, f y ∂((empiricalOrbitMeasure T x N).map T : Measure X)) -
          ∫ y, f y ∂(empiricalOrbitMeasure T x N : Measure X) =
        (f ((T^[N.succ]) x) - f x) / (N.succ : ℝ) := by
    rw [ProbabilityMeasure.toMeasure_map,
      integral_map hT.measurable.aemeasurable f.continuous.aestronglyMeasurable,
      empiricalOrbitMeasure, integral_empiricalSequenceMeasure, integral_empiricalSequenceMeasure,
      ← sub_div, ← Finset.sum_sub_distrib]
    simp_rw [← Function.iterate_succ_apply']
    rw [Finset.sum_range_sub (fun n => f ((T^[n]) x))]
    rfl
  simp_rw [hformula]
  have hnorm (y : X) : |f y| ≤ ‖f‖ := by
    simpa only [Real.norm_eq_abs] using f.norm_coe_le_norm y
  have hdenom : Tendsto (fun N : ℕ => (N.succ : ℝ)) atTop atTop :=
    (tendsto_add_atTop_iff_nat 1).2 tendsto_natCast_atTop_atTop
  refine tendsto_bdd_div_atTop_nhds_zero
    (b := -‖f‖ - f x) (B := ‖f‖ - f x)
    (Eventually.of_forall (fun N => ?_)) (Eventually.of_forall (fun N => ?_)) hdenom
  · exact sub_le_sub_right (abs_le.mp (hnorm ((T^[N.succ]) x))).1 _
  · exact sub_le_sub_right (abs_le.mp (hnorm ((T^[N.succ]) x))).2 _

/-- Every weak subsequential limit of empirical orbit measures for a
continuous self-map of a metric Borel space is invariant. -/
theorem measurePreserving_of_tendsto_empiricalOrbitMeasure [MetricSpace X] [BorelSpace X]
    (T : X → X) (hT : Continuous T) (x : X) {φ : ℕ → ℕ} (hφ : Tendsto φ atTop atTop)
    (μ : ProbabilityMeasure X)
    (hμ : Tendsto (fun n => empiricalOrbitMeasure T x (φ n)) atTop (𝓝 μ)) :
    MeasurePreserving T (μ : Measure X) (μ : Measure X) := by
  have hmap := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hμ hT
  have hmapToSelf :
      Tendsto (fun n => (empiricalOrbitMeasure T x (φ n)).map T) atTop (𝓝 μ) := by
    apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.2
    intro f
    have hdiff := (tendsto_integral_map_sub_empiricalOrbitMeasure T hT x f).comp hφ
    have htest := ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.1 hμ f
    simpa only [Function.comp_def, sub_add_cancel, zero_add] using hdiff.add htest
  exact ⟨hT.measurable, congrArg ProbabilityMeasure.toMeasure
    (tendsto_nhds_unique hmap hmapToSelf)⟩

/-- In particular, this applies to multiplication by a fixed base on
`ℝ / ℤ`, expressed as natural scalar multiplication on the additive circle. -/
theorem measurePreserving_circleMul_of_tendsto_empiricalOrbitMeasure (b : ℕ)
    (x : UnitAddCircle) {φ : ℕ → ℕ} (hφ : Tendsto φ atTop atTop)
    (μ : ProbabilityMeasure UnitAddCircle)
    (hμ : Tendsto (fun n => empiricalOrbitMeasure (fun y : UnitAddCircle => b • y) x (φ n))
      atTop (𝓝 μ)) :
    MeasurePreserving (fun y : UnitAddCircle => b • y) (μ : Measure UnitAddCircle)
      (μ : Measure UnitAddCircle) :=
  measurePreserving_of_tendsto_empiricalOrbitMeasure _ (continuous_nsmul b) x hφ μ hμ

end Normality
