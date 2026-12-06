module

public import Normality.FourierCharacters
public import Normality.VanDerCorput

@[expose] public section

namespace Normality

open ComplexConjugate

/-- The lag-`r` product for the exponential sequence of a radix orbit has
phase `h * (b^r - 1) * b^n * x`. -/
theorem radixExp_lag (b n r : ℕ) (h : ℤ) (x : ℝ) :
    Complex.exp (2 * Real.pi * Complex.I * h * ((b : ℂ) ^ (n + r) * x)) *
      conj (Complex.exp (2 * Real.pi * Complex.I * h * ((b : ℂ) ^ n * x))) =
    Complex.exp (2 * Real.pi * Complex.I * h * (((b : ℂ) ^ r - 1) * (b : ℂ) ^ n * x)) := by
  rw [← Complex.exp_conj, ← Complex.exp_add]
  congr 1
  simp only [map_mul, map_pow, map_ofNat, Complex.conj_ofReal, Complex.conj_I, map_intCast,
    map_natCast, pow_add]
  ring

/-- Differencing a radix Weyl sum uses lag phases at frequency
`h * (b^r - 1)` and exactly `N - r` summands. -/
theorem radixExp_vanDerCorput (b N H : ℕ) (h : ℤ) (x : ℝ) (hH : 0 < H) :
    ‖∑ n ∈ Finset.range N, Complex.exp (2 * Real.pi * Complex.I * h * ((b : ℂ) ^ n * x))‖ ^ 2
      ≤ ((N + H - 1 : ℕ) : ℝ) / H *
        ((N : ℝ) + 2 * ∑ j ∈ Finset.range (H - 1),
          (1 - ((j + 1 : ℕ) : ℝ) / H) *
            ‖∑ n ∈ Finset.range (N - (j + 1)),
              Complex.exp (2 * Real.pi * Complex.I * h *
                (((b : ℂ) ^ (j + 1) - 1) * (b : ℂ) ^ n * x))‖) := by
  have hnorm (n : ℕ) :
      ‖Complex.exp (2 * Real.pi * Complex.I * h * ((b : ℂ) ^ n * x))‖ = 1 := by
    have hphase : 2 * Real.pi * Complex.I * h * ((b : ℂ) ^ n * x) =
        ((2 * Real.pi * (h : ℝ) * (b : ℝ) ^ n * x : ℝ) : ℂ) * Complex.I := by
      push_cast
      ring
    rw [hphase, Complex.norm_exp]
    simp only [Complex.mul_re, Complex.I_re, Complex.ofReal_im,
      mul_zero, zero_mul, sub_zero, Real.exp_zero]
  simpa only [prefixCorrelation, radixExp_lag, hnorm, one_pow, Finset.sum_const,
    Finset.card_range, nsmul_eq_mul, mul_one] using
    vanDerCorput (fun n => Complex.exp (2 * Real.pi * Complex.I * h * ((b : ℂ) ^ n * x))) N H hH

end Normality
