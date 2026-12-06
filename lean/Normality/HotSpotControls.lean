module

public import Normality.Definitions

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- Every start in the all-zero stream is an occurrence of the all-zero word. -/
theorem occurrenceCount_zeroStream_zeroWord {b k : ℕ} [NeZero b] (N : ℕ) :
    occurrenceCount (fun _ => (0 : Fin b)) (fun _ : Fin k => 0) N = N := by
  classical
  simp [occurrenceCount, occursAt]

/-- The actual all-zero word frequency is `b^k` times its normal target. -/
theorem zeroWord_frequency_ratio {b k : ℕ} [NeZero b] {N : ℕ} (hN : N ≠ 0) :
    ((occurrenceCount (fun _ => (0 : Fin b)) (fun _ : Fin k => 0) N : ℝ) / N) /
      (1 / (b : ℝ) ^ k) = (b : ℝ) ^ k := by
  rw [occurrenceCount_zeroStream_zeroWord, div_self (by exact_mod_cast hN), one_div_div, div_one]

/-- The all-zero stream is nonnormal even though at each fixed length every
word's frequency is at most `b^k` times the normal target. -/
theorem zeroStream_lengthDependentBound_not_normal {b : ℕ} [NeZero b] (hb : 2 ≤ b) :
    (∀ (k : ℕ) (w : Fin k → Fin b) (N : ℕ),
      (occurrenceCount (fun _ => (0 : Fin b)) w N : ℝ) / N ≤
        (b : ℝ) ^ k * (1 / (b : ℝ) ^ k)) ∧
      ¬ isNormalStream b (fun _ => 0) := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  constructor
  · intro k w N
    rw [mul_one_div_cancel (pow_ne_zero k (by positivity : (b : ℝ) ≠ 0))]
    exact div_le_one_of_le₀ (by exact_mod_cast occurrenceCount_le_starts (fun _ => 0) w N)
      (Nat.cast_nonneg N)
  · intro hnormal
    have hfreq : Tendsto (fun N : ℕ => (N : ℝ) / N) atTop (𝓝 (1 / (b : ℝ))) := by
      simpa only [occurrenceCount_zeroStream_zeroWord, pow_one] using
        hnormal.2 1 Nat.one_pos (fun _ => 0)
    have heq : (fun N : ℕ => (N : ℝ) / N) =ᶠ[atTop] fun _ : ℕ => (1 : ℝ) := by
      filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
      exact div_self (by exact_mod_cast hN.ne')
    have hlim := tendsto_nhds_unique hfreq (tendsto_const_nhds.congr' heq.symm)
    exact (div_lt_one (by positivity : (0 : ℝ) < b)).2 hbR |>.ne hlim

end Normality
