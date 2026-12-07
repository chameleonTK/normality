module

public import Normality.SchmidtSpectrumObstruction
public import Mathlib.Data.Nat.Log

@[expose] public section

namespace Normality

open Finset

/-- Rounding the logarithmic precision up costs at most one radix digit. -/
theorem schmidt_clog_power_bounds {b D : ℕ} (hb : 2 ≤ b) (hD : 0 < D) :
    D ≤ b^(Nat.clog b D) ∧ b^(Nat.clog b D) ≤ b*D := by
  refine ⟨Nat.le_pow_clog hb _, ?_⟩
  by_cases h : 1 < D
  · let k := Nat.clog b D
    have hk : 0 < k := (Nat.lt_clog_iff_pow_lt hb).mpr (by simpa using h)
    have hlt := Nat.pow_pred_clog_lt_self hb h
    change b^k ≤ _
    rw [show k = (k-1)+1 from (Nat.sub_add_cancel hk).symm, pow_succ']
    exact Nat.mul_le_mul_left _ hlt.le
  · have he : D = 1 := by omega
    simp [he, show 1 ≤ b by omega]

/-- A grid with spacing less than half the width of an interval has a
closed cell strictly inside that interval. -/
theorem schmidt_exists_radix_cell {b K : ℕ} (hb : 2 ≤ b) {x y : ℝ}
    (h : 2 < (y-x)*(b : ℝ)^K) :
    ∃ a : ℤ, x < (a : ℝ)/(b : ℝ)^K ∧ ((a : ℝ)+1)/(b : ℝ)^K < y := by
  have hD : 0 < (b : ℝ)^K := by positivity
  let a := ⌊x*(b : ℝ)^K⌋ + 1
  refine ⟨a, (lt_div_iff₀ hD).mpr ?_, (div_lt_iff₀ hD).mpr ?_⟩
  · simpa only [a, Int.cast_add, Int.cast_one] using Int.lt_floor_add_one (x*(b : ℝ)^K)
  · have hf := Int.floor_le (x*(b : ℝ)^K)
    push_cast [a]
    rw [sub_mul] at h
    linarith

/-- The Fourier phase uses the same positional value as the canonical
radix-word equivalence when a finite digit extension is appended. -/
theorem schmidt_radix_word_extension_eq {b K L : ℕ} [NeZero b] (w : Fin L → Fin b) :
    ((radixWordEquiv b L w).val : ℝ)/(b : ℝ)^(K+L) =
      ∑ j : Fin L, (w j : ℝ)/(b : ℝ)^(K+1+j.val) := by
  have hb : (0 : ℝ) < b := by exact_mod_cast NeZero.pos b
  rw [radixWordEquiv_val, Nat.cast_sum, sum_div]
  apply sum_congr rfl
  intro j _
  push_cast
  have hpow : K+L = (L-(j.val+1))+(K+1+j.val) := by have := j.isLt; omega
  rw [hpow, pow_add]
  field_simp

/-- Digits strictly below the largest digit place the child cylinder's
right endpoint strictly below the parent cylinder's right endpoint. -/
theorem schmidt_radix_child_upper_lt {b K L : ℕ} [NeZero b] (hL : 0 < L)
    (a : ℤ) (w : Fin L → Fin b) (hw : ∀ j, (w j).val+1 < b) :
    (a : ℝ)/(b : ℝ)^K + (((radixWordEquiv b L w).val : ℝ)+1)/(b : ℝ)^(K+L) <
      ((a : ℝ)+1)/(b : ℝ)^K := by
  have hb : 0 < b := NeZero.pos b
  let w' (j : Fin L) : Fin b := if j.val = 0 then ⟨(w j).val+1, hw j⟩ else w j
  have hlt : (radixWordEquiv b L w).val < (radixWordEquiv b L w').val := by
    rw [radixWordEquiv_val, radixWordEquiv_val]
    apply sum_lt_sum
    · intro j _
      apply Nat.mul_le_mul_right
      by_cases h : j.val = 0
      · simp [w', h]
      · simp [w', h]
    · let j : Fin L := ⟨0, hL⟩
      refine ⟨j, mem_univ _, ?_⟩
      rw [show (w' j).val = (w j).val+1 by simp [w', j]]
      exact (Nat.mul_lt_mul_right (pow_pos hb _)).mpr (Nat.lt_succ_self _)
  have hval : ((radixWordEquiv b L w).val : ℝ)+1 < (b : ℝ)^L := by
    exact_mod_cast (Nat.succ_le_of_lt hlt).trans_lt (radixWordEquiv b L w').isLt
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [add_div ((a : ℝ)) 1, pow_add, mul_comm ((b : ℝ)^K), ← div_div, add_lt_add_iff_left]
  exact div_lt_div_of_pos_right ((div_lt_one (pow_pos hb' _)).mpr hval) (pow_pos hb' _)

end Normality
