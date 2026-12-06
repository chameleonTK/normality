module

public import Normality.FourierCharacters
public import Normality.CircleIntervals
public import Mathlib.Topology.MetricSpace.Equicontinuity

@[expose] public section

/-! # Fourier tests determine weak convergence on the unit circle -/

namespace Normality

open Filter MeasureTheory
open scoped BoundedContinuousFunction ENNReal Topology

local instance : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩

private theorem continuousTest_integrable (μ : ProbabilityMeasure UnitAddCircle)
    (f : C(UnitAddCircle, ℂ)) : Integrable f (μ : Measure UnitAddCircle) :=
  (ContinuousMap.equivBoundedOfCompact UnitAddCircle ℂ f).integrable _

private theorem integralTest_dist_le (μ : ProbabilityMeasure UnitAddCircle)
    (f g : C(UnitAddCircle, ℂ)) :
    dist (∫ x, f x ∂(μ : Measure UnitAddCircle)) (∫ x, g x ∂(μ : Measure UnitAddCircle)) ≤
      dist f g := by
  rw [dist_eq_norm, dist_eq_norm,
    ← integral_sub (continuousTest_integrable μ f) (continuousTest_integrable μ g)]
  have h := norm_integral_le_of_norm_le_const (μ := (μ : Measure UnitAddCircle))
    (Eventually.of_forall fun x => (f - g).norm_coe_le_norm x)
  simpa using h

/-- Character integrals determine weak convergence of probability
measures on the unit circle. -/
theorem tendsto_probabilityMeasure_iff_fourier {ι : Type*} {l : Filter ι}
    (μs : ι → ProbabilityMeasure UnitAddCircle) (μ : ProbabilityMeasure UnitAddCircle) :
    Tendsto μs l (𝓝 μ) ↔
      ∀ h : ℤ, Tendsto (fun i => ∫ x, fourier h x ∂(μs i : Measure UnitAddCircle)) l
        (𝓝 (∫ x, fourier h x ∂(μ : Measure UnitAddCircle))) := by
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_rclike_tendsto ℂ]
  constructor
  · intro h m
    exact h (ContinuousMap.equivBoundedOfCompact UnitAddCircle ℂ (fourier m))
  · intro h test
    let P : Submodule ℂ C(UnitAddCircle, ℂ) :=
      { carrier := {f | Tendsto (fun i => ∫ x, f x ∂(μs i : Measure UnitAddCircle)) l
          (𝓝 (∫ x, f x ∂(μ : Measure UnitAddCircle)))}
        zero_mem' := by simpa using (tendsto_const_nhds : Tendsto (fun _ : ι => (0 : ℂ)) l (𝓝 0))
        add_mem' := by
          intro f g hf hg
          simp only [Set.mem_ofPred_eq] at hf hg ⊢
          simpa only [ContinuousMap.add_apply, integral_add
            (continuousTest_integrable _ f) (continuousTest_integrable _ g)] using hf.add hg
        smul_mem' := by
          intro c f hf
          simp only [Set.mem_ofPred_eq] at hf ⊢
          simpa only [ContinuousMap.smul_apply, integral_smul] using hf.const_smul c }
    have hequi : Equicontinuous (fun i (f : C(UnitAddCircle, ℂ)) =>
        ∫ x, f x ∂(μs i : Measure UnitAddCircle)) := by
      intro f
      rw [Metric.equicontinuousAt_iff]
      intro ε hε
      refine ⟨ε, hε, fun g hfg i => (integralTest_dist_le (μs i) f g).trans_lt ?_⟩
      rw [dist_comm]
      exact hfg
    have hlimit : Continuous (fun f : C(UnitAddCircle, ℂ) =>
        ∫ x, f x ∂(μ : Measure UnitAddCircle)) :=
      (LipschitzWith.of_dist_le_mul (K := 1) (fun f g => by
        simpa using integralTest_dist_le μ f g)).continuous
    have hclosed : IsClosed (P : Set C(UnitAddCircle, ℂ)) :=
      hequi.isClosed_setOfPred_tendsto hlimit
    have hspan : Submodule.span ℂ (Set.range (@fourier 1)) ≤ P :=
      Submodule.span_le.2 (by rintro f ⟨m, rfl⟩; exact h m)
    have htop : (⊤ : Submodule ℂ C(UnitAddCircle, ℂ)) ≤ P := by
      rw [← span_fourier_closure_eq_top]
      exact closure_minimal hspan hclosed
    exact htop (Submodule.mem_top
      (x := (ContinuousMap.equivBoundedOfCompact UnitAddCircle ℂ).symm test))

theorem integral_fourier_nonzero {h : ℤ} (hh : h ≠ 0) :
    (∫ x : UnitAddCircle, fourier h x) = 0 := by
  have hzero := integral_eq_zero_of_add_right_eq_neg (μ := @AddCircle.haarAddCircle 1 _)
    (fourier_add_half_inv_index hh (zero_lt_one : (0 : ℝ) < 1))
  simpa only [AddCircle.integral_haarAddCircle, inv_one, one_smul] using hzero

private theorem integral_fourier_empirical (x : ℕ → UnitAddCircle) (N : ℕ) (h : ℤ) :
    (∫ y, fourier h y ∂(empiricalSequenceMeasure x N : Measure UnitAddCircle)) =
      (∑ n ∈ Finset.range N.succ, fourier h (x n)) / (N.succ : ℂ) := by
  change (∫ y, fourier h y ∂(((N.succ : ℝ≥0∞)⁻¹) •
    ∑ n ∈ Finset.range N.succ, Measure.dirac (x n))) = _
  rw [integral_smul_measure, integral_finsetSum_measure (fun _ _ => integrable_dirac (by simp))]
  simp only [ENNReal.toReal_inv, ENNReal.toReal_natCast, integral_dirac, Complex.real_smul,
    Complex.ofReal_inv, Complex.ofReal_natCast, div_eq_inv_mul]

/-- The circle version of Weyl's criterion, expressed with all prefix lengths. -/
theorem isUniformlyDistributedCircle_iff_fourier_average (x : ℕ → UnitAddCircle) :
    isUniformlyDistributedCircle x ↔ ∀ h : ℤ, h ≠ 0 →
      Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, fourier h (x n)) / (N : ℂ))
        atTop (𝓝 0) := by
  let μ : ProbabilityMeasure UnitAddCircle := ⟨volume, ⟨UnitAddCircle.measure_univ⟩⟩
  change Tendsto (empiricalSequenceMeasure x) atTop (𝓝 μ) ↔ _
  rw [tendsto_probabilityMeasure_iff_fourier _ μ]
  constructor
  · intro hx h hh
    have hlim := hx h
    have hz : (∫ y, fourier h y ∂(μ : Measure UnitAddCircle)) = 0 :=
      integral_fourier_nonzero hh
    rw [hz] at hlim
    exact (tendsto_add_atTop_iff_nat 1).1 (by simpa only [integral_fourier_empirical] using hlim)
  · intro hx h
    by_cases hh : h = 0
    · subst h
      simp only [fourier_zero]
      have : IsProbabilityMeasure (volume : Measure UnitAddCircle) := ⟨UnitAddCircle.measure_univ⟩
      simp [μ]
    · have hz : (∫ y, fourier h y ∂(μ : Measure UnitAddCircle)) = 0 :=
        integral_fourier_nonzero hh
      rw [hz]
      simpa only [integral_fourier_empirical] using (tendsto_add_atTop_iff_nat 1).2 (hx h hh)

/-- Weyl's criterion for the half-open interval frequencies of real representatives. -/
theorem isUniformlyDistributed_iff_fourier_average {x : ℕ → ℝ}
    (hx : ∀ n, x n ∈ Set.Ico (0 : ℝ) 1) :
    isUniformlyDistributed x ↔ ∀ h : ℤ, h ≠ 0 →
      Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N,
        Complex.exp (2 * Real.pi * Complex.I * h * x n)) / (N : ℂ)) atTop (𝓝 0) := by
  have he : isUniformlyDistributed x ↔
      isUniformlyDistributedCircle (fun n => (x n : UnitAddCircle)) :=
    ⟨isUniformlyDistributedCircle_of_intervals, isUniformlyDistributed_of_circle hx⟩
  rw [he, isUniformlyDistributedCircle_iff_fourier_average]
  simp only [fourier_coe_apply, Complex.ofReal_one, div_one]

end Normality
