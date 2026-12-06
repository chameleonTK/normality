module

public import Normality.RationalOrbits

@[expose] public section

namespace Normality

private theorem pow_pred_lt_pow_sub_one {b m : ℕ} (hb : 2 ≤ b) (hm : 2 ≤ m) :
    b ^ (m - 1) < b ^ m - 1 := by
  have hpow : b ≤ b ^ (m - 1) := by
    simpa using Nat.pow_le_pow_right (by omega : 0 < b) (by omega : 1 ≤ m - 1)
  have hmul : b ^ m = b ^ (m - 1) * b := by
    rw [← pow_succ, Nat.sub_add_cancel (by omega : 1 ≤ m)]
  have hdouble : b ^ (m - 1) * 2 ≤ b ^ m := by
    rw [hmul]
    exact Nat.mul_le_mul_left _ hb
  omega

private theorem radixOrbit_longPeriod_eq_div {b m j : ℕ} (hb : 2 ≤ b) (hm : 2 ≤ m)
    (hj : j < m) :
    radixOrbit b (1 / ((b ^ m - 1 : ℕ) : ℝ)) j = (b : ℝ) ^ j / ((b ^ m - 1 : ℕ) : ℝ) := by
  have hq := pow_pred_lt_pow_sub_one hb hm
  have hjq := (Nat.pow_le_pow_right (by omega : 0 < b) (by omega : j ≤ m - 1)).trans_lt hq
  rw [show (1 : ℝ) = ((1 : ℤ) : ℝ) by norm_num, radixOrbit_intDiv, mul_one,
    Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hjq)]
  push_cast
  rfl

/-- The least positive return time of the orbit of `1/(b^m-1)` is `m`. -/
theorem radixOrbit_longPeriod_first_return {b m : ℕ} (hb : 2 ≤ b) (hm : 2 ≤ m) :
    let x : ℝ := 1 / ((b ^ m - 1 : ℕ) : ℝ)
    radixOrbit b x m = radixOrbit b x 0 ∧
      ∀ j, 0 < j → j < m → radixOrbit b x j ≠ radixOrbit b x 0 := by
  dsimp
  let q := b ^ m - 1
  have hq : b ^ (m - 1) < q := pow_pred_lt_pow_sub_one hb hm
  have hp : 0 < b ^ (m - 1) := by positivity
  have h1q : 1 < q := by omega
  have hqR : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  rw [radixOrbit_longPeriod_eq_div hb hm (by omega : 0 < m), pow_zero]
  constructor
  · have hpow : (b : ℤ) ^ m = (q : ℤ) + 1 := by
      exact_mod_cast (show b ^ m = q + 1 by dsimp [q]; omega)
    rw [show (1 : ℝ) = ((1 : ℤ) : ℝ) by norm_num, radixOrbit_intDiv b 1 q m, mul_one, hpow,
      Int.add_emod, Int.emod_self, zero_add, Int.emod_emod,
      Int.emod_eq_of_lt (by decide : (0 : ℤ) ≤ 1) (by exact_mod_cast h1q)]
  · intro j hj hjm
    rw [radixOrbit_longPeriod_eq_div hb hm hjm]
    apply ne_of_gt
    apply (div_lt_div_iff_of_pos_right hqR).2
    exact one_lt_pow₀ (by exact_mod_cast (show 1 < b by omega)) hj.ne'

/-- The orbit of `1/(b^m-1)` has its first `m-1` values below `1/b`. -/
theorem radixOrbit_longPeriod_lt_inv_base {b m : ℕ} (hb : 2 ≤ b) (hm : 2 ≤ m)
    {j : ℕ} (hj : j < m - 1) :
    radixOrbit b (1 / ((b ^ m - 1 : ℕ) : ℝ)) j < 1 / (b : ℝ) := by
  let q := b ^ m - 1
  have hq : b ^ (m - 1) < q := pow_pred_lt_pow_sub_one hb hm
  have hstep := (Nat.pow_le_pow_right (by omega : 0 < b) (by omega : j + 1 ≤ m - 1)).trans_lt hq
  rw [radixOrbit_longPeriod_eq_div hb hm (by omega : j < m)]
  rw [div_lt_div_iff₀ (by exact_mod_cast (show 0 < q by omega)) (by positivity)]
  simpa only [one_mul, pow_succ] using (show (b : ℝ) ^ (j + 1) < q by exact_mod_cast hstep)

/-- The first `m-1` digits are zero, including when the base is two. -/
theorem radixDigits_longPeriod_eq_zero {b m : ℕ} [NeZero b] (hb : 2 ≤ b) (hm : 2 ≤ m)
    {j : ℕ} (hj : j < m - 1) :
    (radixDigits b (1 / ((b ^ m - 1 : ℕ) : ℝ)) j).val = 0 := by
  rw [radixDigits_val_eq_floor, Nat.floor_eq_zero]
  have hbpos : (0 : ℝ) < b := by exact_mod_cast NeZero.pos b
  simpa only [mul_comm (b : ℝ) (radixOrbit b _ j), one_div, inv_mul_cancel₀ hbpos.ne']
    using mul_lt_mul_of_pos_right (radixOrbit_longPeriod_lt_inv_base hb hm hj) hbpos

/-- The normalized digit-1 discrepancy at cutoff `m-1` is exactly `1/b`. -/
theorem discrepancy_digit_one_longPeriod {b m : ℕ} [NeZero b] (hb : 2 ≤ b) (hm : 2 ≤ m) :
    |(occurrenceCount (radixDigits b (1 / ((b ^ m - 1 : ℕ) : ℝ)))
      (fun _ : Fin 1 => (⟨1, by omega⟩ : Fin b)) (m - 1) : ℝ) / ((m - 1 : ℕ) : ℝ)
        - 1 / (b : ℝ)| = 1 / (b : ℝ) := by
  classical
  have hz : occurrenceCount (radixDigits b (1 / ((b ^ m - 1 : ℕ) : ℝ)))
      (fun _ : Fin 1 => (⟨1, by omega⟩ : Fin b)) (m - 1) = 0 := by
    apply Finset.card_eq_zero.mpr
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro j hj
    obtain ⟨hj, heq⟩ := Finset.mem_filter.mp hj
    have hone : (radixDigits b (1 / ((b ^ m - 1 : ℕ) : ℝ)) j).val = 1 := by
      simpa using congrArg Fin.val (heq (0 : Fin 1))
    rw [radixDigits_longPeriod_eq_zero hb hm (Finset.mem_range.mp hj)] at hone
    omega
  rw [hz, Nat.cast_zero, zero_div, zero_sub, abs_neg, abs_of_nonneg (by positivity)]

end Normality
