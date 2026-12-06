module

public import Normality.BBPOrbit

@[expose] public section

/-! # Exact modular phases of the BBP orbit -/

namespace Normality

/-- The fractional contribution of a numerator reduced modulo its denominator. -/
noncomputable def remainderFraction (a q : ℕ) : ℝ := ((a % q : ℕ) : ℝ) / q

private theorem div_eq_intPart_add_remainder (a q : ℕ) (hq : 0 < q) :
    (a : ℝ) / q = (((a / q : ℕ) : ℤ) : ℝ) + remainderFraction a q := by
  have h := congrArg (fun k : ℕ => (k : ℝ)) (Nat.mod_add_div a q)
  push_cast at h
  unfold remainderFraction
  rw [div_eq_iff (Nat.cast_ne_zero.mpr hq.ne')]
  push_cast
  calc
    (a : ℝ) = (↑(a % q) : ℝ) + q * (↑(a / q) : ℝ) := h.symm
    _ = ((↑(a / q) : ℝ) + (↑(a % q) : ℝ) / q) * q := by
      rw [add_mul, div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr hq.ne')]
      ring

/-- The finite signed phase after each numerator is reduced modulo its own denominator. -/
noncomputable def bbpResidue (n : ℕ) : ℝ :=
  ∑ j ∈ Finset.range (n + 1),
    (4 * remainderFraction (16^(n-j)) (8*j+1) -
      2 * remainderFraction (16^(n-j)) (8*j+4) -
      remainderFraction (16^(n-j)) (8*j+5) -
      remainderFraction (16^(n-j)) (8*j+6))

private def bbpIntegerPart (n j : ℕ) : ℤ :=
  4 * (↑(16^(n-j) / (8*j+1) : ℕ) : ℤ) -
    2 * (↑(16^(n-j) / (8*j+4) : ℕ) : ℤ) -
    (↑(16^(n-j) / (8*j+5) : ℕ) : ℤ) -
    (↑(16^(n-j) / (8*j+6) : ℕ) : ℤ)

private theorem bbpScaledTerm_eq (n j : ℕ) :
    (16 : ℝ)^(n-j) * bbpCoefficient j =
      (bbpIntegerPart n j : ℝ) +
        (4 * remainderFraction (16^(n-j)) (8*j+1) -
          2 * remainderFraction (16^(n-j)) (8*j+4) -
          remainderFraction (16^(n-j)) (8*j+5) -
          remainderFraction (16^(n-j)) (8*j+6)) := by
  have h (s : ℕ) (hs : 0 < s) :
      (16 : ℝ)^(n-j) / (8*j + s) =
        (((16^(n-j) / (8*j+s) : ℕ) : ℤ) : ℝ) + remainderFraction (16^(n-j)) (8*j+s) := by
    simpa only [Nat.cast_pow, Nat.cast_ofNat, Nat.cast_add, Nat.cast_mul] using
      div_eq_intPart_add_remainder (16^(n-j)) (8*j+s) (by omega)
  unfold bbpCoefficient bbpIntegerPart
  have hm (c q : ℝ) : (16 : ℝ)^(n-j) * (c / q) = c * ((16 : ℝ)^(n-j) / q) := by
    rw [← mul_div_assoc, mul_comm ((16 : ℝ)^(n-j)) c, mul_div_assoc]
  simp only [Int.cast_sub, Int.cast_mul, Int.cast_ofNat, Int.cast_natCast, mul_sub, hm, one_mul]
  have h₁ := h 1 (by decide)
  have h₄ := h 4 (by decide)
  have h₅ := h 5 (by decide)
  have h₆ := h 6 (by decide)
  simp only [Nat.cast_one, Nat.cast_ofNat, Int.cast_natCast] at h₁ h₄ h₅ h₆
  rw [h₁, h₄, h₅, h₆]
  ring

/-- The scaled series tail strictly after the cutoff `n`. -/
noncomputable def bbpScaledTail (n : ℕ) : ℝ :=
  forcingTail 16 bbpForcing (n + 1) / 16

theorem bbpScaledTail_eq_tsum (n : ℕ) :
    bbpScaledTail n = ∑' j : ℕ, (1/16 : ℝ)^(j+1) * bbpCoefficient (j + (n+1) : ℕ) := by
  unfold bbpScaledTail forcingTail
  rw [div_eq_mul_inv, ← tsum_mul_right]
  apply tsum_congr
  intro j
  simp only [bbpForcing, Nat.add_sub_cancel, Nat.cast_ofNat, one_div]
  rw [Nat.add_comm (n+1) j]
  ring

/-- The absolute error in the scaled BBP tail is at most
`1 / (15 (n+1)^2)`, including at cutoff zero. -/
theorem abs_bbpScaledTail_le (n : ℕ) :
    |bbpScaledTail n| ≤ 1 / (15 * ((n : ℝ) + 1)^2) := by
  have h (j : ℕ) :
      |bbpForcing (n+1+j+1)| ≤ 16 / ((n : ℝ)+1)^2 := by
    have hbase : (1 : ℝ) ≤ (↑(n+1+j : ℕ) : ℝ) := by
      exact_mod_cast (show 1 ≤ n+1+j by omega)
    obtain ⟨hnonneg, hbound⟩ := bbpCoefficient_bounds hbase
    simp only [bbpForcing, Nat.add_sub_cancel]
    rw [abs_of_nonneg (mul_nonneg (by norm_num) hnonneg), ← mul_one_div]
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    refine hbound.trans ?_
    apply one_div_le_one_div_of_le (by positivity)
    gcongr
    push_cast
    linarith [Nat.cast_nonneg (α := ℝ) j]
  have htail := abs_forcingTail_le (b := 16) (by decide) bbpForcing (n+1) h
  unfold bbpScaledTail
  rw [abs_div, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 16)]
  calc
    _ ≤ (16 / ((n : ℝ)+1)^2 / ((16 : ℝ)-1)) / 16 :=
      div_le_div_of_nonneg_right htail (by norm_num)
    _ = _ := by norm_num; ring

private theorem bbpScaledSum (n : ℕ) :
    (16 : ℝ)^n * Real.pi =
      (∑ j ∈ Finset.range (n+1), (16 : ℝ)^(n-j) * bbpCoefficient j) + bbpScaledTail n := by
  rw [← hasSum_bbp_pi.tsum_eq, ← hasSum_bbp_pi.summable.sum_add_tsum_nat_add (n+1),
    mul_add, Finset.mul_sum, ← tsum_mul_left, bbpScaledTail_eq_tsum]
  congr 1
  · apply Finset.sum_congr rfl
    intro j hj
    have hjn : j ≤ n := by simpa only [Finset.mem_range, Nat.lt_succ_iff] using hj
    have hp : (16 : ℝ)^(n-j) * (16 : ℝ)^j = (16 : ℝ)^n := by
      rw [← pow_add, Nat.sub_add_cancel hjn]
    rw [one_div, inv_pow, ← mul_assoc, ← div_eq_mul_inv]
    rw [(div_eq_iff (by positivity : (16 : ℝ)^j ≠ 0)).2 hp.symm]
  · apply tsum_congr
    intro j
    have hc : j + (n + 1) = n + (j + 1) := by omega
    have hp : (16 : ℝ)^n * (1/16 : ℝ)^n = 1 := by
      rw [one_div, inv_pow, mul_inv_cancel₀ (by positivity)]
    rw [hc, pow_add, ← mul_assoc, ← mul_assoc, hp, one_mul]

/-- The BBP residue and its scaled tail give precisely the fractional
part of the base-16 orbit at every cutoff. -/
theorem fract_pow_mul_pi_eq_bbpResidue_add_tail (n : ℕ) :
    Int.fract ((16 : ℝ)^n * Real.pi) = Int.fract (bbpResidue n + bbpScaledTail n) := by
  rw [bbpScaledSum, Int.fract_eq_fract]
  refine ⟨∑ j ∈ Finset.range (n+1), bbpIntegerPart n j, ?_⟩
  simp only [bbpScaledTerm_eq, Finset.sum_add_distrib, bbpResidue, Int.cast_sum]
  ring

end Normality
