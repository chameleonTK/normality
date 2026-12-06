module

public import Normality.GroupedDigits
public import Normality.FinitePrefix
public import Mathlib.Data.Nat.Cast.Field

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The terms of the Stoneham series for α₂,₃, indexed from zero. -/
noncomputable def stoneham23Term (i : ℕ) : ℝ :=
  (1 / 3 : ℝ) ^ (i+1) * (1 / 2 : ℝ) ^ (3 ^ (i+1) : ℕ)

/-- The Stoneham number α₂,₃. -/
noncomputable def stoneham23 : ℝ :=
  ∑' i : ℕ, stoneham23Term i

private theorem stoneham23Term_pos (i : ℕ) : 0 < stoneham23Term i := by
  unfold stoneham23Term
  positivity

theorem summable_stoneham23Term : Summable stoneham23Term := by
  have hg := (summable_geometric_of_lt_one (by norm_num : 0 ≤ (1/3 : ℝ))
    (by norm_num : (1/3 : ℝ) < 1)).mul_left (1/3 : ℝ)
  refine Summable.of_nonneg_of_le (fun i => (stoneham23Term_pos i).le) (fun i => ?_) hg
  simp only [stoneham23Term, pow_succ' (1/3 : ℝ) i]
  exact mul_le_of_le_one_right (by positivity) (pow_le_one₀ (by norm_num) (by norm_num))

private theorem stoneham23_scaled_partial (j : ℕ) :
    ∃ q : ℕ, (6 : ℝ) ^ (3 ^ j : ℕ) * (∑ i ∈ Finset.range j, stoneham23Term i) = q := by
  let M : ℕ := 3 ^ j
  let d (i : ℕ) : ℕ := 3 ^ (i+1) * 2 ^ (3 ^ (i+1) : ℕ)
  refine ⟨∑ i ∈ Finset.range j, 6^M / d i, ?_⟩
  rw [Finset.mul_sum, Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro i hi
  have hij : i+1 ≤ j := Finset.mem_range.mp hi
  have hM : (3 : ℕ) ^ (i+1) ≤ M := pow_le_pow_right₀ (by decide) hij
  have hjM : j ≤ M := by
    have h := Nat.lt_pow_self (a := 3) (n := j) (by decide)
    exact h.le
  have hd : d i ∣ 6^M := by
    change 3^(i+1) * 2^(3^(i+1) : ℕ) ∣ 6^M
    rw [show (6 : ℕ) = 3*2 by decide, mul_pow]
    exact mul_dvd_mul (Nat.pow_dvd_pow 3 (hij.trans hjM)) (Nat.pow_dvd_pow 2 hM)
  have hd0 : (d i : ℝ) ≠ 0 := by dsimp [d]; positivity
  rw [Nat.cast_div hd hd0, Nat.cast_pow]
  simp only [d, M, stoneham23Term, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat,
    div_eq_mul_inv, one_mul, inv_pow, mul_inv]

private theorem stoneham23_tail_bound (j : ℕ) :
    0 ≤ (∑' i : ℕ, stoneham23Term (j+i)) ∧
    (∑' i : ℕ, stoneham23Term (j+i)) ≤
      (1/2 : ℝ) ^ (3 * 3 ^ j : ℕ) * (1/2 : ℝ) := by
  let B : ℝ := (1/2 : ℝ) ^ (3 * 3 ^ j : ℕ)
  have hg := summable_geometric_of_lt_one (by norm_num : 0 ≤ (1/3 : ℝ))
    (by norm_num : (1/3 : ℝ) < 1)
  have hshift : Summable (fun i => stoneham23Term (j+i)) := by
    simpa only [Nat.add_comm j] using (summable_nat_add_iff j).2 summable_stoneham23Term
  refine ⟨tsum_nonneg (fun i => (stoneham23Term_pos _).le), ?_⟩
  have hterm (i : ℕ) : stoneham23Term (j+i) ≤ (B * (1/3 : ℝ)) * (1/3 : ℝ)^i := by
    have h3 : (1/3 : ℝ)^(j+i+1) ≤ (1/3 : ℝ)^(i+1) :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    have h2 : (1/2 : ℝ)^(3 ^ (j+i+1) : ℕ) ≤ B := by
      apply pow_le_pow_of_le_one (by norm_num) (by norm_num)
      rw [← pow_succ']
      exact pow_le_pow_right₀ (by decide : 1 ≤ (3 : ℕ)) (by omega)
    unfold stoneham23Term
    calc
      _ ≤ (1/3 : ℝ)^(i+1) * B := mul_le_mul h3 h2 (by positivity) (by positivity)
      _ = _ := by rw [pow_succ']; ring
  change (∑' i : ℕ, stoneham23Term (j+i)) ≤ B * (1/2 : ℝ)
  calc
    _ ≤ ∑' i : ℕ, (B * (1/3 : ℝ)) * (1/3 : ℝ)^i :=
      hshift.tsum_le_tsum hterm (hg.mul_left _)
    _ = _ := by rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring

/-- At the cutoffs 9·3ⁿ, the base-six fractional part is below 6⁻³ⁿ. -/
theorem radixOrbit_stoneham23_baseSix_lt (n : ℕ) :
    radixOrbit 6 stoneham23 (9 * 3^n) < 1 / (6 : ℝ) ^ (3^n : ℕ) := by
  let j := n+2
  let M : ℕ := 3^j
  let L : ℕ := 3^n
  have hM : M = 9*L := by simp [M, j, L, pow_add, Nat.mul_comm]
  have hL : 0 < L := by dsimp [L]; positivity
  obtain ⟨q, hq⟩ := stoneham23_scaled_partial j
  change (6 : ℝ)^M * (∑ i ∈ Finset.range j, stoneham23Term i) = (q : ℝ) at hq
  let T : ℝ := ∑' i : ℕ, stoneham23Term (j+i)
  have hsum : stoneham23 = (∑ i ∈ Finset.range j, stoneham23Term i) + T := by
    simpa only [stoneham23, T, Nat.add_comm j] using
      (summable_stoneham23Term.sum_add_tsum_nat_add j).symm
  have htail := stoneham23_tail_bound j
  have hT₀ : 0 ≤ (6 : ℝ)^M * T :=
    mul_nonneg (by positivity) htail.1
  have hscale : (6 : ℝ)^M * T ≤ (3/4 : ℝ)^M * (1/2 : ℝ) := calc
    _ ≤ (6 : ℝ)^M * ((1/2 : ℝ)^(3*M) * (1/2 : ℝ)) :=
      mul_le_mul_of_nonneg_left htail.2 (by positivity)
    _ = _ := by
      rw [pow_mul, ← mul_assoc, ← mul_pow]
      norm_num
  have hsmall : (6 : ℝ)^M * T < 1 / (6 : ℝ)^L := by
    calc
      _ ≤ (3/4 : ℝ)^M * (1/2 : ℝ) := hscale
      _ ≤ (3/4 : ℝ)^M := mul_le_of_le_one_right (by positivity) (by norm_num)
      _ < _ := by
        rw [hM, pow_mul, one_div, ← inv_pow]
        exact pow_lt_pow_left₀ (by norm_num) (by norm_num) hL.ne'
  have hT₁ : (6 : ℝ)^M * T < 1 := hsmall.trans_le
    (div_le_one_of_le₀ (one_le_pow₀ (by norm_num)) (by positivity))
  change radixOrbit 6 stoneham23 (9*L) < _
  rw [← hM]
  change Int.fract ((6 : ℝ)^M * stoneham23) < _
  rw [hsum, mul_add, hq, add_comm, Int.fract_add_natCast,
    Int.fract_eq_self.mpr ⟨hT₀, hT₁⟩]
  exact hsmall

/-- The 3ⁿ canonical digits starting at zero-based position 9·3ⁿ are zero. -/
theorem radixDigits_stoneham23_baseSix_zero (n i : ℕ) (hi : i < 3^n) :
    (radixDigits 6 stoneham23 (9 * 3^n + i)).val = 0 := by
  let M : ℕ := 9*3^n
  let y := radixOrbit 6 stoneham23 M
  have hy : y < 1 / (6 : ℝ)^(3^n : ℕ) := radixOrbit_stoneham23_baseSix_lt n
  have hy₀ : 0 ≤ y := (radixOrbit_mem_Ico 6 stoneham23 M).1
  have hi' : (6 : ℝ)^(i+1) ≤ (6 : ℝ)^(3^n : ℕ) :=
    pow_le_pow_right₀ (by norm_num) (by omega)
  have hsmall : (6 : ℝ)^(i+1) * y < 1 := calc
    _ ≤ (6 : ℝ)^(3^n : ℕ) * y := mul_le_mul_of_nonneg_right hi' hy₀
    _ < 1 := by
      have h := mul_lt_mul_of_pos_left hy (show 0 < (6 : ℝ)^(3^n : ℕ) by positivity)
      rwa [mul_one_div_cancel (by positivity : (6 : ℝ)^(3^n : ℕ) ≠ 0)] at h
  have horbit : radixOrbit 6 y i = (6 : ℝ)^i * y := by
    have hle : (6 : ℝ)^i ≤ (6 : ℝ)^(i+1) := pow_le_pow_right₀ (by norm_num) (by omega)
    exact Int.fract_eq_self.mpr ⟨by positivity,
      (mul_le_mul_of_nonneg_right hle hy₀).trans_lt hsmall⟩
  change (radixDigits 6 stoneham23 (M+i)).val = 0
  rw [radixDigits_val_eq_floor, ← radixOrbit_add, horbit]
  change ⌊(6 : ℝ) * ((6 : ℝ)^i * y)⌋₊ = 0
  rw [← mul_assoc, ← pow_succ']
  exact Nat.floor_eq_zero.mpr hsmall

/-- The base-six zero digit fails the frequency limit for simple normality. -/
theorem not_isSimplyNormalReal_stoneham23_baseSix : ¬ isSimplyNormalReal 6 stoneham23 := by
  classical
  intro hn
  let L (n : ℕ) : ℕ := 3^n
  let M (n : ℕ) : ℕ := 9 * L n
  let N (n : ℕ) : ℕ := M n + L n
  let s := radixDigits 6 stoneham23
  let w : Fin 1 → Fin 6 := fun _ => 0
  let C (m : ℕ) := occurrenceCount s w m
  let F (m : ℕ) : ℝ := (C m : ℝ) / m
  have hfreq : Tendsto F atTop (𝓝 (1/6 : ℝ)) := hn.2 (inferInstance : NeZero 6) 0
  have hL : Tendsto L atTop atTop := tendsto_pow_atTop_atTop_of_one_lt (by decide : 1 < (3 : ℕ))
  have hM : Tendsto M atTop atTop := by
    apply tendsto_atTop.2
    intro A
    filter_upwards [hL.eventually_ge_atTop A] with n hn
    dsimp [M]
    omega
  have hN : Tendsto N atTop atTop := by
    apply tendsto_atTop.2
    intro A
    filter_upwards [hM.eventually_ge_atTop A] with n hn
    dsimp [N]
    omega
  have hcount (n : ℕ) : C (N n) = C (M n) + L n := by
    have hrun : occurrenceCount (fun i => s (M n + i)) w (L n) = L n := by
      unfold occurrenceCount
      rw [Finset.filter_true_of_mem, Finset.card_range]
      intro i hi a
      have ha : a.val = 0 := by have := a.isLt; omega
      apply Fin.ext
      simp only [ha, Nat.add_zero, w, Fin.val_zero]
      exact radixDigits_stoneham23_baseSix_zero n i (Finset.mem_range.mp hi)
    exact (occurrenceCount_add_prefix s w (M n) (L n)).trans (congrArg (C (M n) + ·) hrun)
  have he (n : ℕ) : 10 * F (N n) - 9 * F (M n) = 1 := by
    have hc := hcount n
    have hℓ : (0 : ℝ) < L n := by dsimp [L]; positivity
    have hcast : (C (N n) : ℝ) = (C (M n) : ℝ) + L n := by exact_mod_cast hc
    have hMr : (M n : ℝ) = 9 * (L n : ℝ) := by simp [M]
    have hNr : (N n : ℝ) = 10 * (L n : ℝ) := by simp [N, hMr]; ring
    unfold F
    rw [hcast, hMr, hNr]
    field_simp
    ring
  have ht := ((hfreq.comp hN).const_mul (10 : ℝ)).sub ((hfreq.comp hM).const_mul (9 : ℝ))
  have ht' : Tendsto (fun _ : ℕ => (1 : ℝ)) atTop (𝓝 (10 * (1/6 : ℝ) - 9 * (1/6 : ℝ))) :=
    ht.congr he
  have hlim := tendsto_nhds_unique ht' tendsto_const_nhds
  norm_num at hlim

theorem not_isNormalReal_stoneham23_baseSix : ¬ isNormalReal 6 stoneham23 := by
  intro hn
  apply not_isSimplyNormalReal_stoneham23_baseSix
  simpa only [pow_one] using IsNormalReal.simplyNormal_basePow (b := 6) (m := 1) hn Nat.one_pos

end Normality
