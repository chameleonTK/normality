module

public import Normality.PolynomialWeyl
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

@[expose] public section

namespace Normality

open Finset

private theorem phase_sum {α : Type*} (s : Finset α) (x : α → ℝ) :
    polynomialPhase (∑ i ∈ s, x i) = ∏ i ∈ s, polynomialPhase (x i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [polynomialPhase]
  | insert i s hs ih => rw [sum_insert hs, prod_insert hs, polynomialPhase_add, ih]

private theorem norm_one_add_phase (x : ℝ) :
    ‖(1 : ℂ)+polynomialPhase x‖ = 2*|Real.cos (Real.pi*x)| := by
  let y := Real.pi*x
  have he : (1 : ℂ)+polynomialPhase x =
      Complex.exp ((y : ℂ)*Complex.I)*(2*Complex.cos (y : ℂ)) := by
    rw [Complex.two_cos, mul_add, ← Complex.exp_add, ← Complex.exp_add]
    have h₀ : (y : ℂ)*Complex.I + (-(y : ℂ))*Complex.I = 0 := by ring
    have h₁ : (y : ℂ)*Complex.I + (y : ℂ)*Complex.I =
        Complex.I * ((2*Real.pi*x : ℝ) : ℂ) := by dsimp [y]; push_cast; ring
    rw [h₀, h₁, Complex.exp_zero, polynomialPhase, add_comm]
  have hnorm : ‖Complex.exp ((y : ℂ)*Complex.I)‖ = 1 := by
    simp [Complex.norm_exp, Complex.mul_re]
  rw [he, norm_mul, hnorm, one_mul, norm_mul, ← Complex.ofReal_cos, Complex.norm_real,
    Real.norm_eq_abs]
  norm_num [y]

/-- Averaging over independent digit choices factors into one
finite Fourier average for each digit. -/
theorem restrictedDigit_average_factor (A ℓ : ℕ) (c : Fin ℓ → ℝ) :
    (∑ v : Fin ℓ → Fin A, polynomialPhase (∑ j : Fin ℓ, c j*(v j : ℝ))) =
      ∏ j : Fin ℓ, ∑ u : Fin A, polynomialPhase (c j*(u : ℝ)) := by
  simp_rw [phase_sum]
  exact (Fintype.prod_sum (fun j (u : Fin A) => polynomialPhase (c j*(u : ℝ)))).symm

private theorem sum_range_double_phase (A : ℕ) (x : ℝ) :
    (∑ j ∈ range (2*A), polynomialPhase (x*(j : ℝ))) =
      (∑ j ∈ range A, polynomialPhase (x*(2*(j : ℝ))))*(1+polynomialPhase x) := by
  induction A with
  | zero => simp
  | succ A ih =>
    rw [show 2*(A+1) = 2*A+1+1 by omega, sum_range_succ, sum_range_succ, ih, sum_range_succ]
    have he : polynomialPhase (x*(((2*A+1 : ℕ)) : ℝ)) =
        polynomialPhase (x*(2*(A : ℝ)))*polynomialPhase x := by
      rw [← polynomialPhase_add]
      congr 1
      push_cast
      ring
    rw [he]
    push_cast
    ring

/-- Pairing consecutive digits gives the cosine factor for an even
digit alphabet. -/
theorem evenDigit_characterSum_bound (A : ℕ) (x : ℝ) :
    ‖∑ j : Fin (2*A), polynomialPhase (x*(j : ℝ))‖ ≤ (2*(A : ℝ))*|Real.cos (Real.pi*x)| := by
  rw [Fin.sum_univ_eq_sum_range (fun j : ℕ => polynomialPhase (x*(j : ℝ))) (2*A)]
  change ‖∑ j ∈ range (2*A), polynomialPhase (x*(j : ℝ))‖ ≤ _
  rw [sum_range_double_phase, norm_mul, norm_one_add_phase]
  have h : ‖∑ j ∈ range A, polynomialPhase (x*(2*(j : ℝ)))‖ ≤ (A : ℝ) := by
    exact (norm_sum_le _ _).trans_eq (by simp [norm_polynomialPhase])
  exact (mul_le_mul_of_nonneg_right h (by positivity)).trans_eq (by ring)

/-- The finite Fourier sum over restricted digits is bounded by the
product of the cosine factors used in R09's averaging argument. -/
theorem restrictedDigit_characterSum_cosine_bound (A ℓ : ℕ) (c : Fin ℓ → ℝ) :
    ‖∑ v : Fin ℓ → Fin (2*A), polynomialPhase (∑ j : Fin ℓ, c j*(v j : ℝ))‖ ≤
      (2*(A : ℝ))^ℓ * ∏ j : Fin ℓ, |Real.cos (Real.pi*c j)| := by
  rw [restrictedDigit_average_factor, norm_prod]
  refine (prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun j _ => evenDigit_characterSum_bound A (c j))).trans_eq ?_
  rw [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin]

private theorem sum_re {α : Type*} (S : Finset α) (g : α → ℂ) :
    (∑ j ∈ S, g j).re = ∑ j ∈ S, (g j).re := by
  exact map_sum Complex.reAddGroupHom g S

/-- Expanding a squared exponential sum over digit extensions reduces
the average to cosine products at each pair of frequencies. -/
theorem restrictedDigit_meanSquare_le {ι : Type*} (S : Finset ι) (f : ι → ℝ)
    (A ℓ : ℕ) (c : Fin ℓ → ℝ) (x : ℝ) :
    (∑ v : Fin ℓ → Fin (2*A), ‖∑ i ∈ S,
      polynomialPhase (f i*(x+∑ j : Fin ℓ, c j*(v j : ℝ)))‖^2) ≤
      ∑ i ∈ S, ∑ i' ∈ S, (2*(A : ℝ))^ℓ *
        ∏ j : Fin ℓ, |Real.cos (Real.pi*((f i-f i')*c j))| := by
  classical
  let y (v : Fin ℓ → Fin (2*A)) := x+∑ j : Fin ℓ, c j*(v j : ℝ)
  have hexpand (v : Fin ℓ → Fin (2*A)) :
      ‖∑ i ∈ S, polynomialPhase (f i*y v)‖^2 =
        ∑ i ∈ S, ∑ i' ∈ S, (polynomialPhase ((f i-f i')*y v)).re := by
    let z := ∑ i ∈ S, polynomialPhase (f i*y v)
    change ‖z‖^2 = _
    calc
      _ = (z*(starRingEnd ℂ) z).re := by rw [Complex.mul_conj, Complex.ofReal_re, Complex.sq_norm]
      _ = _ := by
        unfold z
        rw [map_sum, sum_mul]
        simp_rw [mul_sum, sum_re]
        apply sum_congr rfl
        intro i _
        apply sum_congr rfl
        intro i' _
        rw [polynomialPhase_mul_conj, ← sub_mul]
  change (∑ v, ‖∑ i ∈ S, polynomialPhase (f i*y v)‖^2) ≤ _
  simp_rw [hexpand]
  rw [sum_comm]
  apply sum_le_sum
  intro i _
  rw [sum_comm]
  apply sum_le_sum
  intro i' _
  let a := f i-f i'
  have hphase (v : Fin ℓ → Fin (2*A)) :
      polynomialPhase (a*y v) = polynomialPhase (a*x) *
        polynomialPhase (∑ j : Fin ℓ, (a*c j)*(v j : ℝ)) := by
    unfold y
    rw [mul_add, polynomialPhase_add, mul_sum]
    rw [show (∑ j : Fin ℓ, a * (c j * (v j : ℝ))) =
        ∑ j : Fin ℓ, (a*c j)*(v j : ℝ) by simp only [mul_assoc]]
  change (∑ v, (polynomialPhase (a*y v)).re) ≤ _
  rw [← sum_re]
  refine (Complex.re_le_norm _).trans ?_
  simp_rw [hphase]
  rw [← mul_sum, norm_mul, norm_polynomialPhase, one_mul]
  exact restrictedDigit_characterSum_cosine_bound A ℓ (fun j => a*c j)

/-- A bound on the sum of nonnegative errors forces at least half of
the choices to have error below the specified threshold. -/
theorem card_good_of_sum_le_half {α : Type*} (S : Finset α) (E : α → ℝ)
    {t : ℝ} (ht : 0 < t) (hn : ∀ i ∈ S, 0 ≤ E i)
    (hs : (∑ i ∈ S, E i) ≤ t*(S.card : ℝ)/2) :
    (S.card : ℝ)/2 ≤ ((S.filter (fun i => E i ≤ t)).card : ℝ) := by
  classical
  let bad := S.filter (fun i => ¬ E i ≤ t)
  have hbad : (t*(bad.card : ℝ)) ≤ ∑ i ∈ S, E i := by
    calc
      _ = ∑ _ ∈ bad, t := by simp [mul_comm]
      _ ≤ ∑ i ∈ bad, E i := sum_le_sum (fun i hi => (lt_of_not_ge (mem_filter.mp hi).2).le)
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun i hi _ => hn i hi)
  have hb : (bad.card : ℝ) ≤ (S.card : ℝ)/2 := by
    apply le_of_mul_le_mul_left _ ht
    linarith
  have he : ((S.filter (fun i => E i ≤ t)).card : ℝ) + (bad.card : ℝ) = S.card := by
    exact_mod_cast card_filter_add_card_filter_not (s := S) (p := fun i => E i ≤ t)
  linarith

/-- A phase bounded away from the endpoints of the unit interval
gives a cosine factor bounded strictly below one. -/
theorem abs_cos_pi_le_of_away_endpoints {δ x : ℝ}
    (hδ : 0 < δ) (h₁ : δ ≤ x) (h₂ : x ≤ 1-δ) :
    |Real.cos (Real.pi*x)| ≤ Real.cos (Real.pi*δ) ∧ Real.cos (Real.pi*δ) < 1 := by
  have hπ := Real.pi_pos
  have hlow : 0 ≤ Real.pi*δ := by positivity
  have hu₁ : Real.pi*x ≤ Real.pi := by
    nlinarith [mul_le_mul_of_nonneg_left h₂ hπ.le]
  have hu₂ : Real.pi-Real.pi*x ≤ Real.pi := by
    nlinarith [mul_nonneg hπ.le (hδ.le.trans h₁)]
  have ha : Real.cos (Real.pi*x) ≤ Real.cos (Real.pi*δ) :=
    Real.cos_le_cos_of_nonneg_of_le_pi hlow hu₁ (mul_le_mul_of_nonneg_left h₁ hπ.le)
  have hb : -Real.cos (Real.pi*x) ≤ Real.cos (Real.pi*δ) := by
    rw [← Real.cos_pi_sub]
    exact Real.cos_le_cos_of_nonneg_of_le_pi hlow hu₂
      (by nlinarith [mul_le_mul_of_nonneg_left h₂ hπ.le])
  refine ⟨abs_le.mpr ⟨by linarith, ha⟩, ?_⟩
  have hlt := Real.strictAntiOn_cos
    (show (0 : ℝ) ∈ Set.Icc 0 Real.pi from ⟨le_rfl, hπ.le⟩)
    (show Real.pi*δ ∈ Set.Icc 0 Real.pi from ⟨hlow, by
      nlinarith [mul_le_mul_of_nonneg_left h₁ hπ.le]⟩)
    (mul_pos hπ hδ)
  simpa only [Real.cos_zero] using hlt

/-- The number of phases away from the endpoints controls the entire
finite product even if all other cosine factors are bounded only by one. -/
theorem cosineProduct_le_pow_of_away_endpoints {ι : Type*} (S G : Finset ι)
    (hGS : G ⊆ S) (c : ι → ℝ) {δ : ℝ} (hδ : 0 < δ)
    (hG : ∀ j ∈ G, δ ≤ c j ∧ c j ≤ 1-δ) :
    (∏ j ∈ S, |Real.cos (Real.pi*c j)|) ≤ (Real.cos (Real.pi*δ))^G.card := by
  classical
  calc
    _ ≤ ∏ j ∈ G, |Real.cos (Real.pi*c j)| :=
      prod_le_prod_of_subset_of_le_one₀ hGS (by intros; positivity) (fun _ _ _ => Real.abs_cos_le_one _)
    _ ≤ ∏ _ ∈ G, Real.cos (Real.pi*δ) :=
      prod_le_prod₀ (fun _ _ => abs_nonneg _) (fun j hj =>
        (abs_cos_pi_le_of_away_endpoints hδ (hG j hj).1 (hG j hj).2).1)
    _ = _ := prod_const _

/-- A two-digit pair other than the all-zero pair and the all-maximal
pair places the phase a fixed distance from either endpoint. -/
theorem radix_phase_away_endpoints_of_good_pair {b k n : ℕ} (hb : 2 ≤ b)
    (hlo : 1 ≤ (n/b^k)%b^2) (hhi : (n/b^k)%b^2 < b^2-1) :
    1/(b : ℝ)^2 ≤ Int.fract ((n : ℝ)/(b : ℝ)^(k+2)) ∧
      Int.fract ((n : ℝ)/(b : ℝ)^(k+2)) ≤ 1-1/(b : ℝ)^2 := by
  let S := b^k
  let Q := b^2
  let r := n%(S*Q)
  have hS : 0 < S := pow_pos (by omega) _
  have hQ : 0 < Q := pow_pos (by omega) _
  have hSr : (0 : ℝ) < S := Nat.cast_pos.mpr hS
  have hQr : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hpair : r/S = (n/b^k)%b^2 := Nat.mod_mul_right_div_self n S Q
  have hr₁ : S ≤ r := by
    have h := (Nat.le_div_iff_mul_le hS).mp (hpair.symm ▸ hlo)
    simpa only [one_mul] using h
  have hr₂ : r < (Q-1)*S := (Nat.div_lt_iff_lt_mul hS).mp (hpair.symm ▸ hhi)
  have hfract : Int.fract ((n : ℝ)/(b : ℝ)^(k+2)) = (r : ℝ)/((S : ℝ)*Q) := by
    rw [← Nat.cast_pow, Int.fract_div_natCast_eq_div_natCast_mod]
    simp only [r, S, Q, pow_add, Nat.cast_mul]
  have he : ((Q-1 : ℕ) : ℝ) = (Q : ℝ)-1 := by simp [Nat.cast_sub (show 1 ≤ Q from hQ)]
  have hr : (r : ℝ) ≤ ((Q : ℝ)-1)*S := by
    rw [← he]
    exact_mod_cast hr₂.le
  rw [hfract, show (b : ℝ)^2 = (Q : ℝ) by simp [Q], div_mul_eq_div_div]
  constructor
  · apply (div_le_div_iff_of_pos_right hQr).mpr
    exact (le_div_iff₀ hSr).mpr (by simpa using (show (S : ℝ) ≤ r by exact_mod_cast hr₁))
  · rw [show (1 : ℝ)-1/(Q : ℝ) = ((Q : ℝ)-1)/Q by field_simp]
    apply (div_le_div_iff_of_pos_right hQr).mpr
    exact (div_le_iff₀ hSr).mpr hr

private theorem abs_cos_fract (x : ℝ) :
    |Real.cos (Real.pi*x)| = |Real.cos (Real.pi*Int.fract x)| := by
  have he : Real.pi*x = Real.pi*Int.fract x + (⌊x⌋ : ℝ)*Real.pi := by
    rw [Int.fract]
    ring
  rw [he, Real.cos_add_int_mul_pi, abs_mul, abs_zpow]
  simp

/-- The finite cosine product decays by a fixed factor for each
adjacent pair that is neither all zero nor all maximal. -/
theorem radix_cosineProduct_le_pow_of_good_pairs {b n : ℕ} (hb : 2 ≤ b)
    (S : Finset ℕ) :
    let G := S.filter (fun k => 1 ≤ (n/b^k)%b^2 ∧ (n/b^k)%b^2 < b^2-1)
    (∏ k ∈ S, |Real.cos (Real.pi*((n : ℝ)/(b : ℝ)^(k+2)))|) ≤
      (Real.cos (Real.pi*(1/(b : ℝ)^2)))^G.card := by
  let G := S.filter (fun k => 1 ≤ (n/b^k)%b^2 ∧ (n/b^k)%b^2 < b^2-1)
  have hbR : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  rw [show (∏ k ∈ S, |Real.cos (Real.pi*((n : ℝ)/(b : ℝ)^(k+2)))|) =
      ∏ k ∈ S, |Real.cos (Real.pi*Int.fract ((n : ℝ)/(b : ℝ)^(k+2)))| from
    prod_congr rfl (fun k _ => abs_cos_fract _)]
  exact cosineProduct_le_pow_of_away_endpoints S G (filter_subset _ _)
    (fun k => Int.fract ((n : ℝ)/(b : ℝ)^(k+2))) (by positivity)
    (fun k hk => radix_phase_away_endpoints_of_good_pair hb
      (mem_filter.mp hk).2.1 (mem_filter.mp hk).2.2)

end Normality
