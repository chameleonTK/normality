module

public import Mathlib

@[expose] public section

/-!
# T22 · Bluhm's bump function `F_R` (R17 Definitions 1–2; Bluhm (1998), (3)–(4))

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

On its support `[-R, R]` Bluhm's bump is `F_R(x) = (15/16) R⁻⁵ (R² - x²)²`. This file proves:

* `integral_bluhmBumpPoly`: `∫_{-R}^{R} F_R = 1`, via an explicit primitive;
* `bluhmBumpCoeff_zero`: the zeroth Fourier coefficient is `1` (Bluhm (4), `a₀ = 1`);
* `norm_bluhmBumpCoeff_le_one`: every coefficient has norm at most `1` (Bluhm (4)).

For `R < 1/2` the coefficients over `[-R, R]` equal Bluhm's coefficients over `[-1/2, 1/2]`
of the 1-periodic extension, since `F_R` vanishes on the rest of that interval.

**Not proved here:** the decay `|cₙ| ≤ C n⁻² R⁻²` (Bluhm (4)). `F_R` is `C¹` but not `C²`
at `±R`, since `F_R''(±R) = 8 · (15/16) R⁻³ ≠ 0`. Bluhm calls it `C²`; the decay still holds,
by two integrations by parts on `[-R, R]`, where `F_R` and `F_R'` vanish at the endpoints and
`∫ |F_R''| = (10/√3) R⁻²`, giving `|cₙ| ≤ (10/√3)/(4π²) · n⁻² R⁻² < n⁻² R⁻²`. Mathlib's global `Real.fourierIntegral_deriv` does not apply
directly because `F_R'` is not differentiable at `±R`.
-/

namespace Normality

open Real

/-- Bluhm's bump on its support: `(15/16) R⁻⁵ (R² - x²)²`. -/
noncomputable def bluhmBumpPoly (R x : ℝ) : ℝ := 15 / 16 * (R ^ 5)⁻¹ * (R ^ 2 - x ^ 2) ^ 2

theorem bluhmBumpPoly_nonneg {R : ℝ} (hR : 0 < R) (x : ℝ) : 0 ≤ bluhmBumpPoly R x := by
  unfold bluhmBumpPoly
  positivity

/-- A primitive of the bump polynomial. -/
noncomputable def bluhmBumpPrimitive (R x : ℝ) : ℝ :=
  15 / 16 * (R ^ 5)⁻¹ * (R ^ 4 * x - 2 * R ^ 2 / 3 * x ^ 3 + 1 / 5 * x ^ 5)

theorem hasDerivAt_bluhmBumpPrimitive (R x : ℝ) :
    HasDerivAt (bluhmBumpPrimitive R) (bluhmBumpPoly R x) x := by
  have h := ((((hasDerivAt_id x).const_mul (R ^ 4)).sub
    ((hasDerivAt_pow 3 x).const_mul (2 * R ^ 2 / 3))).add
    ((hasDerivAt_pow 5 x).const_mul (1 / 5))).const_mul (15 / 16 * (R ^ 5)⁻¹)
  convert h using 1
  · funext y
    simp [bluhmBumpPrimitive]
  · rw [bluhmBumpPoly]
    simp only [show (2 : ℕ) - 1 = 1 from rfl, show (3 : ℕ) - 1 = 2 from rfl,
      show (4 : ℕ) - 1 = 3 from rfl, show (5 : ℕ) - 1 = 4 from rfl, Nat.cast_ofNat, pow_one,
      mul_one]
    ring

/-- **Normalization.** `∫_{-R}^{R} (15/16) R⁻⁵ (R² - x²)² dx = 1`. -/
theorem integral_bluhmBumpPoly {R : ℝ} (hR : 0 < R) :
    ∫ x in (-R)..R, bluhmBumpPoly R x = 1 := by
  have hR0 : R ≠ 0 := hR.ne'
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x _ => hasDerivAt_bluhmBumpPrimitive R x)
    (Continuous.intervalIntegrable (by unfold bluhmBumpPoly; fun_prop) _ _)]
  unfold bluhmBumpPrimitive
  field_simp
  ring

/-- Fourier coefficients of the bump, as an integral over its support. -/
noncomputable def bluhmBumpCoeff (R : ℝ) (n : ℤ) : ℂ :=
  ∫ x in (-R)..R, (bluhmBumpPoly R x : ℂ) *
    Complex.exp (((-2 * π * (n : ℝ) * x : ℝ) : ℂ) * Complex.I)

/-- **Bluhm (4), `a₀ = 1`.** -/
theorem bluhmBumpCoeff_zero {R : ℝ} (hR : 0 < R) : bluhmBumpCoeff R 0 = 1 := by
  unfold bluhmBumpCoeff
  simp only [Int.cast_zero, mul_zero, zero_mul, Complex.ofReal_zero, Complex.exp_zero, mul_one]
  rw [intervalIntegral.integral_ofReal, integral_bluhmBumpPoly hR, Complex.ofReal_one]

/-- **Bluhm (4), `|aₘ| ≤ 1`.** -/
theorem norm_bluhmBumpCoeff_le_one {R : ℝ} (hR : 0 < R) (n : ℤ) :
    ‖bluhmBumpCoeff R n‖ ≤ 1 := by
  unfold bluhmBumpCoeff
  calc _ ≤ ∫ x in (-R)..R, ‖(bluhmBumpPoly R x : ℂ) *
          Complex.exp (((-2 * π * (n : ℝ) * x : ℝ) : ℂ) * Complex.I)‖ :=
        intervalIntegral.norm_integral_le_integral_norm (by linarith)
    _ = ∫ x in (-R)..R, bluhmBumpPoly R x := by
        apply intervalIntegral.integral_congr
        intro x _
        dsimp only
        rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
          Real.norm_eq_abs, abs_of_nonneg (bluhmBumpPoly_nonneg hR x)]
    _ = 1 := integral_bluhmBumpPoly hR

end Normality
