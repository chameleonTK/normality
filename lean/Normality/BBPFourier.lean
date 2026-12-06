module

public import Normality.BBPResidues
public import Normality.FourierLimits
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

@[expose] public section

/-! # Fourier comparison for the BBP residue phase -/

namespace Normality

open Filter
open scoped Topology

private theorem piOrbit_eq_bbpPhase (n : ℕ) :
    16^n • (Real.pi : UnitAddCircle) =
      ((bbpResidue n + bbpScaledTail n : ℝ) : UnitAddCircle) := by
  have h := congrArg (fun x : ℝ => (x : UnitAddCircle))
    (fract_pow_mul_pi_eq_bbpResidue_add_tail n)
  simp only [AddCircle.coe_fract] at h
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat]
  exact h

private theorem fourier_point_add (h : ℤ) (x y : UnitAddCircle) :
    fourier h (x+y) = fourier h x * fourier h y := by
  simp only [fourier_apply, smul_add, AddCircle.toCircle_add, Circle.coe_mul]

private theorem norm_fourier_coe_sub_one_le (h : ℤ) (t : ℝ) :
    ‖fourier h (t : UnitAddCircle) - 1‖ ≤ 2 * Real.pi * |(h : ℝ)| * |t| := by
  rw [fourier_coe_apply, Complex.ofReal_one, div_one]
  have harg : 2 * (Real.pi : ℂ) * Complex.I * (h : ℂ) * (t : ℂ) =
      Complex.I * ((2 * Real.pi * (h : ℝ) * t : ℝ) : ℂ) := by
    push_cast
    ring
  rw [harg]
  simpa only [Real.norm_eq_abs, abs_mul, abs_of_nonneg Real.pi_pos.le,
    abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)] using
    (Real.norm_exp_I_mul_ofReal_sub_one_le (x := 2 * Real.pi * (h : ℝ) * t))

/-- At each index, the Fourier phase error is at most `2π |h| |Tₙ|`. -/
theorem norm_bbpFourier_error_le (h : ℤ) (n : ℕ) :
    ‖fourier h (16^n • (Real.pi : UnitAddCircle)) -
        fourier h (bbpResidue n : UnitAddCircle)‖ ≤
      2 * Real.pi * |(h : ℝ)| * |bbpScaledTail n| := by
  rw [piOrbit_eq_bbpPhase n, AddCircle.coe_add, fourier_point_add,
    ← mul_sub_one, norm_mul, fourier_apply (n := h) (x := (bbpResidue n : UnitAddCircle)),
    Circle.norm_coe, one_mul]
  exact norm_fourier_coe_sub_one_le h (bbpScaledTail n)

/-- The normalized Fourier sums differ by at most the mean of the pointwise tail bounds. -/
theorem norm_bbpFourier_mean_error_le (h : ℤ) (N : ℕ) :
    ‖(∑ n ∈ Finset.range N, fourier h (16^n • (Real.pi : UnitAddCircle))) / (N : ℂ) -
      (∑ n ∈ Finset.range N, fourier h (bbpResidue n : UnitAddCircle)) / (N : ℂ)‖ ≤
      (2 * Real.pi * |(h : ℝ)|) * (∑ n ∈ Finset.range N, |bbpScaledTail n|) / (N : ℝ) := by
  rw [← sub_div, norm_div, Complex.norm_natCast, ← Finset.sum_sub_distrib, Finset.mul_sum]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun n _ => norm_bbpFourier_error_le h n)

/-- Replacing the full orbit by its residue changes the fixed-frequency average by a null sequence. -/
theorem tendsto_bbpFourier_mean_error (h : ℤ) :
    Tendsto (fun N : ℕ =>
      (∑ n ∈ Finset.range N, fourier h (16^n • (Real.pi : UnitAddCircle))) / (N : ℂ) -
      (∑ n ∈ Finset.range N, fourier h (bbpResidue n : UnitAddCircle)) / (N : ℂ)) atTop (𝓝 0) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  refine squeeze_zero (fun _ => norm_nonneg _) (norm_bbpFourier_mean_error_le h) ?_
  have ht : Tendsto bbpScaledTail atTop (𝓝 0) := by
    change Tendsto (fun n : ℕ => forcingTail 16 bbpForcing (n+1) / 16) atTop (𝓝 0)
    simpa only [zero_div] using
      ((tendsto_add_atTop_iff_nat 1).2
        (tendsto_forcingTail (b := 16) (by decide) tendsto_bbpForcing)).div_const 16
  have hc : Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, |bbpScaledTail n|) / (N : ℝ))
      atTop (𝓝 0) := by
    simpa only [smul_eq_mul, div_eq_inv_mul, Real.norm_eq_abs, norm_zero] using ht.norm.cesaro
  simpa only [mul_div_assoc, mul_zero] using hc.const_mul (2 * Real.pi * |(h : ℝ)|)

/-- A necessary and sufficient cancellation test for the base-16 circle orbit of π. -/
theorem isUniformlyDistributedCircle_pi16_iff_bbpResidue_fourier :
    isUniformlyDistributedCircle (fun n => 16^n • (Real.pi : UnitAddCircle)) ↔
      ∀ h : ℤ, h ≠ 0 →
        Tendsto (fun N : ℕ =>
          (∑ n ∈ Finset.range N, fourier h (bbpResidue n : UnitAddCircle)) / (N : ℂ))
          atTop (𝓝 0) := by
  rw [isUniformlyDistributedCircle_iff_fourier_average]
  constructor
  · intro hx h hh
    have ht := (hx h hh).sub (tendsto_bbpFourier_mean_error h)
    simpa only [sub_sub_cancel, sub_zero] using ht
  · intro hx h hh
    have ht := (tendsto_bbpFourier_mean_error h).add (hx h hh)
    simpa only [sub_add_cancel, zero_add] using ht

/-- Base-16 normality of π is equivalent to cancellation in the exact signed BBP residue phases. -/
theorem isNormalReal_pi16_iff_bbpResidue_fourier :
    isNormalReal 16 Real.pi ↔ ∀ h : ℤ, h ≠ 0 →
      Tendsto (fun N : ℕ =>
        (∑ n ∈ Finset.range N, fourier h (bbpResidue n : UnitAddCircle)) / (N : ℂ))
        atTop (𝓝 0) :=
  (isNormalReal_iff_isUniformlyDistributedCircle_power (by decide) Real.pi).trans
    isUniformlyDistributedCircle_pi16_iff_bbpResidue_fourier

end Normality
