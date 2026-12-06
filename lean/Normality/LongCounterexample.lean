module

public import Normality.GroupedDigits
public import Normality.HotSpot
public import Normality.LongCriterion
public import Normality.PrefixInterpolation
public import Normality.RationalOrbits

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

/-- Every base at least two admits a rational with uniform one-digit
frequencies. Its canonical digit stream cycles through the whole alphabet. -/
theorem exists_rat_simplyNormal_pow_denominator (b : ℕ) (hb : 2 ≤ b) :
    ∃ A : ℕ, isSimplyNormalReal b
      (((A : ℚ) / ((b : ℚ)^b - 1) : ℚ) : ℝ) := by
  let hb0 : NeZero b := ⟨by omega⟩
  let s (n : ℕ) : Fin b := ⟨n%b, Nat.mod_lt n (by omega)⟩
  let x := Real.ofDigits s
  have htail : (fun i => s (i+b)) = s := by
    funext i
    apply Fin.ext
    simp [s]
  have hcanon : radixDigits b x = s := by
    apply radixDigits_ofDigits_eq_of_not_eventually_last hb
    intro n
    have hle : n ≤ b*(n+1) := (Nat.le_succ n).trans
      (Nat.le_mul_of_pos_left _ (by omega))
    refine ⟨b*(n+1)-n, ?_⟩
    have he : n+(b*(n+1)-n) = b*(n+1) := by omega
    rw [he]
    intro h
    have hv := congrArg Fin.val h
    simp only [s, Nat.mul_mod_right] at hv
    omega
  let A := (radixWordEquiv b b (fun i => s i.val)).val
  let q : ℚ := (A : ℚ) / ((b : ℚ)^b - 1)
  have hq : x = (q : ℝ) := by
    have he := Real.ofDigits_eq_sum_add_ofDigits s b
    rw [htail] at he
    have hA := radixWordEquiv_prefix s b
    change (A : ℝ) = _ at hA
    have hpow : 1 < (b : ℝ)^b := one_lt_pow₀ (by exact_mod_cast (show 1 < b by omega))
      (by omega)
    have hscaled : (b : ℝ)^b * x = (A : ℝ) + x := by
      calc
        (b : ℝ)^b * x =
            (b : ℝ)^b * ((∑ i ∈ Finset.range b, Real.ofDigitsTerm s i) +
              ((b : ℝ)^b)⁻¹ * x) := congrArg ((b : ℝ)^b * ·) he
        _ = _ := by
          rw [mul_add, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul, ← hA]
    dsimp [q]
    push_cast
    apply (eq_div_iff (sub_ne_zero.mpr hpow.ne')).2
    rw [mul_sub, mul_one, mul_comm x, hscaled, add_sub_cancel_right]
  refine ⟨A, hb, fun hd digit => ?_⟩
  change Tendsto (fun N : ℕ => (occurrenceCount (@radixDigits b hd (q : ℝ))
    (fun _ : Fin 1 => digit) N : ℝ) / (N : ℝ)) atTop (𝓝 (1 / (b : ℝ)))
  rw [← hq, hcanon]
  let w : Fin 1 → Fin b := fun _ => digit
  let c (N : ℕ) : ℝ := occurrenceCount s w N
  let p (j : ℕ) := b*j
  have hp : StrictMono p := fun _ _ hij => Nat.mul_lt_mul_of_pos_left hij (by omega)
  have hcount (j : ℕ) : occurrenceCount s w (p j) = j := by
    rw [occurrenceCount_grouped_phases]
    have he (r : ℕ) (hr : r ∈ Finset.range b) (n : ℕ) :
        occursAt s w (b*n+r) ↔ r = digit.val := by
      have hrb := Finset.mem_range.1 hr
      simp only [occursAt, Fin.forall_fin_one, Fin.val_zero, add_zero, w, Fin.ext_iff, s,
        Nat.mul_add_mod, Nat.mod_eq_of_lt hrb]
    simp_rw [Finset.sum_congr rfl fun r hr => Finset.sum_congr rfl fun n _ => if_congr
      (he r hr n) rfl rfl]
    simp only [Finset.sum_ite_irrel, Finset.sum_const, nsmul_eq_mul, Finset.card_range, mul_one,
      mul_zero, Finset.sum_ite_eq', Finset.mem_range, digit.isLt, ite_true, Nat.cast_id]
  have hgap : Tendsto (fun j => (p (j+1) : ℝ) / (p j : ℝ)) atTop (𝓝 1) := by
    have h := tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop (a := (1 : ℝ))
    have ht := tendsto_const_nhds.add h (a := (1 : ℝ))
    simp only [add_zero] at ht
    apply ht.congr'
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with j hj
    have hbR : (b : ℝ) ≠ 0 := by positivity
    have hjR : (j : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hj.ne'
    simp only [p, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    field_simp
  have hlim : Tendsto (fun j => c (p j) / (p j : ℝ)) atTop (𝓝 (1 / (b : ℝ))) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with j hj
    simp only [c, hcount, p, Nat.cast_mul]
    field_simp
  exact tendsto_count_div_of_sampled_prefixes c
    (fun i j h => by dsimp [c]; exact_mod_cast occurrenceCount_mono s w h)
    (fun _ => by positivity) p hp _ hgap hlim

/-- A denominator of the form `b^P - 1` yields a canonical expansion
with period `P`, for any positive `P`. -/
theorem radixDigits_periodic_div_pow_sub_one {b P : ℕ} [NeZero b]
    (hb : 2 ≤ b) (hP : 0 < P) (A : ℕ) :
    Function.Periodic (radixDigits b ((A : ℝ) / ((b : ℝ)^P - 1))) P := by
  let x : ℝ := (A : ℝ) / ((b : ℝ)^P - 1)
  have hd : (b : ℝ)^P - 1 ≠ 0 := sub_ne_zero.mpr
    (one_lt_pow₀ (by exact_mod_cast (show 1 < b by omega)) hP.ne').ne'
  have hmul : (b : ℝ)^P * x = (A : ℝ) + x := by
    dsimp [x]
    field_simp
    ring
  have hOrbit : radixOrbit b x P = Int.fract x := by
    rw [radixOrbit, hmul, Int.fract_natCast_add]
  intro n
  change radixDigits b x (n+P) = radixDigits b x n
  rw [add_comm n P, ← radixDigits_shift x P n, hOrbit]
  simp only [radixDigits, Int.fract_fract]

/-- For any finite set of positive exponents there is a rational whose
canonical base-`b` expansion is periodic, which is simply normal in all
the prescribed powers and fails full normality in base `b`. -/
theorem exists_periodic_simplyNormal_prescribed_basePowers {b : ℕ} [NeZero b]
    (hb : 2 ≤ b) (S : Finset ℕ) (hS : ∀ m ∈ S, 0 < m) :
    ∃ q : ℚ, (∃ P > 0, Function.Periodic (radixDigits b (q : ℝ)) P) ∧
      (∀ m ∈ S, isSimplyNormalReal (b^m) (q : ℝ)) ∧ ¬ isNormalReal b (q : ℝ) := by
  let L := ∏ m ∈ S, m
  have hL : 0 < L := Finset.prod_pos hS
  let B := b^L
  have hB : 2 ≤ B := one_lt_pow₀ (by omega : 1 < b) hL.ne'
  obtain ⟨A, hA⟩ := exists_rat_simplyNormal_pow_denominator B hB
  let q : ℚ := (A : ℚ) / ((B : ℚ)^B - 1)
  have hcast : (q : ℝ) = (A : ℝ) / ((b : ℝ)^(L*B) - 1) := by
    simp only [q, Rat.cast_div, Rat.cast_natCast, Rat.cast_sub, Rat.cast_one, Rat.cast_pow, B,
      Nat.cast_pow, pow_mul]
  refine ⟨q, ⟨L*B, Nat.mul_pos hL (by omega), ?_⟩, ?_, not_isNormalReal_ratCast hb q⟩
  · rw [hcast]
    exact radixDigits_periodic_div_pow_sub_one hb (Nat.mul_pos hL (by omega)) A
  · intro m hm
    obtain ⟨e, he⟩ := Finset.dvd_prod_of_mem (fun i => i) hm
    have he0 : 0 < e := by by_contra! hn; simp [show e = 0 by omega] at he; omega
    have hd : 2 ≤ b^m := one_lt_pow₀ (by omega : 1 < b) (hS m hm).ne'
    apply isSimplyNormalReal_of_basePow hd he0 (q : ℝ)
    have hbase : (b^m)^e = B := by rw [← pow_mul, ← he]
    rw [hbase]
    exact hA

end Normality
