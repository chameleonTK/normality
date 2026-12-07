module

public import Normality.QuadraticCharacterSums
public import Mathlib.NumberTheory.Divisors
public import Mathlib.NumberTheory.Harmonic.Bounds

@[expose] public section

namespace Normality

open Finset

private theorem sum_Icc_inv_sqrt_le (n : ℕ) :
    (∑ j ∈ Icc 1 n, (Real.sqrt (j : ℝ))⁻¹) ≤ 2 * Real.sqrt (n : ℝ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show Icc 1 (n+1) = insert (n+1) (Icc 1 n) by
      ext j
      simp only [mem_Icc, mem_insert]
      omega, sum_insert (by simp)]
    push_cast
    have ha := Real.sqrt_nonneg (n : ℝ)
    have hb := Real.sqrt_pos.2 (show (0 : ℝ) < n+1 by positivity)
    have hs := Real.sqrt_le_sqrt (show (n : ℝ) ≤ n+1 by linarith)
    have ha2 := Real.sq_sqrt (Nat.cast_nonneg (α := ℝ) n)
    have hb2 := Real.sq_sqrt (show (0 : ℝ) ≤ n+1 by positivity)
    have hprod : (Real.sqrt ((n : ℝ)+1) - Real.sqrt n) *
        (Real.sqrt ((n : ℝ)+1) + Real.sqrt n) = 1 := by nlinarith
    have hstep : (Real.sqrt ((n : ℝ)+1))⁻¹ ≤
        2*(Real.sqrt ((n : ℝ)+1)-Real.sqrt n) := by
      rw [inv_eq_one_div, div_le_iff₀ hb]
      calc
        1 = _ := hprod.symm
        _ ≤ (2*(Real.sqrt ((n : ℝ)+1)-Real.sqrt n))*Real.sqrt ((n : ℝ)+1) := by
          nlinarith [mul_nonneg (sub_nonneg.mpr hs) (sub_nonneg.mpr hs)]
    linarith

/-- The reciprocal square roots of the positive divisors have a
quarter-power bound, by separating a divisor from its complementary divisor. -/
theorem sum_divisors_inv_sqrt_le (q : ℕ) :
    (∑ d ∈ q.divisors, (Real.sqrt (d : ℝ))⁻¹) ≤ 3 * Real.sqrt (Real.sqrt (q : ℝ)) := by
  classical
  by_cases hq : q = 0
  · simp [hq]
  let t := q.sqrt
  let small := q.divisors.filter fun d => d ≤ t
  let large := q.divisors.filter fun d => ¬ d ≤ t
  have ht : (t : ℝ) ≤ Real.sqrt q := by
    apply Real.le_sqrt_of_sq_le
    exact_mod_cast Nat.sqrt_le' q
  have hs : (∑ d ∈ small, (Real.sqrt (d : ℝ))⁻¹) ≤ 2*Real.sqrt (Real.sqrt q) := by
    refine (sum_le_sum_of_subset_of_nonneg (t := Icc 1 t) ?_ (by intros; positivity)).trans ?_
    · intro d hd
      obtain ⟨hdiv, hdt⟩ := mem_filter.mp hd
      exact mem_Icc.mpr ⟨Nat.pos_of_mem_divisors hdiv, hdt⟩
    · exact (sum_Icc_inv_sqrt_le t).trans
        (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ht) (by norm_num))
  have hlcard : large.card ≤ t := by
    rw [← show (Icc 1 t).card = t by simp]
    apply card_le_card_of_injOn (fun d : ℕ => q/d)
    · intro d hd
      obtain ⟨hdiv, hdt⟩ := mem_filter.mp hd
      have hdpos := Nat.pos_of_mem_divisors hdiv
      apply mem_Icc.mpr
      refine ⟨(Nat.le_div_iff_mul_le hdpos).2 (by simpa using Nat.divisor_le hdiv), ?_⟩
      apply Nat.lt_succ_iff.mp
      apply (Nat.div_lt_iff_lt_mul hdpos).2
      have ht' : t+1 ≤ d := by omega
      exact (Nat.lt_succ_sqrt q).trans_le (Nat.mul_le_mul_left (t+1) ht')
    · intro d hd e he hde
      have hdq := Nat.div_mul_cancel (Nat.dvd_of_mem_divisors (mem_filter.mp hd).1)
      have heq := Nat.div_mul_cancel (Nat.dvd_of_mem_divisors (mem_filter.mp he).1)
      change q/d = q/e at hde
      rw [← hde] at heq
      have hdiv := (mem_filter.mp hd).1
      have hpos := Nat.div_pos (Nat.divisor_le hdiv) (Nat.pos_of_mem_divisors hdiv)
      exact Nat.eq_of_mul_eq_mul_left hpos (hdq.trans heq.symm)
  have hq0 : (0 : ℝ) ≤ q := by positivity
  have hroot : 0 < Real.sqrt (Real.sqrt (q : ℝ)) := by positivity
  have hl : (∑ d ∈ large, (Real.sqrt (d : ℝ))⁻¹) ≤ Real.sqrt (Real.sqrt q) := by
    calc
      _ ≤ ∑ _ ∈ large, (Real.sqrt (Real.sqrt (q : ℝ)))⁻¹ := by
        apply sum_le_sum
        intro d hd
        have htd : t+1 ≤ d := by have := (mem_filter.mp hd).2; omega
        have hdsq : (q : ℝ) ≤ (d : ℝ)^2 := by
          exact_mod_cast (Nat.lt_succ_sqrt' q).le.trans (Nat.pow_le_pow_left htd 2)
        have hrd := Real.sqrt_le_left (Nat.cast_nonneg (α := ℝ) d) |>.2 hdsq
        exact (inv_anti₀ hroot (Real.sqrt_le_sqrt hrd))
      _ = (large.card : ℝ) * (Real.sqrt (Real.sqrt (q : ℝ)))⁻¹ := by simp
      _ ≤ Real.sqrt q * (Real.sqrt (Real.sqrt (q : ℝ)))⁻¹ :=
        mul_le_mul_of_nonneg_right
          ((show (large.card : ℝ) ≤ t by exact_mod_cast hlcard).trans ht) (by positivity)
      _ = _ := by
        nth_rw 1 [← Real.sq_sqrt (Real.sqrt_nonneg (q : ℝ))]
        field_simp
  rw [← sum_filter_add_sum_filter_not q.divisors (fun d => d ≤ t)]
  change (∑ d ∈ small, _) + (∑ d ∈ large, _) ≤ _
  linarith

private theorem sum_multiples_sqrt_div_le (q d : ℕ) (hd : 0 < d) :
    (∑ h ∈ (Icc 1 q).filter (fun h => d ∣ h), Real.sqrt (d : ℝ) / (h : ℝ)) ≤
      (Real.sqrt (d : ℝ))⁻¹ * (harmonic q : ℝ) := by
  rw [harmonic_eq_sum_Icc, Rat.cast_sum, mul_sum]
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  apply sum_le_sum_of_injOn (fun h : ℕ => h/d)
  · intro a ha b hb hab
    have ha' := Nat.div_mul_cancel (mem_filter.mp ha).2
    have hb' := Nat.div_mul_cancel (mem_filter.mp hb).2
    change a/d = b/d at hab
    rw [← ha', ← hb', hab]
  · intro j hj
    obtain ⟨h, hh, rfl⟩ := mem_image.mp hj
    obtain ⟨hr, hdiv⟩ := mem_filter.mp hh
    obtain ⟨hh₁, hh₂⟩ := mem_Icc.mp hr
    refine mem_Icc.mpr ⟨(Nat.le_div_iff_mul_le hd).2 ?_, (Nat.div_le_self _ _).trans hh₂⟩
    simpa using Nat.le_of_dvd (by omega : 0 < h) hdiv
  · intro h hh
    have hh' : h/d*d = h := Nat.div_mul_cancel (mem_filter.mp hh).2
    have hhR : ((h/d : ℕ) : ℝ) * (d : ℝ) = (h : ℝ) := by exact_mod_cast hh'
    rw [Rat.cast_inv, Rat.cast_natCast, ← hhR]
    have he : Real.sqrt (d : ℝ) / (d : ℝ) = (Real.sqrt (d : ℝ))⁻¹ := by
      calc
        _ = Real.sqrt (d : ℝ) / (Real.sqrt (d : ℝ) * Real.sqrt (d : ℝ)) :=
          congrArg (fun z => Real.sqrt (d : ℝ) / z) (Real.mul_self_sqrt hdR.le).symm
        _ = _ := by rw [div_mul_eq_div_div, div_self (Real.sqrt_pos.2 hdR).ne', one_div]
    rw [mul_comm ((h/d : ℕ) : ℝ), div_mul_eq_div_div, he, div_eq_mul_inv]
  · intro j _ _
    rw [Rat.cast_inv, Rat.cast_natCast]
    positivity

/-- The weighted harmonic sum of square roots of gcds has a
quarter-power bound times a logarithm. -/
theorem sum_Icc_sqrt_gcd_div_le (q : ℕ) (hq : q ≠ 0) :
    (∑ h ∈ Icc 1 q, Real.sqrt (q.gcd h : ℝ) / (h : ℝ)) ≤
      (3 * Real.sqrt (Real.sqrt (q : ℝ))) * (1 + Real.log (q : ℝ)) := by
  classical
  calc
    _ ≤ ∑ h ∈ Icc 1 q, ∑ d ∈ q.divisors, if d ∣ h then Real.sqrt (d : ℝ) / (h : ℝ) else 0 := by
      apply sum_le_sum
      intro h _
      have hg : q.gcd h ∈ q.divisors := Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_left _ _, hq⟩
      simpa [Nat.gcd_dvd_right] using
        (single_le_sum (f := fun d => if d ∣ h then Real.sqrt (d : ℝ) / (h : ℝ) else 0)
          (fun x _ => by split_ifs <;> positivity) hg)
    _ = ∑ d ∈ q.divisors, ∑ h ∈ (Icc 1 q).filter (fun h => d ∣ h),
        Real.sqrt (d : ℝ) / (h : ℝ) := by
      rw [sum_comm]
      simp only [sum_filter]
    _ ≤ ∑ d ∈ q.divisors, (Real.sqrt (d : ℝ))⁻¹ * (harmonic q : ℝ) :=
      sum_le_sum (fun _ hd => sum_multiples_sqrt_div_le _ _ (Nat.pos_of_mem_divisors hd))
    _ ≤ _ := by
      rw [← sum_mul]
      have hc : 0 ≤ (harmonic q : ℝ) := by
        rw [harmonic_eq_sum_Icc, Rat.cast_sum]
        apply sum_nonneg
        intro i _
        rw [Rat.cast_inv, Rat.cast_natCast]
        positivity
      exact mul_le_mul (sum_divisors_inv_sqrt_le q) (harmonic_le_one_add_log q) hc (by positivity)

open scoped ZMod

private theorem val_neg_eq_sub {q : ℕ} [NeZero q] {h : ZMod q} (hh : h ≠ 0) :
    (-h).val = q - h.val := by
  let : NeZero h := ⟨hh⟩
  exact ZMod.val_neg_of_ne_zero h

private theorem residueIntervalTest_dft_norm_le {q : ℕ} [NeZero q] {A B : ℕ}
    (hAB : A ≤ B) (hB : B ≤ q) {h : ZMod q} (hh : h ≠ 0) :
    ‖𝓕 (residueIntervalTest A B) h‖ ≤
      ((q : ℝ)/2) * ((h.val : ℝ)⁻¹ + ((-h).val : ℝ)⁻¹) := by
  have h₁ : (0 : ℝ) < h.val := by
    exact_mod_cast Nat.pos_of_ne_zero (fun hz => hh ((ZMod.val_eq_zero h).mp hz))
  have h₂ : (0 : ℝ) < (-h).val := by
    exact_mod_cast Nat.pos_of_ne_zero (fun hz =>
      hh (neg_eq_zero.mp ((ZMod.val_eq_zero (-h)).mp hz)))
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  have hV : ((-h).val : ℝ) = (q : ℝ) - h.val := by
    rw [val_neg_eq_sub hh, Nat.cast_sub (ZMod.val_lt h).le]
  have hb := residueIntervalTest_dft_norm_mul_le hAB hB h
  rw [show (q : ℝ) - (-h).val = h.val by linarith] at hb
  let m : ℝ := min ((-h).val : ℝ) h.val
  have hm : 0 < m := lt_min h₂ h₁
  have hn : ‖𝓕 (residueIntervalTest A B) h‖ ≤ (q : ℝ)/2*m⁻¹ := by
    change ‖𝓕 (residueIntervalTest A B) h‖ * (4*(m/q)) ≤ 2 at hb
    rw [← div_eq_mul_inv]
    apply (le_div_iff₀ hm).2
    have hb' := (div_le_iff₀ hq).mp (show ‖𝓕 (residueIntervalTest A B) h‖ * 4 * m / q ≤ 2 by
      convert hb using 1; ring)
    linarith only [hb']
  apply hn.trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  dsimp [m]
  rcases le_total ((-h).val : ℝ) (h.val : ℝ) with hle | hle
  · rw [min_eq_left hle]
    exact le_add_of_nonneg_left (by positivity)
  · rw [min_eq_right hle]
    exact le_add_of_nonneg_right (by positivity)

private theorem sum_zmod_sqrt_gcd_inv_le (q : ℕ) [NeZero q] :
    (∑ h ∈ (univ : Finset (ZMod q)).erase 0,
      Real.sqrt (q.gcd h.val : ℝ) * (h.val : ℝ)⁻¹) ≤
      (3*Real.sqrt (Real.sqrt (q : ℝ)))*(1+Real.log (q : ℝ)) := by
  classical
  refine le_trans ?_ (sum_Icc_sqrt_gcd_div_le q (NeZero.ne q))
  apply sum_le_sum_of_injOn (fun h : ZMod q => h.val)
  · intro a _ b _ hab
    exact ZMod.val_injective q hab
  · intro j hj
    obtain ⟨h, hh, rfl⟩ := mem_image.mp hj
    have hp : 0 < h.val := Nat.pos_of_ne_zero (fun hz =>
      (mem_erase.mp hh).1 ((ZMod.val_eq_zero h).mp hz))
    exact mem_Icc.mpr ⟨hp, (ZMod.val_lt h).le⟩
  · intro _ _
    rw [div_eq_mul_inv]
  · intro _ _ _
    positivity

private theorem sum_zmod_reflect_sqrt_gcd (q : ℕ) [NeZero q] :
    (∑ h ∈ (univ : Finset (ZMod q)).erase 0,
      Real.sqrt (q.gcd h.val : ℝ) * ((-h).val : ℝ)⁻¹) =
      ∑ h ∈ (univ : Finset (ZMod q)).erase 0,
        Real.sqrt (q.gcd h.val : ℝ) * (h.val : ℝ)⁻¹ := by
  classical
  apply sum_bij (fun h _ => -h)
  · intro h hh
    exact mem_erase.mpr ⟨fun he => (mem_erase.mp hh).1 (neg_eq_zero.mp he), mem_univ _⟩
  · intro x _ y _ he
    exact neg_injective he
  · intro h hh
    exact ⟨-h, mem_erase.mpr ⟨fun he => (mem_erase.mp hh).1 (neg_eq_zero.mp he), mem_univ _⟩,
      neg_neg h⟩
  · intro h hh
    rw [show q.gcd (-h).val = q.gcd h.val by
      rw [val_neg_eq_sub (mem_erase.mp hh).1, Nat.gcd_self_sub_right (ZMod.val_lt h).le]]

/-- A complete period of a quadratic has a power-saving discrepancy
in every interval of canonical residues, uniformly in its linear coefficient. -/
theorem quadraticResidueInterval_complete_powerBound {q : ℕ} [NeZero q]
    (δ : ZMod q) {A B : ℕ} (hAB : A ≤ B) (hB : B ≤ q) :
    |(((univ : Finset (ZMod q)).filter
        (fun x => (x^2+δ*x).val ∈ Ico A B)).card : ℝ) - ((B-A : ℕ) : ℝ)| ≤
      Real.sqrt (2*(q : ℝ)) * ((3*Real.sqrt (Real.sqrt (q : ℝ)))*(1+Real.log (q : ℝ))) := by
  classical
  let H := (univ : Finset (ZMod q)).erase 0
  let C := (q : ℝ)/2 * Real.sqrt (2*(q : ℝ))
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  have hC : 0 ≤ C := by dsimp [C]; positivity
  let f (h : ZMod q) := Real.sqrt (q.gcd h.val : ℝ) * (h.val : ℝ)⁻¹
  let g (h : ZMod q) := Real.sqrt (q.gcd h.val : ℝ) * ((-h).val : ℝ)⁻¹
  have hterm (h : ZMod q) (hh : h ∈ H) :
      ‖𝓕 (residueIntervalTest A B) h‖ * Real.sqrt ((q : ℝ) * q.gcd (2*h.val)) ≤
        C*(f h+g h) := by
    have hdvd : q.gcd (2*h.val) ∣ 2*q.gcd h.val := by
      rw [← Nat.gcd_mul_left]
      exact Nat.gcd_dvd_gcd_of_dvd_left _ (Nat.dvd_mul_left q 2)
    have hle : (q.gcd (2*h.val) : ℝ) ≤ 2*(q.gcd h.val : ℝ) := by
      exact_mod_cast Nat.le_of_dvd (Nat.mul_pos (by decide) (Nat.gcd_pos_of_pos_left _ (NeZero.pos q))) hdvd
    have hrad : Real.sqrt ((q : ℝ) * q.gcd (2*h.val)) ≤
        Real.sqrt (2*(q : ℝ)) * Real.sqrt (q.gcd h.val : ℝ) := by
      rw [← Real.sqrt_mul (by positivity), mul_comm 2 (q : ℝ), mul_assoc]
      exact Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hle hq.le)
    calc
      _ ≤ (((q : ℝ)/2) * ((h.val : ℝ)⁻¹ + ((-h).val : ℝ)⁻¹)) *
          (Real.sqrt (2*(q : ℝ)) * Real.sqrt (q.gcd h.val : ℝ)) :=
        mul_le_mul (residueIntervalTest_dft_norm_le hAB hB (mem_erase.mp hh).1)
          hrad (by positivity) (by positivity)
      _ = _ := by dsimp [C, f, g]; ring
  refine (quadraticResidueInterval_complete_discrepancy_le δ hB).trans ?_
  calc
    _ ≤ (q : ℝ)⁻¹ * ∑ h ∈ H, C*(f h+g h) :=
      mul_le_mul_of_nonneg_left (sum_le_sum hterm) (by positivity)
    _ = Real.sqrt (2*(q : ℝ)) * ∑ h ∈ H, f h := by
      rw [← mul_sum, sum_add_distrib, show (∑ h ∈ H, g h) = ∑ h ∈ H, f h from
        sum_zmod_reflect_sqrt_gcd q]
      dsimp [C]
      field_simp
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (sum_zmod_sqrt_gcd_inv_le q) (by positivity)

/-- The complete-period power saving controls an input interval at
any starting index. The final incomplete period costs at most its length. -/
theorem quadraticResidueInterval_range_powerBound {q : ℕ} [NeZero q]
    (δ A N : ℕ) {L U : ℕ} (hLU : L ≤ U) (hU : U ≤ q) :
    |(∑ i ∈ range N, (if ((A+i)^2+δ*(A+i)) % q ∈ Ico L U then (1 : ℝ) else 0)) -
        (N : ℝ)*(((U-L : ℕ) : ℝ)/q)| ≤
      ((N/q : ℕ) : ℝ) * (Real.sqrt (2*(q : ℝ)) *
        ((3*Real.sqrt (Real.sqrt (q : ℝ)))*(1+Real.log (q : ℝ)))) + (N%q : ℕ) := by
  classical
  let p : ℝ := ((U-L : ℕ) : ℝ)/q
  let v (x : ZMod q) : ℝ :=
    if (x^2+(δ : ZMod q)*x).val ∈ Ico L U then 1 else 0
  let f (n : ℕ) : ℝ := v (n : ZMod q)-p
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  have hp₀ : 0 ≤ p := by dsimp [p]; positivity
  have hp₁ : p ≤ 1 := (div_le_one hq).mpr (by
    exact_mod_cast (Nat.sub_le U L).trans hU)
  have hunit (n : ℕ) : ‖f n‖ ≤ 1 := by
    rw [Real.norm_eq_abs]
    dsimp [f, v]
    split_ifs <;> apply abs_le.mpr <;> constructor <;> linarith
  have hper : Function.Periodic f q := by
    intro n
    simp [f]
  have hsum : (∑ i ∈ range q, v ((A+i : ℕ) : ZMod q)) = ∑ h : ZMod q, v h := by
    refine sum_bij (fun i _ => ((A+i : ℕ) : ZMod q)) (fun _ _ => mem_univ _) ?_ ?_ (by simp)
    · intro i hi j hj he
      rw [Nat.cast_add, Nat.cast_add, add_right_inj] at he
      exact (ZMod.val_natCast_of_lt (mem_range.mp hi)).symm.trans
        ((congrArg ZMod.val he).trans (ZMod.val_natCast_of_lt (mem_range.mp hj)))
    · intro h _
      refine ⟨(h-(A : ZMod q)).val, mem_range.mpr (ZMod.val_lt _), ?_⟩
      rw [Nat.cast_add, ZMod.natCast_zmod_val, add_comm, sub_add_cancel]
  have hperiod : ‖∑ i ∈ range q, f (A+i)‖ ≤ Real.sqrt (2*(q : ℝ)) *
      ((3*Real.sqrt (Real.sqrt (q : ℝ)))*(1+Real.log (q : ℝ))) := by
    simp only [f, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, hsum, Real.norm_eq_abs]
    rw [show (q : ℝ)*p = ((U-L : ℕ) : ℝ) by dsimp [p]; field_simp]
    simpa only [v, ← natCast_card_filter] using
      quadraticResidueInterval_complete_powerBound (δ : ZMod q) hLU hU
  have h := (periodic_sum_range_norm_le f hper hunit A N).trans
    (add_le_add_left (mul_le_mul_of_nonneg_left hperiod (Nat.cast_nonneg (N/q))) _)
  simp only [f, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, Real.norm_eq_abs] at h
  have hv (i : ℕ) : v ((A+i : ℕ) : ZMod q) =
      if ((A+i)^2+δ*(A+i)) % q ∈ Ico L U then 1 else 0 := by
    unfold v
    rw [← Nat.cast_pow, ← Nat.cast_mul, ← Nat.cast_add, ZMod.val_natCast]
  simpa only [hv, p] using h

private theorem sqrt_nat_power (x : ℝ) (hx : 0 ≤ x) (m : ℕ) :
    Real.sqrt (x^m) = (Real.sqrt x)^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, Real.sqrt_mul (pow_nonneg hx _), ih, pow_succ]

/-- Relative complete-period errors are summable along the powers of
each fixed base greater than one. -/
theorem summable_quadraticPeriod_relative (b : ℝ) (hb : 1 < b) :
    Summable (fun m : ℕ =>
      (Real.sqrt (2*b^m)*(3*Real.sqrt (Real.sqrt (b^m))*(1+Real.log (b^m)))) / b^m) := by
  let t := Real.sqrt (Real.sqrt b)
  have hb₀ : 0 < b := zero_lt_one.trans hb
  have ht₁ : 1 < t := by
    dsimp [t]
    exact (Real.lt_sqrt (by norm_num : (0 : ℝ) ≤ 1)).2 (by
      simpa using (Real.lt_sqrt (by norm_num : (0 : ℝ) ≤ 1)).2 (by simpa using hb))
  have ht : 0 < t := zero_lt_one.trans ht₁
  have hnorm : ‖t⁻¹‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr ht.le)]
    exact inv_lt_one_of_one_lt₀ ht₁
  have hpos : 0 < Real.sqrt b := Real.sqrt_pos.mpr hb₀
  have hS : Summable (fun m : ℕ => 3*Real.sqrt 2 *
      ((t⁻¹)^m + Real.log b * ((m : ℝ)*(t⁻¹)^m))) :=
    ((summable_geometric_of_norm_lt_one hnorm).add
      ((by simpa using (summable_pow_mul_geometric_of_norm_lt_one 1 hnorm) :
        Summable (fun m : ℕ => (m : ℝ)*(t⁻¹)^m)).mul_left (Real.log b))).mul_left _
  refine hS.congr ?_
  intro m
  rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), sqrt_nat_power b hb₀.le,
    sqrt_nat_power (Real.sqrt b) hpos.le, Real.log_pow]
  have ha : t^m*t^m = (Real.sqrt b)^m := by
    rw [← mul_pow, show t*t = Real.sqrt b from Real.mul_self_sqrt hpos.le]
  have hbb : (Real.sqrt b)^m*(Real.sqrt b)^m = b^m := by
    rw [← mul_pow, Real.mul_self_sqrt hb₀.le]
  change _ = Real.sqrt 2 * (Real.sqrt b)^m * (3*t^m*(1+(m : ℝ)*Real.log b)) / b^m
  rw [inv_pow, ← hbb, ← ha]
  field_simp

/-- Finite sums of powers no larger than a cutoff are bounded by a
constant multiple of the cutoff. -/
theorem sum_radixPowers_le_cutoff {b X : ℕ} (hb : 1 < b) (hX : 0 < X)
    (S : Finset ℕ) (hS : ∀ m ∈ S, b^m ≤ X) :
    (∑ m ∈ S, (b : ℝ)^m) ≤ (b : ℝ)/((b : ℝ)-1)*X := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  have hSrange : S ⊆ range (b.log X + 1) := by
    intro m hm
    exact mem_range.mpr (Nat.lt_succ_of_le
      ((Nat.le_log_iff_pow_le hb hX.ne').mpr (hS m hm)))
  have hpow : (b : ℝ)^(b.log X) ≤ X := by
    exact_mod_cast Nat.pow_log_le_self b hX.ne'
  refine (sum_le_sum_of_subset_of_nonneg hSrange (by intros; positivity)).trans ?_
  have hgeom := geom_sum_mul (b : ℝ) (b.log X+1)
  have hdiff : (0 : ℝ) < (b : ℝ)-1 := sub_pos.mpr hbR
  rw [mul_comm ((b : ℝ)/((b : ℝ)-1)), ← mul_div_assoc]
  apply (le_div_iff₀ hdiff).2
  rw [hgeom, pow_succ]
  nlinarith

/-- The summed discrepancy of all positions with modulus at most the
cutoff is linear. Each position may have its own input interval and residue test. -/
theorem quadraticResidueInterval_sum_small_le (b : ℕ) (hb : 1 < b) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (X δ : ℕ) (S : Finset ℕ) (A N L U : ℕ → ℕ),
      0 < X → (∀ m ∈ S, b^m ≤ X ∧ N m ≤ X ∧ L m ≤ U m ∧ U m ≤ b^m) →
      (∑ m ∈ S, |(∑ i ∈ range (N m),
        (if ((A m+i)^2+δ*(A m+i)) % b^m ∈ Ico (L m) (U m) then (1 : ℝ) else 0)) -
          (N m : ℝ)*(((U m-L m : ℕ) : ℝ)/(b : ℝ)^m)|) ≤ C*X := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  let F (m : ℕ) := (Real.sqrt (2*(b : ℝ)^m) *
    (3*Real.sqrt (Real.sqrt ((b : ℝ)^m))*(1+Real.log ((b : ℝ)^m))))/(b : ℝ)^m
  have hF : Summable F := summable_quadraticPeriod_relative b hbR
  have hF₀ (m : ℕ) : 0 ≤ F m := by
    have hpow : (1 : ℝ) ≤ (b : ℝ)^m := one_le_pow₀ hbR.le
    have hlog := Real.log_nonneg hpow
    dsimp [F]
    positivity
  let T := ∑' m, F m
  refine ⟨T + (b : ℝ)/((b : ℝ)-1), add_nonneg (tsum_nonneg hF₀)
    (div_nonneg (by positivity) (sub_nonneg.mpr hbR.le)), ?_⟩
  intro X δ S A N L U hX hS
  calc
    _ ≤ ∑ m ∈ S, ((X : ℝ)*F m + (b : ℝ)^m) := by
      apply sum_le_sum
      intro m hm
      obtain ⟨_, hNX, hLU, hU⟩ := hS m hm
      let q := b^m
      let : NeZero q := ⟨pow_ne_zero _ (by omega)⟩
      have hq : (0 : ℝ) < (q : ℝ) := by exact_mod_cast NeZero.pos q
      have hr := quadraticResidueInterval_range_powerBound (q := q) δ (A m) (N m) hLU hU
      have hc : ((N m/q : ℕ) : ℝ) ≤ X/q := (le_div_iff₀ hq).mpr (by
        exact_mod_cast (Nat.div_mul_le_self (N m) q).trans hNX)
      have hrem : (↑(N m%q) : ℝ) ≤ q := by
        exact_mod_cast (Nat.mod_lt (N m) (NeZero.pos q)).le
      calc
        _ ≤ ((N m/q : ℕ) : ℝ) * (Real.sqrt (2*(q : ℝ)) *
            ((3*Real.sqrt (Real.sqrt (q : ℝ)))*(1+Real.log (q : ℝ)))) + (N m%q : ℕ) := by
          simpa only [q, Nat.cast_pow] using hr
        _ ≤ ((X : ℝ)/q) * (Real.sqrt (2*(q : ℝ)) *
            ((3*Real.sqrt (Real.sqrt (q : ℝ)))*(1+Real.log (q : ℝ)))) + q := by
          have hlog : 0 ≤ Real.log (q : ℝ) := Real.log_nonneg (by exact_mod_cast NeZero.pos q)
          exact add_le_add (mul_le_mul_of_nonneg_right hc (by positivity)) hrem
        _ = _ := by
          simp only [F, q, Nat.cast_pow]
          ring
    _ = (X : ℝ)*(∑ m ∈ S, F m) + ∑ m ∈ S, (b : ℝ)^m := by
      rw [sum_add_distrib, ← mul_sum]
    _ ≤ _ := by
      rw [add_mul, mul_comm T]
      exact add_le_add (mul_le_mul_of_nonneg_left
        (Summable.sum_le_tsum S (fun m _ => hF₀ m) hF) (by positivity))
        (sum_radixPowers_le_cutoff hb hX S (fun m hm => (hS m hm).1))

/-- The square roots of radix powers below a cutoff have a square-root
bound uniformly over all finite subsets of exponents. -/
theorem sum_sqrt_radixPowers_le_cutoff {b W : ℕ} (hb : 1 < b) (hW : 0 < W)
    (S : Finset ℕ) (hS : ∀ m ∈ S, b^m ≤ W) :
    (∑ m ∈ S, Real.sqrt ((b : ℝ)^m)) ≤
      Real.sqrt b/(Real.sqrt b-1)*Real.sqrt W := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  let r := Real.sqrt (b : ℝ)
  have hr : 1 < r := (Real.lt_sqrt (by norm_num : (0 : ℝ) ≤ 1)).mpr (by simpa using hbR)
  have hSrange : S ⊆ range (b.log W + 1) := by
    intro m hm
    exact mem_range.mpr (Nat.lt_succ_of_le
      ((Nat.le_log_iff_pow_le hb hW.ne').mpr (hS m hm)))
  have hpow : r^(b.log W) ≤ Real.sqrt W := by
    rw [← sqrt_nat_power _ (Nat.cast_nonneg b)]
    exact Real.sqrt_le_sqrt (by exact_mod_cast Nat.pow_log_le_self b hW.ne')
  simp_rw [sqrt_nat_power _ (Nat.cast_nonneg b)]
  refine (sum_le_sum_of_subset_of_nonneg (f := fun m => r^m) hSrange (by intros; positivity)).trans ?_
  have hgeom := geom_sum_mul r (b.log W+1)
  rw [mul_comm (r/(r-1)), ← mul_div_assoc]
  apply (le_div_iff₀ (sub_pos.mpr hr)).2
  rw [hgeom, pow_succ]
  nlinarith

/-- A tail of reciprocal radix powers, scaled by the cutoff squared,
has a linear bound. -/
theorem sum_cutoff_sq_div_radixPowers_le {b X : ℕ} (hb : 1 < b) (hX : 0 < X)
    (S : Finset ℕ) (hS : ∀ m ∈ S, X < b^m) :
    (∑ m ∈ S, (X : ℝ)^2/(b : ℝ)^m) ≤ (X : ℝ)*(1-(b : ℝ)⁻¹)⁻¹ := by
  let t := b.log X+1
  let r := (b : ℝ)⁻¹
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  have hXr : (0 : ℝ) < X := by exact_mod_cast hX
  have hr0 : 0 ≤ r := by dsimp [r]; positivity
  have hr1 : r < 1 := inv_lt_one_of_one_lt₀ hbR
  have ht (m : ℕ) (hm : m ∈ S) : t ≤ m := by
    have hh : ¬m ≤ b.log X := fun hl =>
      (not_lt_of_ge ((Nat.le_log_iff_pow_le hb hX.ne').mp hl)) (hS m hm)
    dsimp [t]
    omega
  have hXt : (X : ℝ) ≤ (b : ℝ)^t := by
    exact_mod_cast (Nat.lt_pow_succ_log_self hb X).le
  let V := S.image (fun m => m-t)
  have hinj : Set.InjOn (fun m : ℕ => m-t) (S : Set ℕ) := by
    intro m hm n hn he
    change m-t = n-t at he
    have h₁ := ht m (mem_coe.mp hm)
    have h₂ := ht n (mem_coe.mp hn)
    omega
  have hpoint (m : ℕ) (hm : m ∈ S) : (X : ℝ)^2/(b : ℝ)^m ≤ (X : ℝ)*r^(m-t) := by
    have hf : (X : ℝ)/(b : ℝ)^t ≤ 1 := (div_le_one (by positivity)).mpr hXt
    calc
      _ = ((X : ℝ)*r^(m-t))*((X : ℝ)/(b : ℝ)^t) := by
        conv_lhs => rw [← Nat.sub_add_cancel (ht m hm), pow_add]
        dsimp [r]
        rw [inv_pow]
        ring
      _ ≤ _ := mul_le_of_le_one_right (by positivity) hf
  calc
    _ ≤ ∑ m ∈ S, (X : ℝ)*r^(m-t) := sum_le_sum hpoint
    _ = (X : ℝ)*∑ m ∈ V, r^m := by
      rw [mul_sum, sum_image hinj]
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_left _ hXr.le
      rw [← tsum_geometric_of_lt_one hr0 hr1]
      exact Summable.sum_le_tsum V (by intros; positivity)
        (summable_geometric_of_lt_one hr0 hr1)

end Normality
