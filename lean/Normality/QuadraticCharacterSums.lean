module

public import Mathlib.Analysis.Fourier.ZMod
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

@[expose] public section

namespace Normality

open Finset
open scoped ComplexConjugate

private theorem stdAddChar_sub {q : ℕ} [NeZero q] (x y : ZMod q) :
    ZMod.stdAddChar x * conj (ZMod.stdAddChar y) = ZMod.stdAddChar (x - y) := by
  rw [sub_eq_add_neg, AddChar.map_add_eq_mul]
  congr 1
  rw [ZMod.stdAddChar_apply, ZMod.stdAddChar_apply, AddChar.map_neg_eq_inv,
    Circle.coe_inv_eq_conj]

private theorem sum_stdAddChar_mul {q : ℕ} [NeZero q] (a : ZMod q) :
    (∑ x : ZMod q, ZMod.stdAddChar (a * x)) = if a = 0 then (q : ℂ) else 0 := by
  classical
  split_ifs with ha
  · simp [ha, ZMod.card, nsmul_eq_mul]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar q ha)

/-- Exact differencing identity for a complete quadratic character sum,
including composite moduli and an arbitrary linear coefficient. -/
theorem quadraticCharacterSum_mul_conj {q : ℕ} [NeZero q] (a c : ZMod q) :
    let S := ∑ x : ZMod q, ZMod.stdAddChar (a * x^2 + c*x)
    S * conj S = (q : ℂ) *
      ∑ d ∈ (univ : Finset (ZMod q)).filter (fun d => 2*a*d = 0),
        ZMod.stdAddChar (a*d^2 + c*d) := by
  classical
  let f (x : ZMod q) := a*x^2 + c*x
  change (∑ x, ZMod.stdAddChar (f x)) * conj (∑ x, ZMod.stdAddChar (f x)) = _
  rw [map_sum, sum_mul]
  simp_rw [mul_sum, stdAddChar_sub]
  rw [sum_comm]
  have hshift (y : ZMod q) :
      (∑ x : ZMod q, ZMod.stdAddChar (f x - f y)) =
        ∑ d : ZMod q, ZMod.stdAddChar (f (d + y) - f y) :=
    (Fintype.sum_equiv (Equiv.addRight y) _ _ (fun _ => rfl)).symm
  simp_rw [hshift]
  have he (y d : ZMod q) : f (d + y) - f y = a*d^2 + c*d + (2*a*d)*y := by
    dsimp [f]
    ring
  simp_rw [he, AddChar.map_add_eq_mul]
  rw [sum_comm]
  simp_rw [← mul_sum, sum_stdAddChar_mul]
  rw [sum_filter, mul_sum]
  apply sum_congr rfl
  intro d _
  split_ifs <;> simp [mul_comm]

/-- The squared norm is bounded by the modulus times the number of
solutions of the linear congruence exposed by differencing. -/
theorem quadraticCharacterSum_norm_sq_le {q : ℕ} [NeZero q] (a c : ZMod q) :
    ‖∑ x : ZMod q, ZMod.stdAddChar (a*x^2 + c*x)‖^2 ≤
      (q : ℝ) * ((univ : Finset (ZMod q)).filter (fun d => 2*a*d = 0)).card := by
  classical
  let S := ∑ x : ZMod q, ZMod.stdAddChar (a*x^2 + c*x)
  have h := congrArg norm (quadraticCharacterSum_mul_conj a c)
  change ‖S * conj S‖ = _ at h
  rw [norm_mul, Complex.norm_conj, ← pow_two, norm_mul, Complex.norm_natCast] at h
  change ‖S‖^2 ≤ _
  rw [h]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg q)
  refine (norm_sum_le _ _).trans_eq ?_
  simp [ZMod.stdAddChar_apply]

/-- The congruence left after differencing has at most one solution
per multiple of the additive order among canonical representatives. -/
theorem quadraticCharacterSum_norm_sq_le_gcd {q : ℕ} [NeZero q] (a : ℕ) (c : ZMod q) :
    ‖∑ x : ZMod q, ZMod.stdAddChar ((a : ZMod q)*x^2 + c*x)‖^2 ≤
      (q : ℝ) * q.gcd (2*a) := by
  classical
  let t : ZMod q := ((2*a : ℕ) : ZMod q)
  let ord := addOrderOf t
  have hq : 0 < q := NeZero.pos q
  have hg : 0 < q.gcd (2*a) := Nat.gcd_pos_of_pos_left _ hq
  have he : ord * q.gcd (2*a) = q := by
    dsimp [ord, t]
    rw [ZMod.addOrderOf_coe _ hq.ne', Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)]
  have ho : 0 < ord := by
    by_contra! h
    have : ord = 0 := by omega
    simp [this] at he
    omega
  let K := (univ : Finset (ZMod q)).filter (fun d => 2*(a : ZMod q)*d = 0)
  have hdiv (d : ZMod q) (hd : d ∈ K) : ord ∣ d.val := by
    apply addOrderOf_dvd_iff_nsmul_eq_zero.mpr
    have hz := (mem_filter.mp hd).2
    have hz' : t * d = 0 := by simpa [t, Nat.cast_mul] using hz
    rw [nsmul_eq_mul, ZMod.natCast_zmod_val, mul_comm]
    exact hz'
  have hcard : K.card ≤ q.gcd (2*a) := by
    rw [← card_range (q.gcd (2*a))]
    apply card_le_card_of_injOn (fun d : ZMod q => d.val / ord)
    · intro d _
      apply mem_range.mpr
      apply (Nat.div_lt_iff_lt_mul ho).2
      rw [Nat.mul_comm, he]
      exact ZMod.val_lt d
    · intro d hd y hy hdy
      apply ZMod.val_injective q
      have hd' := Nat.div_mul_cancel (hdiv d hd)
      have hy' := Nat.div_mul_cancel (hdiv y hy)
      change d.val / ord = y.val / ord at hdy
      rw [← hd', ← hy', hdy]
  exact (quadraticCharacterSum_norm_sq_le (a : ZMod q) c).trans
    (mul_le_mul_of_nonneg_left (show (K.card : ℝ) ≤ _ by exact_mod_cast hcard) (Nat.cast_nonneg q))

open scoped ZMod

/-- Fourier completion of a weighted quadratic character sum. An interval
of input residues can be imposed through its indicator as the weight. -/
theorem quadraticCharacterSum_weighted_eq_dft {q : ℕ} [NeZero q]
    (a c : ZMod q) (weight : ZMod q → ℂ) :
    (∑ x : ZMod q, weight x * ZMod.stdAddChar (a*x^2 + c*x)) =
      (q : ℂ)⁻¹ * ∑ h : ZMod q, 𝓕 weight h *
        ∑ x : ZMod q, ZMod.stdAddChar (a*x^2 + (c+h)*x) := by
  have hinv (x : ZMod q) : weight x =
      (q : ℂ)⁻¹ * ∑ h : ZMod q, ZMod.stdAddChar (h*x) * 𝓕 weight h := by
    simpa only [ZMod.invDFT_apply, smul_eq_mul] using
      (congrFun (ZMod.dft.symm_apply_apply weight) x).symm
  conv_lhs =>
    enter [2, x, 1]
    rw [hinv]
  simp_rw [mul_assoc, sum_mul, ← mul_sum]
  congr 1
  rw [sum_comm]
  apply sum_congr rfl
  intro h _
  rw [mul_sum]
  apply sum_congr rfl
  intro x _
  rw [mul_right_comm (ZMod.stdAddChar (h*x)), mul_comm (ZMod.stdAddChar (h*x)),
    ← AddChar.map_add_eq_mul]
  rw [mul_comm (ZMod.stdAddChar (a*x^2 + c*x + h*x))]
  congr 2
  ring

/-- Fourier completion bounds any weighted sum using the same quadratic
bound across all linear coefficients. -/
theorem quadraticCharacterSum_weighted_norm_le {q : ℕ} [NeZero q]
    (a : ℕ) (c : ZMod q) (weight : ZMod q → ℂ) :
    ‖∑ x : ZMod q, weight x * ZMod.stdAddChar ((a : ZMod q)*x^2 + c*x)‖ ≤
      (q : ℝ)⁻¹ * (∑ h : ZMod q, ‖𝓕 weight h‖) * Real.sqrt ((q : ℝ) * q.gcd (2*a)) := by
  rw [quadraticCharacterSum_weighted_eq_dft, norm_mul, norm_inv, Complex.norm_natCast,
    mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (norm_sum_le _ _).trans ?_
  rw [sum_mul]
  apply sum_le_sum
  intro h _
  rw [norm_mul]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  exact Real.le_sqrt_of_sq_le (quadraticCharacterSum_norm_sq_le_gcd a (c+h))

/-- On natural inputs the quadratic argument has period q as a residue,
regardless of the value of its linear coefficient. -/
theorem quadraticResidue_periodic {q : ℕ} (δ : ZMod q) :
    Function.Periodic (fun n : ℕ => (n : ZMod q)^2 + δ*(n : ZMod q)) q := by
  intro n
  simp

/-- For a bounded periodic centered test, complete periods contribute
their common sum and the incomplete period costs at most its length. -/
theorem periodic_sum_range_norm_le {E : Type*} [NormedAddCommGroup E]
    {q : ℕ} (f : ℕ → E) (hper : Function.Periodic f q) (hunit : ∀ n, ‖f n‖ ≤ 1)
    (A N : ℕ) :
    ‖∑ i ∈ range N, f (A+i)‖ ≤
      (N/q : ℕ) * ‖∑ i ∈ range q, f (A+i)‖ + (N%q : ℕ) := by
  let S := ∑ i ∈ range q, f (A+i)
  have hshift (m i : ℕ) : f (A+(m*q+i)) = f (A+i) := by
    rw [show A+(m*q+i) = A+i + m • q by change A+(m*q+i) = A+i+m*q; omega]
    exact (hper.nsmul m) (A+i)
  have hblocks (m : ℕ) : (∑ i ∈ range (m*q), f (A+i)) = m • S := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Nat.succ_mul, sum_range_add, ih, succ_nsmul]
      simp only [hshift, S]
  have hN : N/q*q+N%q = N := Nat.div_add_mod' N q
  conv_lhs => rw [← hN]
  rw [sum_range_add, hblocks]
  simp only [hshift]
  refine (norm_add_le _ _).trans (add_le_add norm_nsmul_le ?_)
  exact (norm_sum_le _ _).trans
    ((sum_le_sum (fun i _ => hunit (A+i))).trans_eq (by simp))

/-- The mean of a test on the output residues accounts for exactly the
zero frequency, even on an incomplete input interval. -/
theorem sum_residueTest_sub_mean_eq_dft {q : ℕ} [NeZero q]
    (t : ZMod q → ℂ) (P : ℕ → ZMod q) (A B : ℕ) :
    (∑ n ∈ Ico A B, t (P n)) - (q : ℂ)⁻¹ * 𝓕 t 0 * ((B-A : ℕ) : ℂ) =
      (q : ℂ)⁻¹ * ∑ h ∈ (univ : Finset (ZMod q)).erase 0,
        𝓕 t h * ∑ n ∈ Ico A B, ZMod.stdAddChar (h * P n) := by
  classical
  have hinv (x : ZMod q) : t x =
      (q : ℂ)⁻¹ * ∑ h : ZMod q, ZMod.stdAddChar (h*x) * 𝓕 t h := by
    simpa only [ZMod.invDFT_apply, smul_eq_mul] using
      (congrFun (ZMod.dft.symm_apply_apply t) x).symm
  have hs : (∑ n ∈ Ico A B, t (P n)) =
      (q : ℂ)⁻¹ * ∑ h : ZMod q, 𝓕 t h * ∑ n ∈ Ico A B, ZMod.stdAddChar (h * P n) := by
    simp_rw [hinv (P _), ← mul_sum]
    congr 1
    rw [sum_comm]
    simp_rw [mul_sum, mul_comm (𝓕 t _)]
  rw [hs, ← add_sum_erase _ _ (mem_univ (0 : ZMod q))]
  simp only [zero_mul, AddChar.map_zero_eq_one, sum_const, Nat.card_Ico, nsmul_eq_mul, mul_one]
  ring

/-- The distance from one to a radix character is bounded below in
terms of the shorter distance of its integer representative to zero. -/
theorem stdAddChar_sub_one_norm_ge {q : ℕ} [NeZero q] (h : ZMod q) :
    4 * (min (h.val : ℝ) ((q : ℝ)-h.val) / q) ≤ ‖ZMod.stdAddChar h - 1‖ := by
  let t : ℝ := (h.val : ℝ)/q
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  have ht₀ : 0 ≤ t := by dsimp [t]; positivity
  have ht₁ : t ≤ 1 := (div_le_one hq).mpr (by exact_mod_cast (ZMod.val_lt h).le)
  rw [ZMod.stdAddChar_apply, ZMod.toCircle_apply]
  have he : (2 * (Real.pi : ℂ) * Complex.I * (h.val : ℂ) / (q : ℂ)) =
      Complex.I * ((2*Real.pi*t : ℝ) : ℂ) := by
    dsimp [t]
    push_cast
    ring
  rw [he, Complex.norm_exp_I_mul_ofReal_sub_one, show 2*Real.pi*t/2 = Real.pi*t by ring]
  have hbound (r : ℝ) (hr₀ : 0 ≤ r) (hr₁ : r ≤ 1/2) :
      4*r ≤ ‖2 * Real.sin (Real.pi*r)‖ := by
    have h := Real.mul_le_sin (x := Real.pi*r) (by positivity)
      (by nlinarith [mul_le_mul_of_nonneg_left hr₁ Real.pi_pos.le])
    have h₁ : 2 / Real.pi * (Real.pi*r) = 2*r := by field_simp [Real.pi_ne_zero]
    rw [h₁] at h
    rw [Real.norm_eq_abs]
    exact (by linarith : 4*r ≤ 2*Real.sin (Real.pi*r)).trans (le_abs_self _)
  by_cases hh : (h.val : ℝ) ≤ (q : ℝ)-h.val
  · rw [min_eq_left hh]
    exact hbound t ht₀ ((div_le_iff₀ hq).2 (by linarith))
  · rw [min_eq_right (le_of_not_ge hh)]
    have hs : (↑q - (h.val : ℝ))/q = 1-t := by
      rw [sub_div, div_self hq.ne']
    rw [hs, ← Real.sin_pi_sub (Real.pi*t),
      show Real.pi-Real.pi*t = Real.pi*(1-t) by ring]
    exact hbound (1-t) (sub_nonneg.mpr ht₁) (by
      rw [← hs, div_le_iff₀ hq]
      linarith [le_of_not_ge hh])

/-- Geometric cancellation on any consecutive interval, before estimating
the distance of the step character from one. -/
theorem stdAddChar_interval_norm_mul_le {q : ℕ} [NeZero q]
    (h : ZMod q) {A B : ℕ} (hAB : A ≤ B) :
    ‖∑ i ∈ Ico A B, ZMod.stdAddChar ((i : ZMod q)*h)‖ *
      ‖ZMod.stdAddChar h - 1‖ ≤ 2 := by
  simp_rw [← nsmul_eq_mul, AddChar.map_nsmul_eq_pow]
  rw [← norm_mul, geom_sum_Ico_mul _ hAB]
  refine (norm_sub_le _ _).trans_eq ?_
  norm_num [ZMod.stdAddChar_apply]

/-- The output test for an interval of canonical residue representatives. -/
def residueIntervalTest {q : ℕ} (A B : ℕ) (x : ZMod q) : ℂ :=
  if x.val ∈ Ico A B then 1 else 0

/-- The discrete Fourier coefficient of the output test is the
geometric sum over the interval of representatives. -/
theorem residueIntervalTest_dft_eq {q : ℕ} [NeZero q]
    {A B : ℕ} (hB : B ≤ q) (h : ZMod q) :
    𝓕 (residueIntervalTest A B) h =
      ∑ i ∈ Ico A B, ZMod.stdAddChar ((i : ZMod q)*(-h)) := by
  rw [ZMod.dft_apply]
  simp only [smul_eq_mul, residueIntervalTest, mul_ite, mul_one, mul_zero, ← sum_filter]
  refine sum_bij (fun x _ => x.val) (fun x hx => (mem_filter.mp hx).2)
    (fun _ _ _ _ hxy => ZMod.val_injective q hxy) ?_ ?_
  · intro i hi
    have hval : (i : ZMod q).val = i :=
      ZMod.val_natCast_of_lt ((mem_Ico.mp hi).2.trans_le hB)
    exact ⟨(i : ZMod q), mem_filter.mpr ⟨mem_univ _, by simpa only [hval] using hi⟩, hval⟩
  · intro x _
    rw [ZMod.natCast_zmod_val, mul_neg]

/-- The zero Fourier coefficient is the number of residues in the interval. -/
theorem residueIntervalTest_dft_zero {q : ℕ} [NeZero q] {A B : ℕ} (hB : B ≤ q) :
    𝓕 (residueIntervalTest A B : ZMod q → ℂ) 0 = ((B-A : ℕ) : ℂ) := by
  rw [residueIntervalTest_dft_eq hB]
  simp [Nat.card_Ico, nsmul_eq_mul]

/-- Quantitative coefficient bound for the canonical residue interval,
with the denominator expressed using the reflected frequency. -/
theorem residueIntervalTest_dft_norm_mul_le {q : ℕ} [NeZero q]
    {A B : ℕ} (hAB : A ≤ B) (hB : B ≤ q) (h : ZMod q) :
    ‖𝓕 (residueIntervalTest A B) h‖ *
      (4 * (min ((-h).val : ℝ) ((q : ℝ)-(-h).val) / q)) ≤ 2 := by
  rw [residueIntervalTest_dft_eq hB]
  exact (mul_le_mul_of_nonneg_left (stdAddChar_sub_one_norm_ge (-h)) (norm_nonneg _)).trans
    (stdAddChar_interval_norm_mul_le (-h) hAB)

/-- Complete-period discrepancy expressed as a finite weighted sum of
the nonzero output modes. -/
theorem quadraticResidueTest_complete_discrepancy_le {q : ℕ} [NeZero q]
    (δ : ZMod q) (t : ZMod q → ℂ) :
    ‖(∑ x : ZMod q, t (x^2+δ*x)) - 𝓕 t 0‖ ≤
      (q : ℝ)⁻¹ * ∑ h ∈ (univ : Finset (ZMod q)).erase 0,
        ‖𝓕 t h‖ * Real.sqrt ((q : ℝ) * q.gcd (2*h.val)) := by
  classical
  have hinv (x : ZMod q) : t x =
      (q : ℂ)⁻¹ * ∑ h : ZMod q, ZMod.stdAddChar (h*x) * 𝓕 t h := by
    simpa only [ZMod.invDFT_apply, smul_eq_mul] using
      (congrFun (ZMod.dft.symm_apply_apply t) x).symm
  have hs : (∑ x : ZMod q, t (x^2+δ*x)) =
      (q : ℂ)⁻¹ * ∑ h : ZMod q, 𝓕 t h *
        ∑ x : ZMod q, ZMod.stdAddChar (h*x^2+(h*δ)*x) := by
    simp_rw [hinv (_^2+δ*_), ← mul_sum]
    congr 1
    rw [sum_comm]
    apply sum_congr rfl
    intro h _
    rw [mul_sum]
    apply sum_congr rfl
    intro x _
    rw [mul_comm (𝓕 t h), mul_add, mul_assoc]
  rw [hs, ← add_sum_erase _ _ (mem_univ (0 : ZMod q))]
  simp only [zero_mul, add_zero, AddChar.map_zero_eq_one, sum_const, card_univ, ZMod.card,
    nsmul_eq_mul, mul_one, mul_add]
  have hq : (q : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne q)
  rw [show (q : ℂ)⁻¹ * (𝓕 t 0 * (q : ℂ)) = 𝓕 t 0 by field_simp,
    add_sub_cancel_left, norm_mul, norm_inv, Complex.norm_natCast]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (norm_sum_le _ _).trans ?_
  apply sum_le_sum
  intro h _
  rw [norm_mul]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  have hh := Real.le_sqrt_of_sq_le (quadraticCharacterSum_norm_sq_le_gcd h.val (h*δ))
  simpa only [ZMod.natCast_zmod_val] using hh

/-- The discrepancy in the number of inputs whose quadratic output
residue lies in the given interval, over one complete period. -/
theorem quadraticResidueInterval_complete_discrepancy_le {q : ℕ} [NeZero q]
    (δ : ZMod q) {A B : ℕ} (hB : B ≤ q) :
    |(((univ : Finset (ZMod q)).filter
        (fun x => (x^2+δ*x).val ∈ Ico A B)).card : ℝ) - ((B-A : ℕ) : ℝ)| ≤
      (q : ℝ)⁻¹ * ∑ h ∈ (univ : Finset (ZMod q)).erase 0,
        ‖𝓕 (residueIntervalTest A B) h‖ * Real.sqrt ((q : ℝ) * q.gcd (2*h.val)) := by
  classical
  have h := quadraticResidueTest_complete_discrepancy_le δ (residueIntervalTest A B)
  rw [residueIntervalTest_dft_zero hB] at h
  simp only [residueIntervalTest, ← natCast_card_filter] at h
  simpa only [← Complex.ofReal_natCast, ← Complex.ofReal_sub, Complex.norm_real,
    Real.norm_eq_abs] using h

end Normality
