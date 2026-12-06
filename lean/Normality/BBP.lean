module

public import Normality.Definitions

@[expose] public section

/-! # The Bailey–Borwein–Plouffe series -/

namespace Normality

open MeasureTheory Set
open scoped Interval

/-- The unweighted coefficient of the base-16 BBP series. -/
noncomputable def bbpCoefficient (j : ℝ) : ℝ :=
  4 / (8*j + 1) - 2 / (8*j + 4) - 1 / (8*j + 5) - 1 / (8*j + 6)

theorem bbpCoefficient_eq_ratPoly (j : ℝ) (hj : 0 ≤ j) :
    bbpCoefficient j =
      (47 + 151*j + 120*j^2) / (15 + 194*j + 712*j^2 + 1024*j^3 + 512*j^4) := by
  have h₁ : 0 < 8*j + 1 := by positivity
  have h₄ : 0 < 8*j + 4 := by positivity
  have h₅ : 0 < 8*j + 5 := by positivity
  have h₆ : 0 < 8*j + 6 := by positivity
  have hP : 0 < 15 + 194*j + 712*j^2 + 1024*j^3 + 512*j^4 := by positivity
  unfold bbpCoefficient
  field_simp [h₁.ne', h₄.ne', h₅.ne', h₆.ne', hP.ne']
  ring

private theorem bbp_den_pos {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) :
    0 < 1 - y^8 / 16 := by
  have hpow : y^8 ≤ 1 := pow_le_one₀ hy.1 hy.2
  linarith

/-- The scaled BBP integrand in partial fractions, with both denominators
nonzero on the whole integration interval. -/
theorem bbp_integrand_eq_partialFractions {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) :
    (4 - 2*y^3 - y^4 - y^5) / (1 - y^8/16) =
      4*y / (y^2 - 2) + (8 - 4*y) / (y^2 - 2*y + 2) := by
  have hy2 : y^2 ≤ 1 := pow_le_one₀ hy.1 hy.2
  have h₁ : y^2 - 2 < 0 := by linarith
  have h₂ : 0 < y^2 - 2*y + 2 := by nlinarith [sq_nonneg (y-1)]
  rw [div_add_div (4*y) (8-4*y) h₁.ne h₂.ne']
  apply (div_eq_div_iff (bbp_den_pos hy).ne' (mul_ne_zero h₁.ne h₂.ne')).2
  ring

/-- The canceled quartic form of the scaled BBP integrand. -/
theorem bbp_integrand_eq_quartic {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) :
    (4 - 2*y^3 - y^4 - y^5) / (1 - y^8/16) =
      16*(y-1) / (y^4 - 2*y^3 + 4*y - 4) := by
  have hy2 : y^2 ≤ 1 := pow_le_one₀ hy.1 hy.2
  have h₁ : y^2 - 2 < 0 := by linarith
  have h₂ : 0 < y^2 - 2*y + 2 := by nlinarith [sq_nonneg (y-1)]
  have hq : y^4 - 2*y^3 + 4*y - 4 = (y^2 - 2) * (y^2 - 2*y + 2) := by ring
  rw [hq]
  apply (div_eq_div_iff (bbp_den_pos hy).ne' (mul_ne_zero h₁.ne h₂.ne')).2
  ring

/-- Integrate the geometric expansion on `[0,1]` under a summable bound. -/
theorem hasSum_bbpIntegral (s : ℕ) :
    HasSum (fun n : ℕ => (1/16 : ℝ)^n / (8*n + s + 1))
      (∫ y : ℝ in 0..1, y^s / (1 - y^8/16)) := by
  let F (n : ℕ) (y : ℝ) := (1/16 : ℝ)^n * y^(8*n+s)
  have hu : uIcc (0 : ℝ) 1 = Icc (0 : ℝ) 1 := uIcc_of_le zero_le_one
  have hgeo := summable_geometric_of_lt_one (by norm_num : 0 ≤ (1/16 : ℝ))
    (by norm_num : (1/16 : ℝ) < 1)
  have h : HasSum (fun n => ∫ y in (0 : ℝ)..1, F n y)
      (∫ y : ℝ in 0..1, y^s / (1 - y^8/16)) := by
    refine intervalIntegral.hasSum_integral_of_dominated_convergence (fun n _ => (1/16 : ℝ)^n)
      (fun n => (show Continuous (F n) by unfold F; fun_prop).aestronglyMeasurable)
      (fun n => ae_of_all _ (fun y hy => ?_))
      (ae_of_all _ (fun _ _ => hgeo)) intervalIntegrable_const
      (ae_of_all _ (fun y hy => ?_))
    · have hy' := uIoc_subset_uIcc hy
      rw [hu] at hy'
      have hy₀ := hy'.1
      rw [Real.norm_eq_abs, abs_of_nonneg (by dsimp [F]; positivity : 0 ≤ F n y)]
      exact mul_le_of_le_one_right (by positivity) (pow_le_one₀ hy'.1 hy'.2)
    · have hy' := uIoc_subset_uIcc hy
      rw [hu] at hy'
      have hratio₀ : 0 ≤ y^8 / 16 := by positivity
      have hratio₁ : y^8 / 16 < 1 := sub_pos.mp (bbp_den_pos hy')
      convert (hasSum_geometric_of_lt_one hratio₀ hratio₁).mul_left (y^s) using 1
      · funext n
        simp [F, pow_add, pow_mul, div_pow, one_div]
        ring
      · rw [div_eq_mul_inv]
  have hterm (n : ℕ) : (∫ y in (0 : ℝ)..1, F n y) =
      (1/16 : ℝ)^n / (8*n + s + 1) := by
    unfold F
    rw [intervalIntegral.integral_const_mul, integral_pow]
    have hpos : 0 < 8*n+s+1 := by omega
    simp [zero_pow hpos.ne', div_eq_mul_inv, Nat.cast_add, Nat.cast_mul]
  simpa only [hterm] using h

/-- The definite integral in the BBP proof has value `π`. -/
theorem bbp_integral_eq_pi :
    (∫ y : ℝ in 0..1, (4 - 2*y^3 - y^4 - y^5) / (1 - y^8/16)) = Real.pi := by
  let f (y : ℝ) := (4 - 2*y^3 - y^4 - y^5) / (1 - y^8/16)
  let p (y : ℝ) := 2 * Real.log (2-y^2) - 2 * Real.log (y^2-2*y+2) +
    4 * Real.arctan (y-1)
  have hp (y : ℝ) (hy : y ∈ Icc (0 : ℝ) 1) : HasDerivAt p (f y) y := by
    have hy2 : y^2 ≤ 1 := pow_le_one₀ hy.1 hy.2
    have h₁ : 0 < 2-y^2 := by linarith
    have h₂ : 0 < y^2-2*y+2 := by nlinarith [sq_nonneg (y-1)]
    have hA : HasDerivAt (fun x : ℝ => 2-x^2) (-2*y) y := by
      convert (hasDerivAt_const y (2 : ℝ)).sub ((hasDerivAt_id y).pow 2) using 1
      · rfl
      · norm_num [id]
    have hB : HasDerivAt (fun x : ℝ => x^2-2*x+2) (2*y-2) y := by
      convert (((hasDerivAt_id y).pow 2).sub ((hasDerivAt_id y).const_mul 2)).add_const 2 using 1
      · rfl
      · norm_num [id]
    have hC : HasDerivAt (fun x : ℝ => x-1) 1 y := (hasDerivAt_id y).sub_const 1
    have h := (((hA.log h₁.ne').const_mul 2).sub ((hB.log h₂.ne').const_mul 2)).add
      (hC.arctan.const_mul 4)
    convert h using 1
    dsimp [f]
    rw [bbp_integrand_eq_partialFractions hy]
    rw [show y^2-2 = -(2-y^2) by ring, show 1+(y-1)^2 = y^2-2*y+2 by ring]
    simp only [div_eq_mul_inv, inv_neg, one_mul, mul_one]
    ring
  have hf : ContinuousOn f (Icc (0 : ℝ) 1) := by
    unfold f
    exact (by fun_prop : Continuous (fun y : ℝ => 4 - 2*y^3 - y^4 - y^5)).continuousOn.div
      (by fun_prop) (fun _ hy => (bbp_den_pos hy).ne')
  change (∫ y in 0..1, f y) = _
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := p) (fun y hy => hp y (by simpa only [uIcc_of_le (zero_le_one : (0:ℝ) ≤ 1)] using hy))
    (hf.intervalIntegrable_of_Icc zero_le_one)]
  norm_num [p, Real.arctan_neg, Real.arctan_one]
  ring

/-- The base-16 Bailey–Borwein–Plouffe series sums to `π`. -/
theorem hasSum_bbp_pi :
    HasSum (fun n : ℕ => (1/16 : ℝ)^n * bbpCoefficient n) Real.pi := by
  have h := ((((hasSum_bbpIntegral 0).mul_left 4).sub
    ((hasSum_bbpIntegral 3).mul_left 2)).sub (hasSum_bbpIntegral 4)).sub
    (hasSum_bbpIntegral 5)
  convert h using 1
  · funext n
    simp only [bbpCoefficient, Nat.cast_ofNat, Nat.cast_zero]
    ring_nf
  · rw [← bbp_integral_eq_pi]
    have hf (s : ℕ) : IntervalIntegrable (fun y : ℝ => y^s / (1 - y^8/16)) volume 0 1 := by
      apply ContinuousOn.intervalIntegrable_of_Icc zero_le_one
      exact (by fun_prop : Continuous (fun y : ℝ => y^s)).continuousOn.div
        (by fun_prop) (fun _ hy => (bbp_den_pos hy).ne')
    have h4 := (hf 0).const_mul 4
    have h2 := (hf 3).const_mul 2
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul,
      ← intervalIntegral.integral_sub h4 h2, ← intervalIntegral.integral_sub (h4.sub h2) (hf 4),
      ← intervalIntegral.integral_sub ((h4.sub h2).sub (hf 4)) (hf 5)]
    apply intervalIntegral.integral_congr
    intro y _
    simp only [pow_zero, one_div]
    ring

end Normality
