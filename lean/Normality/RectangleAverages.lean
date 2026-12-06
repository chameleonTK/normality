module

public import Mathlib

@[expose] public section

namespace Normality

open scoped BigOperators

/-- The average of a real array over an initial rectangle of indices. -/
noncomputable def rectangleAverage (f : ℕ → ℕ → ℝ) (M N : ℕ) : ℝ :=
  (∑ m ∈ Finset.range M, ∑ n ∈ Finset.range N, f m n) / ((M : ℝ) * N)

private theorem rectangleAverage_transpose (f : ℕ → ℕ → ℝ) (M N : ℕ) :
    rectangleAverage (fun n m => f m n) N M = rectangleAverage f M N := by
  rw [rectangleAverage, rectangleAverage, mul_comm (N : ℝ), Finset.sum_comm]

/-- One step in the first coordinate changes a bounded rectangular average
by at most two boundary terms per column, divided by the rectangle size. -/
theorem abs_rectangleAverage_shift_first_le (f : ℕ → ℕ → ℝ) (M N : ℕ)
    {C : ℝ} (hf : ∀ m n, |f m n| ≤ C) (hN : 0 < N) :
    |rectangleAverage (fun m n => f (m + 1) n) M N - rectangleAverage f M N|
      ≤ 2 * C / M := by
  have htel :
      (∑ m ∈ Finset.range M, ∑ n ∈ Finset.range N, f (m + 1) n) -
        (∑ m ∈ Finset.range M, ∑ n ∈ Finset.range N, f m n) =
      ∑ n ∈ Finset.range N, (f M n - f 0 n) := by
    rw [← Finset.sum_sub_distrib]
    simp_rw [← Finset.sum_sub_distrib]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro n _
    exact Finset.sum_range_sub (fun m => f m n) M
  have hboundary : |∑ n ∈ Finset.range N, (f M n - f 0 n)| ≤ (N : ℝ) * (2 * C) := by
    rw [← Real.norm_eq_abs]
    calc
      ‖∑ n ∈ Finset.range N, (f M n - f 0 n)‖
        ≤ ∑ n ∈ Finset.range N, ‖f M n - f 0 n‖ := norm_sum_le _ _
      _ ≤ ∑ _ ∈ Finset.range N, 2 * C := by
        apply Finset.sum_le_sum
        intro n _
        rw [Real.norm_eq_abs]
        exact (abs_sub _ _).trans (by linarith only [hf M n, hf 0 n])
      _ = _ := by simp [nsmul_eq_mul]
  have hNR : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  rw [rectangleAverage, rectangleAverage, ← sub_div, htel, abs_div,
    abs_of_nonneg (show 0 ≤ (M : ℝ) * N by positivity)]
  calc
    _ ≤ ((N : ℝ) * (2 * C)) / ((M : ℝ) * N) :=
      div_le_div_of_nonneg_right hboundary (by positivity)
    _ = 2 * C / M := by
      rw [mul_comm (N : ℝ), mul_div_mul_right _ _ hNR.ne']

/-- The same boundary estimate for a shift in the second coordinate. -/
theorem abs_rectangleAverage_shift_second_le (f : ℕ → ℕ → ℝ) (M N : ℕ)
    {C : ℝ} (hf : ∀ m n, |f m n| ≤ C) (hM : 0 < M) :
    |rectangleAverage (fun m n => f m (n + 1)) M N - rectangleAverage f M N|
      ≤ 2 * C / N := by
  have h := abs_rectangleAverage_shift_first_le (fun n m => f m n) N M
    (fun n m => hf m n) hM
  rw [rectangleAverage_transpose (fun m n => f m (n + 1)) M N,
    rectangleAverage_transpose f M N] at h
  exact h

end Normality
