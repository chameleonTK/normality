module

public import Mathlib.Analysis.Fourier.AddCircle

@[expose] public section

/-! # Fourier characters and the fractional-part representative -/

namespace Normality

/-- Fourier characters ignore the integer part of a real representative. -/
theorem fourier_unitCircle_fract (h : ℤ) (x : ℝ) :
    fourier h ((Int.fract x : ℝ) : UnitAddCircle) = fourier h (x : UnitAddCircle) := by
  rw [AddCircle.coe_fract]

/-- The real exponential formula is unchanged by taking a fractional part. -/
theorem exp_intFrequency_fract (h : ℤ) (x : ℝ) :
    Complex.exp (2 * Real.pi * Complex.I * h * (Int.fract x : ℝ)) =
      Complex.exp (2 * Real.pi * Complex.I * h * x) := by
  simpa only [fourier_coe_apply, Complex.ofReal_one, div_one] using fourier_unitCircle_fract h x

/-- Multiplication of characters adds their frequencies. -/
theorem fourier_unitCircle_add (h k : ℤ) (x : UnitAddCircle) :
    fourier (h + k) x = fourier h x * fourier k x :=
  fourier_add

end Normality
