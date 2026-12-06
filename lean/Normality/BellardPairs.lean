module

public import Normality.PairedSeries

@[expose] public section

namespace Normality

open scoped BigOperators

/-- Slopes of the seven denominator factors in Bellard's equation (1). -/
def bellardSlope : Fin 7 → ℕ := ![4, 4, 10, 10, 10, 10, 10]

/-- Constant terms of the seven denominator factors. -/
def bellardOffset : Fin 7 → ℕ := ![1, 3, 1, 3, 5, 7, 9]

/-- Signed numerators, before the common factor `1/64`. -/
def bellardNumerator : Fin 7 → ℤ := ![-32, -1, 256, -64, -4, -4, 1]

/-- Bellard's coefficient, including the common factor `1/64`. -/
noncomputable def bellardCoefficient (n : ℕ) : ℝ :=
  (∑ i : Fin 7, (bellardNumerator i : ℝ) / (bellardSlope i * n + bellardOffset i : ℕ)) / 64

/-- The paired coefficient uses slopes `8` and `20`. The second denominator
for each term has its original slope added to the offset. -/
noncomputable def bellardPairedCoefficient (n : ℕ) : ℝ :=
  (∑ i : Fin 7,
    ((bellardNumerator i : ℝ) / ((2 * bellardSlope i) * n + bellardOffset i : ℕ) -
      (bellardNumerator i : ℝ) /
        (1024 * (((2 * bellardSlope i) * n + (bellardSlope i + bellardOffset i) : ℕ) : ℝ)))) / 64

theorem bellardPairedCoefficient_eq (n : ℕ) :
    bellardPairedCoefficient n =
      bellardCoefficient (2 * n) - bellardCoefficient (2 * n + 1) / 1024 := by
  unfold bellardPairedCoefficient bellardCoefficient
  rw [div_div, mul_comm (64 : ℝ), ← div_div, ← sub_div]
  congr 1
  rw [Finset.sum_div, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [show (2 * bellardSlope i) * n + bellardOffset i =
      bellardSlope i * (2 * n) + bellardOffset i by ring,
    show (2 * bellardSlope i) * n + (bellardSlope i + bellardOffset i) =
      bellardSlope i * (2 * n + 1) + bellardOffset i by ring,
    div_div, mul_comm _ (1024 : ℝ)]

/-- Reindexing Bellard's alternating series into a base-`2^20` series preserves
its sum. The identity identifying that sum with π is a separate premise. -/
theorem hasSum_bellard_paired {S : ℝ}
    (h : HasSum (fun n : ℕ => (-1 : ℝ) ^ n * bellardCoefficient n / 1024 ^ n) S) :
    HasSum (fun n : ℕ => bellardPairedCoefficient n / 1048576 ^ n) S := by
  simpa only [bellardPairedCoefficient_eq, show (1024 : ℝ) ^ 2 = 1048576 by norm_num] using
    hasSum_pair_alternating (show (1 : ℝ) < 1024 by norm_num) bellardCoefficient h

end Normality
