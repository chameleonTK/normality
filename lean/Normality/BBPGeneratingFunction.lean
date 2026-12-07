module

public import Mathlib.RingTheory.PowerSeries.Derivative
public import Normality.BBP

@[expose] public section

namespace Normality

open PowerSeries

/-- The formal series with coefficients `1 / (8n + r)` for one BBP denominator. -/
noncomputable def bbpComponentSeries (r : ℕ) : ℚ⟦X⟧ :=
  PowerSeries.mk fun n => 1 / (8 * (n : ℚ) + (r : ℚ))

theorem bbp_component_coeff_step (r n : ℕ) (hr : 0 < r) :
    (8 * ((n : ℚ) + 1) + r) * coeff (n + 1) (bbpComponentSeries r) =
      (8 * (n : ℚ) + r) * coeff n (bbpComponentSeries r) := by
  have hr' : (0 : ℚ) < r := by exact_mod_cast hr
  simp only [bbpComponentSeries, coeff_mk, Nat.cast_add, Nat.cast_one]
  have h₁ : (8 * ((n : ℚ) + 1) + r) ≠ 0 := by positivity
  have h₂ : (8 * (n : ℚ) + r) ≠ 0 := by positivity
  field_simp [h₁, h₂]

/-- The coefficient recurrence gives `(8 X D + r) f = ∑ X^n` as a formal identity. -/
theorem bbp_component_euler (r : ℕ) (hr : 0 < r) :
    (8 : ℚ) • (X * derivative (bbpComponentSeries r)) +
      (r : ℚ) • bbpComponentSeries r = (PowerSeries.mk fun _ => (1 : ℚ)) := by
  have hr' : (0 : ℚ) < r := by exact_mod_cast hr
  ext n
  cases n with
  | zero =>
    simp [bbpComponentSeries, hr'.ne']
  | succ n =>
    simp only [map_add, coeff_smul, coeff_succ_X_mul, coeff_derivative,
      bbpComponentSeries, coeff_mk, smul_eq_mul,
      Nat.cast_add, Nat.cast_one]
    have h : (8 * ((n : ℚ) + 1) + r) ≠ 0 := by positivity
    field_simp [h]

/-- Multiplication by `1-X` clears the geometric series on the right. -/
theorem bbp_component_euler_polynomial (r : ℕ) (hr : 0 < r) :
    (1 - X) * ((8 : ℚ) • (X * derivative (bbpComponentSeries r)) +
      (r : ℚ) • bbpComponentSeries r) = 1 := by
  rw [bbp_component_euler r hr, sub_mul, one_mul]
  ext n
  cases n <;> simp [coeff_succ_X_mul]

/-- Combining the four rational series recovers the coefficients in the BBP formula. -/
noncomputable def bbpGeneratingFunction : ℚ⟦X⟧ :=
  (4 : ℚ) • bbpComponentSeries 1 - (2 : ℚ) • bbpComponentSeries 4 -
    bbpComponentSeries 5 - bbpComponentSeries 6

theorem bbpGeneratingFunction_coeff_cast (n : ℕ) :
    ((coeff n bbpGeneratingFunction : ℚ) : ℝ) = bbpCoefficient n := by
  simp [bbpGeneratingFunction, bbpComponentSeries, bbpCoefficient,
    smul_eq_mul, div_eq_mul_inv]

/-- Evaluating the coefficient series at `1/16` gives the previously verified BBP value. -/
theorem hasSum_bbpGeneratingFunction_pi :
    HasSum (fun n : ℕ => (1 / 16 : ℝ) ^ n * ((coeff n bbpGeneratingFunction : ℚ) : ℝ)) Real.pi := by
  simpa only [bbpGeneratingFunction_coeff_cast] using hasSum_bbp_pi

end Normality
