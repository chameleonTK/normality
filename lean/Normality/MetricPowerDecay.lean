module

public import Normality.PrefixInterpolation
public import Mathlib.Analysis.PSeries
public import Mathlib.MeasureTheory.Integral.Bochner.Basic

@[expose] public section

namespace Normality

open Filter Finset MeasureTheory
open scoped Topology

/-- A power saving in the second moment of a bounded sequence gives almost
everywhere convergence of its prefix averages to zero. -/
theorem ae_tendsto_complexPrefixMean_of_secondMoment_power {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsFiniteMeasure μ] (f : ℕ → Ω → ℂ)
    (hf : ∀ j, Measurable (f j)) (hunit : ∀ j x, ‖f j x‖ ≤ 1)
    {C ε : ℝ} (_hC : 0 ≤ C) (hε : 0 < ε)
    (hvar : ∀ N : ℕ, 0 < N →
      (∫ x, ‖∑ j ∈ range N, f j x‖ ^ 2 ∂μ) ≤ C * (N : ℝ) ^ (2 - ε)) :
    ∀ᵐ x ∂μ, Tendsto (fun N : ℕ => (∑ j ∈ range N, f j x) / (N : ℂ)) atTop (𝓝 0) := by
  obtain ⟨d, hd⟩ := exists_nat_gt (1 / ε)
  have hdε : 1 < (d : ℝ) * ε := (div_lt_iff₀ hε).mp hd
  have hd0 : 0 < d := by
    have hh : (0 : ℝ) < d := (by positivity : 0 < 1 / ε).trans hd
    exact_mod_cast hh
  let p (n : ℕ) := (n + 1) ^ d
  have hp0 (n : ℕ) : 0 < p n := pow_pos (Nat.succ_pos _) _
  have hp : StrictMono p := fun a b h => Nat.pow_lt_pow_left (Nat.succ_lt_succ h) hd0.ne'
  have hgap : Tendsto (fun n => (p (n+1) : ℝ) / (p n : ℝ)) atTop (𝓝 1) := by
    have hbase : Tendsto (fun n : ℕ => ((n : ℝ) + 1) / ((n : ℝ) + 2)) atTop (𝓝 1) := by
      convert (tendsto_natCast_div_add_atTop (1 : ℝ)).comp (tendsto_add_atTop_nat 1) using 1
      ext n
      simp only [Function.comp_apply]
      push_cast
      ring
    have h := (hbase.inv₀ one_ne_zero).pow d
    simpa [p, Nat.cast_pow, ← div_pow, inv_div, add_assoc] using h
  let A (N : ℕ) (x : Ω) : ℂ := (∑ j ∈ range N, f j x) / (N : ℂ)
  have hA (N : ℕ) : Measurable (A N) := (Finset.measurable_sum _ fun j _ => hf j).div_const _
  have hnorm (N : ℕ) (x : Ω) : ‖A N x‖ ≤ 1 := by
    change ‖(∑ j ∈ range N, f j x) / (N : ℂ)‖ ≤ _
    by_cases hn : N = 0
    · simp [hn]
    rw [norm_div, Complex.norm_natCast, div_le_one (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn))]
    calc
      ‖∑ j ∈ range N, f j x‖ ≤ ∑ j ∈ range N, ‖f j x‖ := norm_sum_le _ _
      _ ≤ ∑ _ ∈ range N, (1 : ℝ) := sum_le_sum fun j _ => hunit j x
      _ = _ := by simp
  have hint (N : ℕ) : Integrable (fun x => ‖A N x‖ ^ 2) μ := by
    apply Integrable.of_bound (((hA N).norm.pow_const 2).aestronglyMeasurable) 1
    filter_upwards with x
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    nlinarith [hnorm N x, norm_nonneg (A N x)]
  let I (N : ℕ) := ∫ x, ‖A N x‖ ^ 2 ∂μ
  have hI0 (N : ℕ) : 0 ≤ I N := integral_nonneg (fun _ => sq_nonneg _)
  have hI (N : ℕ) (hN : 0 < N) : I N ≤ C * (N : ℝ) ^ (-ε) := by
    have hNr : (0 : ℝ) < N := Nat.cast_pos.mpr hN
    simp only [I, A, norm_div, Complex.norm_natCast, div_pow, integral_div]
    refine (div_le_div_of_nonneg_right (hvar N hN) (sq_nonneg _)).trans_eq ?_
    rw [mul_div_assoc]
    congr 1
    rw [← Real.rpow_natCast, ← Real.rpow_sub hNr]
    norm_num
  have hsum : Summable (fun n => I (p n)) := by
    have hN : Summable (fun n : ℕ => ((n + 1 : ℕ) : ℝ) ^ (-(d : ℝ) * ε)) := by
      apply (summable_nat_add_iff (f := fun n : ℕ => (n : ℝ) ^ (-(d : ℝ) * ε)) 1).mpr
      exact Real.summable_nat_rpow.mpr (by linarith)
    refine (hN.mul_left C).of_nonneg_of_le (fun n => hI0 _) (fun n => (hI _ (hp0 n)).trans_eq ?_)
    simp only [p, Nat.cast_pow, ← Real.rpow_natCast_mul (by positivity : (0 : ℝ) ≤ (↑(n + 1) : ℝ))]
    congr 2
    ring
  have hlin :
      (∫⁻ x, ∑' n, ENNReal.ofReal (‖A (p n) x‖ ^ 2) ∂μ) < ⊤ := by
    rw [lintegral_tsum (fun n => (((hA (p n)).norm.pow_const 2).ennreal_ofReal).aemeasurable)]
    have heq (n : ℕ) : (∫⁻ x, ENNReal.ofReal (‖A (p n) x‖ ^ 2) ∂μ) =
        ENNReal.ofReal (I (p n)) :=
      (ofReal_integral_eq_lintegral_ofReal (hint _) (Eventually.of_forall fun _ => sq_nonneg _)).symm
    simp_rw [heq]
    exact hsum.tsum_ofReal_lt_top
  have hae : ∀ᵐ x ∂μ, (∑' n, ENNReal.ofReal (‖A (p n) x‖ ^ 2)) < ⊤ :=
    ae_lt_top (Measurable.tsum fun n => ((hA (p n)).norm.pow_const 2).ennreal_ofReal) hlin.ne
  filter_upwards [hae] with x hx
  have hsq : Summable fun n => ‖A (p n) x‖ ^ 2 :=
    (ENNReal.summable_toReal hx.ne).congr fun n => ENNReal.toReal_ofReal (sq_nonneg _)
  apply tendsto_complexPrefixMean_of_sampled_prefixes (fun n => f n x) 1 (fun n => hunit n x)
    p hp 0 hgap
  refine Metric.tendsto_atTop.mpr fun η hη => ?_
  obtain ⟨n₀, hn₀⟩ := Metric.tendsto_atTop.mp hsq.tendsto_atTop_zero (η ^ 2) (sq_pos_of_pos hη)
  refine ⟨n₀, fun n hn => ?_⟩
  change dist (A (p n) x) 0 < η
  rw [dist_zero_right]
  have hh := hn₀ n hn
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (sq_nonneg _)] at hh
  exact (sq_lt_sq₀ (norm_nonneg _) hη.le).mp hh

end Normality
