module

public import Normality.PolynomialWeyl
public import PaperLib.Analysis.Fourier.BluhmApproximation

@[expose] public section

/-!
# Weighted second moments of trigonometric sums (R17 Lemmas 8–10)

For an integrable real density `f`, the weighted mean square of a trigonometric sum
`∑ c_j e(ξ_j y)` is bounded by the Fourier transform of `f` at the frequency differences.
-/

namespace Normality

open MeasureTheory Finset
open scoped FourierTransform ComplexConjugate

theorem fourier_eq_integral_polynomialPhase (f : ℝ → ℂ) (w : ℝ) :
    𝓕 f w = ∫ v : ℝ, polynomialPhase (-(v * w)) * f v := by
  rw [Real.fourier_real_eq_integral_exp_smul]
  congr 1
  ext v
  rw [smul_eq_mul, polynomialPhase]
  congr 2
  push_cast
  ring

theorem integrable_mul_polynomialPhase {f : ℝ → ℝ} (hf : Integrable f) (a : ℝ) :
    Integrable (fun y : ℝ => (f y : ℂ) * polynomialPhase (a * y)) := by
  refine Integrable.mono' hf.norm ?_ ?_
  · refine (Complex.continuous_ofReal.comp_aestronglyMeasurable hf.1).mul ?_
    refine (Continuous.aestronglyMeasurable ?_)
    unfold polynomialPhase
    fun_prop
  · filter_upwards with y
    rw [norm_mul, norm_polynomialPhase, mul_one, Complex.norm_real]

theorem integral_mul_polynomialPhase {f : ℝ → ℝ} (a : ℝ) :
    ∫ y : ℝ, (f y : ℂ) * polynomialPhase (a * y) = 𝓕 (fun y => (f y : ℂ)) (-a) := by
  rw [fourier_eq_integral_polynomialPhase]
  congr 1
  ext y
  rw [mul_comm]
  congr 2
  ring

theorem norm_sq_sum_eq_re (L : ℕ) (z : ℕ → ℂ) :
    ‖∑ j ∈ range L, z j‖ ^ 2 =
      (∑ j ∈ range L, ∑ j' ∈ range L, z j * conj (z j')).re := by
  rw [← Finset.sum_mul_sum, ← map_sum, Complex.mul_conj, Complex.normSq_eq_norm_sq,
    Complex.ofReal_re]

/-- **Weighted second moment.** -/
theorem integral_mul_norm_sum_sq_le {f : ℝ → ℝ} (hf : Integrable f) (L : ℕ) (c : ℕ → ℂ)
    (hc : ∀ j, ‖c j‖ ≤ 1) (ξ : ℕ → ℝ) :
    ∫ y, f y * ‖∑ j ∈ range L, c j * polynomialPhase (ξ j * y)‖ ^ 2 ≤
      ∑ j ∈ range L, ∑ j' ∈ range L, ‖𝓕 (fun y => (f y : ℂ)) (ξ j' - ξ j)‖ := by
  have hterm : ∀ y : ℝ, (f y : ℂ) * ∑ j ∈ range L, ∑ j' ∈ range L,
      (c j * polynomialPhase (ξ j * y)) * conj (c j' * polynomialPhase (ξ j' * y)) =
      ∑ j ∈ range L, ∑ j' ∈ range L,
        (c j * conj (c j')) * ((f y : ℂ) * polynomialPhase ((ξ j - ξ j') * y)) := by
    intro y
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j' _ => ?_
    rw [map_mul]
    have := polynomialPhase_mul_conj (ξ j * y) (ξ j' * y)
    rw [show (ξ j - ξ j') * y = ξ j * y - ξ j' * y by ring, ← this]
    ring
  have hint : ∀ j j', Integrable (fun y : ℝ =>
      (c j * conj (c j')) * ((f y : ℂ) * polynomialPhase ((ξ j - ξ j') * y))) :=
    fun j j' => (integrable_mul_polynomialPhase hf _).const_mul _
  have hLHS : ∀ y : ℝ, f y * ‖∑ j ∈ range L, c j * polynomialPhase (ξ j * y)‖ ^ 2 =
      ((f y : ℂ) * ∑ j ∈ range L, ∑ j' ∈ range L,
        (c j * polynomialPhase (ξ j * y)) * conj (c j' * polynomialPhase (ξ j' * y))).re := by
    intro y
    rw [norm_sq_sum_eq_re, Complex.re_ofReal_mul]
  simp_rw [hLHS, hterm]
  have hsumint : Integrable (fun y : ℝ => ∑ j ∈ range L, ∑ j' ∈ range L,
      (c j * conj (c j')) * ((f y : ℂ) * polynomialPhase ((ξ j - ξ j') * y))) :=
    integrable_finsetSum _ fun j _ => integrable_finsetSum _ fun j' _ => hint j j'
  have hre : ∫ y : ℝ, (∑ j ∈ range L, ∑ j' ∈ range L,
      (c j * conj (c j')) * ((f y : ℂ) * polynomialPhase ((ξ j - ξ j') * y))).re =
      (∫ y : ℝ, ∑ j ∈ range L, ∑ j' ∈ range L,
      (c j * conj (c j')) * ((f y : ℂ) * polynomialPhase ((ξ j - ξ j') * y))).re :=
    integral_re hsumint
  rw [hre, integral_finsetSum _ fun j _ =>
    integrable_finsetSum _ fun j' _ => hint j j']
  simp_rw [integral_finsetSum _ fun j' _ => hint _ j', integral_const_mul,
    integral_mul_polynomialPhase, neg_sub]
  refine (Complex.re_le_norm _).trans ((norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_))
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j' _ => ?_)
  rw [norm_mul, norm_mul, Complex.norm_conj]
  calc ‖c j‖ * ‖c j'‖ * ‖𝓕 (fun y => (f y : ℂ)) (ξ j' - ξ j)‖
      ≤ 1 * 1 * ‖𝓕 (fun y => (f y : ℂ)) (ξ j' - ξ j)‖ := by
        gcongr
        · exact hc j
        · exact hc j'
    _ = _ := by ring

end Normality
