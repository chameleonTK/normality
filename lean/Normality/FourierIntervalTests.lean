module

public import Normality.FourierLimits

@[expose] public section

namespace Normality

open Filter MeasureTheory
open scoped ENNReal Topology

local instance : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩

/-- For a fixed interval and tolerance, only finitely many Fourier
coefficients need to be small. This is uniform over probability measures. -/
theorem finite_fourier_tests_control_arc {u v ε : ℝ}
    (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1) (hlen : v < u+1) (hε : 0 < ε) :
    ∃ K : ℕ, ∀ μ : ProbabilityMeasure UnitAddCircle,
      (∀ h : ℤ, h ≠ 0 → h.natAbs ≤ K →
        ‖∫ x, fourier h x ∂(μ : Measure UnitAddCircle)‖ ≤ ((K : ℝ)+1)⁻¹) →
      |((μ : Measure UnitAddCircle) (((↑) : ℝ → UnitAddCircle) '' Set.Ico u v)).toReal -
        (v-u)| < ε := by
  classical
  let arc : Set UnitAddCircle := ((↑) : ℝ → UnitAddCircle) '' Set.Ico u v
  let haar : ProbabilityMeasure UnitAddCircle := ⟨volume, ⟨UnitAddCircle.measure_univ⟩⟩
  by_contra! h
  change ∀ K : ℕ, ∃ μ : ProbabilityMeasure UnitAddCircle,
      (∀ h : ℤ, h ≠ 0 → h.natAbs ≤ K →
        ‖∫ x, fourier h x ∂(μ : Measure UnitAddCircle)‖ ≤ ((K : ℝ)+1)⁻¹) ∧
      ε ≤ |((μ : Measure UnitAddCircle) arc).toReal-(v-u)| at h
  choose μ hμ hbad using h
  have hlim : Tendsto μ atTop (𝓝 haar) := by
    rw [tendsto_probabilityMeasure_iff_fourier]
    intro k
    by_cases hk : k = 0
    · subst k
      simp [haar, Measure.real]
    · have hz : (∫ x, fourier k x ∂(haar : Measure UnitAddCircle)) = 0 :=
        integral_fourier_nonzero hk
      rw [hz, tendsto_zero_iff_norm_tendsto_zero]
      have hinv : Tendsto (fun n : ℕ => (((n : ℝ)+1)⁻¹)) atTop (𝓝 0) := by
        apply tendsto_inv_atTop_zero.comp
        exact tendsto_atTop_mono (fun _ => le_add_of_nonneg_right zero_le_one)
          tendsto_natCast_atTop_atTop
      apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) _ hinv
      filter_upwards [eventually_ge_atTop k.natAbs] with n hn
      exact hμ n k hk hn
  have hb : (haar : Measure UnitAddCircle) (frontier arc) = 0 :=
    measure_mono_null frontier_arc_subset
      (measure_union_null (volume_circle_singleton (u : UnitAddCircle))
        (volume_circle_singleton (v : UnitAddCircle)))
  have hmass : (haar : Measure UnitAddCircle) arc = ENNReal.ofReal (v-u) :=
    volume_arc hu hv (measurableSet_arc huv hlen)
  have hc := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' hlim hb
  rw [hmass] at hc
  have hr := (ENNReal.tendsto_toReal ENNReal.ofReal_ne_top).comp hc
  rw [ENNReal.toReal_ofReal (sub_nonneg.mpr huv.le)] at hr
  obtain ⟨n, hn⟩ := ((Metric.tendsto_nhds.mp hr) ε hε).exists
  exact (not_lt_of_ge (hbad n)) (by simpa only [Function.comp_apply, Real.dist_eq] using hn)

/-- Short prefixes can be tested against the same finite mode list
as long prefixes when errors are measured against a common cutoff M. -/
theorem finite_fourier_tests_control_prefix {u v ε : ℝ}
    (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1) (hlen : v < u+1) (hε : 0 < ε) :
    ∃ K : ℕ, ∃ τ : ℝ, 0 < τ ∧ ∀ (M N : ℕ), N ≤ M → ∀ x : ℕ → ℝ,
      (∀ n, x n ∈ Set.Ico (0 : ℝ) 1) →
      (∀ h : ℤ, h ≠ 0 → h.natAbs ≤ K →
        ‖∑ n ∈ Finset.range N, fourier h (x n : UnitAddCircle)‖ ≤ τ*M) →
      |(((Finset.range N).filter (fun n => x n ∈ Set.Ico u v)).card : ℝ) -
          (v-u)*(N : ℝ)| ≤ ε*M := by
  classical
  obtain ⟨K, hK⟩ := finite_fourier_tests_control_arc hu huv hv hlen hε
  let τ := ((K : ℝ)+1)⁻¹*ε
  refine ⟨K, τ, by dsimp [τ]; positivity, ?_⟩
  intro M N hNM x hx hFourier
  let arc : Set UnitAddCircle := ((↑) : ℝ → UnitAddCircle) '' Set.Ico u v
  have hvol₀ : 0 ≤ v-u := sub_nonneg.mpr huv.le
  have hvol₁ : v-u ≤ 1 := by linarith
  by_cases hshort : (N : ℝ) ≤ ε*M
  · have hcount : ((Finset.filter (fun n => x n ∈ Set.Ico u v) (Finset.range N)).card : ℝ) ≤ N := by
      exact_mod_cast (Finset.card_filter_le _ _).trans_eq (Finset.card_range N)
    have hz : 0 ≤ (v-u)*(N : ℝ) := by positivity
    have hz' : (v-u)*(N : ℝ) ≤ N := mul_le_of_le_one_left (Nat.cast_nonneg _) hvol₁
    have hc₀ : (0 : ℝ) ≤ ((Finset.range N).filter (fun n => x n ∈ Set.Ico u v)).card :=
      Nat.cast_nonneg _
    exact (abs_le.mpr ⟨by linarith, by linarith⟩).trans hshort
  have hpos : 0 < N := by
    have h : (0 : ℝ) < N := (mul_nonneg hε.le (Nat.cast_nonneg M)).trans_lt (lt_of_not_ge hshort)
    exact_mod_cast h
  let μ := empiricalSequenceMeasure (fun n => (x n : UnitAddCircle)) (N-1)
  have hN : N-1+1 = N := by omega
  have hNreal : (0 : ℝ) < N := Nat.cast_pos.mpr hpos
  have hμ := hK μ (by
    intro h hh hk
    unfold μ
    rw [integral_fourier_empirical]
    change ‖(∑ n ∈ Finset.range (N-1+1), fourier h (x n : UnitAddCircle)) /
      ((N-1+1 : ℕ) : ℂ)‖ ≤ _
    rw [hN, norm_div, Complex.norm_natCast]
    apply (div_le_iff₀ hNreal).mpr
    exact (hFourier h hh hk).trans (by
      dsimp [τ]
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left (lt_of_not_ge hshort).le (by positivity)))
  have hset : MeasurableSet arc := measurableSet_arc huv hlen
  have htest (n : ℕ) : (x n : UnitAddCircle) ∈ arc ↔ x n ∈ Set.Ico u v :=
    mem_arc_iff hu hv (hx n)
  change |((μ : Measure UnitAddCircle) arc).toReal-(v-u)| < ε at hμ
  rw [show (μ : Measure UnitAddCircle) =
      ↑(empiricalSequenceMeasure (fun n => (x n : UnitAddCircle)) (N-1)) from rfl,
    empirical_apply_toReal _ _ hset] at hμ
  simp only [show (N-1).succ = N by omega, htest] at hμ
  have he : |(((Finset.range N).filter (fun n => x n ∈ Set.Ico u v)).card : ℝ) -
      (v-u)*(N : ℝ)| / (N : ℝ) < ε := by
    have he₁ : ((((Finset.range N).filter (fun n => x n ∈ Set.Ico u v)).card : ℝ) -
      (v-u)*(N : ℝ))/(N : ℝ) =
      (((Finset.range N).filter (fun n => x n ∈ Set.Ico u v)).card : ℝ)/(N : ℝ)-(v-u) := by
      rw [sub_div, mul_div_cancel_right₀ _ hNreal.ne']
    rw [← he₁, abs_div, abs_of_pos hNreal] at hμ
    exact hμ
  exact ((div_lt_iff₀ hNreal).mp he).le.trans
    (mul_le_mul_of_nonneg_left (by exact_mod_cast hNM) hε.le)

end Normality
