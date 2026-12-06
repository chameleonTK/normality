module

public import Normality.Radix

@[expose] public section

namespace Normality

/-- A zero run of length `L` starting at digit `n` bounds the fractional
part of the radix orbit by `1 / b^L`. -/
theorem radixOrbit_lt_inv_pow_of_zero_run {b : ℕ} [NeZero b] (x : ℝ) (n L : ℕ)
    (hz : ∀ j < L, (radixDigits b x (n + j)).val = 0) :
    radixOrbit b x n < 1 / (b : ℝ) ^ L := by
  have hs : (∑ i ∈ Finset.range L, Real.ofDigitsTerm (fun j => radixDigits b x (n + j)) i) = 0 := by
    apply Finset.sum_eq_zero
    intro j hj
    simp [Real.ofDigitsTerm, hz j (Finset.mem_range.mp hj)]
  have hf := radixPrefix_eq_floor (b := b) x n L
  rw [hs, mul_zero] at hf
  simpa only [Nat.cast_zero, zero_add] using
    ((radixFloor_eq_iff (b := b) x n L 0).mp (Nat.cast_eq_zero.mp hf.symm)).2

/-- After a zero run, the truncation whose numerator is the integer floor of
`b^n * x` has a nonnegative error strictly below `1 / b^(n+L)`. -/
theorem truncation_error_of_zero_run {b : ℕ} [NeZero b] (x : ℝ) (n L : ℕ)
    (hz : ∀ j < L, (radixDigits b x (n + j)).val = 0) :
    0 ≤ x - (⌊(b : ℝ) ^ n * x⌋ : ℝ) / (b : ℝ) ^ n ∧
      x - (⌊(b : ℝ) ^ n * x⌋ : ℝ) / (b : ℝ) ^ n < 1 / (b : ℝ) ^ (n + L) := by
  have hb : (0 : ℝ) < b := by exact_mod_cast NeZero.pos b
  have hpow := pow_pos hb n
  have heq : x - (⌊(b : ℝ) ^ n * x⌋ : ℝ) / (b : ℝ) ^ n =
      radixOrbit b x n / (b : ℝ) ^ n := by
    rw [radixOrbit, Int.fract, sub_div, mul_div_cancel_left₀ _ hpow.ne']
  rw [heq]
  refine ⟨div_nonneg (radixOrbit_mem_Ico b x n).1 hpow.le, ?_⟩
  calc
    radixOrbit b x n / (b : ℝ) ^ n < (1 / (b : ℝ) ^ L) / (b : ℝ) ^ n :=
      div_lt_div_of_pos_right (radixOrbit_lt_inv_pow_of_zero_run x n L hz) hpow
    _ = 1 / (b : ℝ) ^ (n + L) := by rw [div_div, pow_add, mul_comm ((b : ℝ) ^ L)]

end Normality
