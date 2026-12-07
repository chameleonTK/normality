module

public import Normality.PolynomialDifferences
public import Normality.VanDerCorput
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Algebra.Ring.GeomSum

@[expose] public section

namespace Normality

open Polynomial Finset Filter
open scoped ComplexConjugate

/-- The unit complex exponential with period one. -/
noncomputable def polynomialPhase (x : ℝ) : ℂ :=
  Complex.exp (Complex.I * ((2*Real.pi*x : ℝ) : ℂ))

theorem polynomialPhase_add (x y : ℝ) :
    polynomialPhase (x+y) = polynomialPhase x * polynomialPhase y := by
  unfold polynomialPhase
  rw [← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem norm_polynomialPhase (x : ℝ) : ‖polynomialPhase x‖ = 1 := by
  simp [polynomialPhase, Complex.norm_exp, Complex.mul_re]

theorem polynomialPhase_mul_conj (x y : ℝ) :
    polynomialPhase x * conj (polynomialPhase y) = polynomialPhase (x-y) := by
  rw [sub_eq_add_neg, polynomialPhase_add]
  congr 1
  unfold polynomialPhase
  rw [← Complex.exp_conj]
  congr 1
  simp [map_ofNat]

private theorem prefixCorrelation_phase (P : Polynomial ℝ) (N j : ℕ) :
    prefixCorrelation (fun n => polynomialPhase (P.eval (n : ℝ))) N j =
      ∑ n ∈ range (N-j), polynomialPhase ((polynomialDifference P j).eval (n : ℝ)) := by
  unfold prefixCorrelation
  apply sum_congr rfl
  intro n _
  rw [polynomialPhase_mul_conj, polynomialDifference_eval, Nat.cast_add]

/-- A one-step finite Weyl estimate. Small positive lags use the unit
bound and all other lags use the supplied overlap estimate. -/
theorem polynomialWeyl_step (P : Polynomial ℝ) {M N H B : ℕ}
    (hN : N ≤ M) (hH : 0 < H) (hHM : H ≤ M) {e : ℝ} (he : 0 ≤ e)
    (hlags : ∀ j : ℕ, 0 < j → B ≤ j → j < H →
      ‖∑ n ∈ range (N-j), polynomialPhase ((polynomialDifference P j).eval (n : ℝ))‖ ≤ e*M) :
    ‖∑ n ∈ range N, polynomialPhase (P.eval (n : ℝ))‖^2 ≤
      (M : ℝ)^2*(2/(H : ℝ)+4*(B : ℝ)/H+4*e) := by
  let z (n : ℕ) := polynomialPhase (P.eval (n : ℝ))
  have h0 : (0 : ℝ) < H := Nat.cast_pos.mpr hH
  have hcb (j : ℕ) : ‖prefixCorrelation z N j‖ ≤ (M : ℝ) := by
    rw [prefixCorrelation_phase]
    refine (norm_sum_le _ _).trans ?_
    simp only [norm_polynomialPhase, sum_const, card_range, nsmul_eq_mul, mul_one]
    exact_mod_cast (Nat.sub_le N j).trans hN
  have hs : (∑ r ∈ range (H-1), (1-((r+1 : ℕ) : ℝ)/H)*‖prefixCorrelation z N (r+1)‖) ≤
      (B : ℝ)*M + H*(e*M) := by
    calc
      _ ≤ ∑ r ∈ range (H-1), ((if r+1 < B then (M : ℝ) else 0)+e*M) := by
        apply sum_le_sum
        intro r hr
        have hrH : r+1 < H := by have := mem_range.mp hr; omega
        have hw : 1-((r+1 : ℕ) : ℝ)/H ≤ 1 := by
          exact sub_le_self _ (by positivity)
        have hh := mul_le_of_le_one_left (norm_nonneg (prefixCorrelation z N (r+1))) hw
        split_ifs with hb
        · exact hh.trans ((hcb _).trans (le_add_of_nonneg_right (by positivity)))
        · have hh' := hlags (r+1) (by omega) (le_of_not_gt hb) hrH
          rw [← prefixCorrelation_phase] at hh'
          simpa only [zero_add] using hh.trans hh'
      _ ≤ _ := by
        rw [sum_add_distrib, ← sum_filter]
        simp only [sum_const, card_range, nsmul_eq_mul]
        apply add_le_add
        · apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact_mod_cast (card_le_card (show (range (H-1)).filter (fun r : ℕ => r+1 < B) ⊆ range B from
            fun r hr => mem_range.mpr (by have := (mem_filter.mp hr).2; omega))).trans_eq (card_range B)
        · exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.sub_le H 1) (by positivity)
  have hv := vanDerCorput z N H hH
  simp only [z, norm_polynomialPhase, one_pow, sum_const, card_range, nsmul_eq_mul, mul_one] at hv
  refine hv.trans ?_
  have hpos : 0 ≤ (N : ℝ)+2*((B : ℝ)*M + H*(e*M)) := by positivity
  have hNat : N+H-1 ≤ 2*M := by omega
  have hf : (((N+H-1 : ℕ) : ℝ)/H) ≤ (2*(M : ℝ))/H :=
    div_le_div_of_nonneg_right (by exact_mod_cast hNat) h0.le
  have hNM : (N : ℝ) ≤ M := by exact_mod_cast hN
  exact (mul_le_mul (by exact hf)
    (add_le_add (le_refl (N : ℝ)) (mul_le_mul_of_nonneg_left hs (by norm_num)))
    (by
      apply add_nonneg (Nat.cast_nonneg _)
      apply mul_nonneg (by norm_num)
      apply sum_nonneg
      intro r hr
      have hrH : r+1 ≤ H := by have := mem_range.mp hr; omega
      exact mul_nonneg (sub_nonneg.mpr ((div_le_one h0).2 (by exact_mod_cast hrH))) (norm_nonneg _))
    (by positivity)).trans (by
      calc
        _ ≤ (2*(M : ℝ)/H)*((M : ℝ)+2*((B : ℝ)*M + H*(e*M))) :=
          mul_le_mul_of_nonneg_left (add_le_add_left hNM _) (by positivity)
        _ = _ := by field_simp; ring)

/-- An affine phase with small nonzero slope has a geometric-sum bound
uniform in the interval length. -/
theorem polynomialWeyl_linear (P : Polynomial ℝ) (hdeg : P.natDegree = 1)
    (N : ℕ) (hsmall : |P.leadingCoeff| ≤ 1/2) :
    ‖∑ n ∈ range N, polynomialPhase (P.eval (n : ℝ))‖ ≤ (2*|P.leadingCoeff|)⁻¹ := by
  let a := P.leadingCoeff
  let c := P.coeff 0
  let v := polynomialPhase a
  have hP : ∀ x : ℝ, P.eval x = a*x+c := by
    intro x
    have h := congrArg (fun Q : Polynomial ℝ => Q.eval x)
      (eq_X_add_C_of_natDegree_le_one (show P.natDegree ≤ 1 by omega))
    simpa [a, c, leadingCoeff, hdeg] using h
  have ha : a ≠ 0 := leadingCoeff_ne_zero.mpr (by
    intro h
    simp [h] at hdeg)
  have hp (n : ℕ) : polynomialPhase (a*(n : ℝ)) = v^n := by
    induction n with
    | zero => simp [polynomialPhase]
    | succ n ih =>
      rw [Nat.cast_succ, mul_add, mul_one, polynomialPhase_add, ih, pow_succ]
  simp_rw [hP, polynomialPhase_add, hp, ← sum_mul, norm_mul, norm_polynomialPhase, mul_one]
  have habs : 0 < |a| := abs_pos.mpr ha
  have hv : 4*|a| ≤ ‖v-1‖ := by
    have hSin : 2*|a| ≤ Real.sin (Real.pi*|a|) := by
      have h := Real.mul_le_sin (x := Real.pi*|a|) (by positivity)
        (by nlinarith [mul_le_mul_of_nonneg_left hsmall Real.pi_pos.le])
      rw [show 2/Real.pi*(Real.pi*|a|) = 2*|a| by field_simp [Real.pi_ne_zero]] at h
      exact h
    rw [show v = Complex.exp (Complex.I * ((2*Real.pi*a : ℝ) : ℂ)) from rfl,
      Complex.norm_exp_I_mul_ofReal_sub_one, show 2*Real.pi*a/2 = Real.pi*a by ring,
      Real.norm_eq_abs]
    by_cases ha0 : 0 ≤ a
    · rw [abs_of_nonneg ha0] at hSin ⊢
      exact (by linarith : 4*a ≤ 2*Real.sin (Real.pi*a)).trans (le_abs_self _)
    · have hneg : |a| = -a := abs_of_neg (lt_of_not_ge ha0)
      rw [hneg, mul_neg, mul_neg, Real.sin_neg] at hSin
      exact (by rw [hneg]; linarith : 4*|a| ≤ -(2*Real.sin (Real.pi*a))).trans (neg_le_abs _)
  have hgeom : ‖∑ n ∈ range N, v^n‖*‖v-1‖ ≤ 2 := by
    rw [← norm_mul, geom_sum_mul]
    refine (norm_sub_le _ _).trans_eq ?_
    norm_num [norm_pow, v, norm_polynomialPhase]
  have hc := (mul_le_mul_of_nonneg_left hv (norm_nonneg (∑ n ∈ range N, v^n))).trans hgeom
  rw [inv_eq_one_div]
  apply (le_div_iff₀ (by positivity : 0 < 2*|a|)).2
  linarith

/-- Iterating the one-step bound takes one square root for each
degree drop. The initial value is the affine geometric-sum bound. -/
noncomputable def polynomialWeylError (H B : ℕ) (e : ℝ) : ℕ → ℝ
  | 0 => e
  | d+1 => Real.sqrt (2/(H : ℝ)+4*(B : ℝ)/H+4*polynomialWeylError H B e d)

private theorem polynomialWeylError_nonneg (H B : ℕ) {e : ℝ} (he : 0 ≤ e) (d : ℕ) :
    0 ≤ polynomialWeylError H B e d := by
  cases d with
  | zero => exact he
  | succ d => exact Real.sqrt_nonneg _

/-- Repeated differencing controls a polynomial phase on every prefix
up to M. The hypotheses track the smallest and largest possible
affine slope after discarding lags below B. -/
theorem polynomialWeyl_iterate (d : ℕ) (P : Polynomial ℝ) {M N H B : ℕ}
    (hN : N ≤ M) (hH : 0 < H) (hHM : H ≤ M) (hB : 0 < B)
    (hd : P.natDegree = d+1) {e : ℝ} (he : 0 ≤ e)
    (hlo : (2*((d+1).factorial : ℝ)*(B : ℝ)^d*|P.leadingCoeff|)⁻¹ ≤ e*M)
    (hhi : ((d+1).factorial : ℝ)*(H : ℝ)^d*|P.leadingCoeff| ≤ 1/2) :
    ‖∑ n ∈ range N, polynomialPhase (P.eval (n : ℝ))‖ ≤
      (M : ℝ)*polynomialWeylError H B e d := by
  induction d generalizing P N with
  | zero =>
    have hn : |P.leadingCoeff| ≤ 1/2 := by simpa using hhi
    exact (polynomialWeyl_linear P hd N hn).trans (by
      simpa [polynomialWeylError, mul_comm] using hlo)
  | succ d ih =>
    let F := polynomialWeylError H B e d
    have hF : 0 ≤ F := polynomialWeylError_nonneg H B he d
    have hbound := polynomialWeyl_step P hN hH hHM hF (B := B) (by
      intro j hj hjB hjH
      have hjr : (0 : ℝ) < j := Nat.cast_pos.mpr hj
      have hHR : (0 : ℝ) ≤ H := Nat.cast_nonneg _
      have hBR : (0 : ℝ) < B := Nat.cast_pos.mpr hB
      have hlead : 0 < |P.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr (by
        intro h
        simp [h] at hd))
      obtain ⟨hD, hLC⟩ := polynomialDifference_degree_coeff P (j : ℝ)
        (by omega) hjr.ne'
      rw [hd] at hD hLC
      have heq : |(polynomialDifference P (j : ℝ)).leadingCoeff| =
          (↑(d+1+1) : ℝ)*j*|P.leadingCoeff| := by
        simp only [hLC, abs_mul, abs_of_nonneg (Nat.cast_nonneg (α := ℝ) j),
          abs_of_nonneg (Nat.cast_nonneg (α := ℝ) (d+1+1))]
      have hBase (X : ℕ) : (↑(d+1).factorial : ℝ)*(X : ℝ)^d*
          ((↑(d+1+1) : ℝ)*X*|P.leadingCoeff|) =
          (↑(d+1+1).factorial : ℝ)*(X : ℝ)^(d+1)*|P.leadingCoeff| := by
        rw [Nat.factorial_succ (d+1), Nat.cast_mul, pow_succ]
        ring
      have hFj : ‖∑ n ∈ range (N-j), polynomialPhase ((polynomialDifference P (j : ℝ)).eval (n : ℝ))‖ ≤
            (M : ℝ)*F := by
        apply ih (polynomialDifference P (j : ℝ)) ((Nat.sub_le N j).trans hN) (by omega)
        · apply le_trans _ hlo
          apply inv_anti₀ (by positivity)
          rw [heq]
          have heqB := hBase B
          have hbJ : (B : ℝ) ≤ j := by exact_mod_cast hjB
          calc
            _ = 2*((↑(d+1).factorial : ℝ)*(B : ℝ)^d*
                ((↑(d+1+1) : ℝ)*B*|P.leadingCoeff|)) := by rw [heqB]; ring
            _ ≤ _ := by
              have hm := mul_le_mul_of_nonneg_right
                (mul_le_mul_of_nonneg_left hbJ (Nat.cast_nonneg (α := ℝ) (d+1+1))) hlead.le
              simpa only [mul_assoc] using
                mul_le_mul_of_nonneg_left hm (show 0 ≤ 2*((↑(d+1).factorial : ℝ)*(B : ℝ)^d) by positivity)
        · apply le_trans _ hhi
          rw [heq, ← hBase H]
          have hjH' : (j : ℝ) ≤ H := by exact_mod_cast hjH.le
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          apply mul_le_mul_of_nonneg_right _ hlead.le
          exact mul_le_mul_of_nonneg_left hjH' (by positivity)
      simpa only [mul_comm (M : ℝ) F] using hFj)
    change _ ≤ (M : ℝ)*Real.sqrt (2/(H : ℝ)+4*(B : ℝ)/H+4*F)
    rw [← Real.sqrt_sq (show 0 ≤ (M : ℝ) by positivity), ← Real.sqrt_mul (sq_nonneg _)]
    exact Real.le_sqrt_of_sq_le hbound

private noncomputable def uniformWeylError : ℕ → ℝ → ℝ
  | 0 => id
  | d+1 => fun t => Real.sqrt (t+4*uniformWeylError d t)

private theorem uniformWeylError_continuous (d : ℕ) : Continuous (uniformWeylError d) := by
  induction d with
  | zero => exact continuous_id
  | succ d ih => exact (continuous_id.add (continuous_const.mul ih)).sqrt

private theorem uniformWeylError_zero (d : ℕ) : uniformWeylError d 0 = 0 := by
  induction d with
  | zero => rfl
  | succ d ih => simp [uniformWeylError, ih]

private theorem polynomialWeylError_le_uniform (H B : ℕ) {t : ℝ}
    (ht : 2/(H : ℝ)+4*(B : ℝ)/H ≤ t) (d : ℕ) :
    polynomialWeylError H B t d ≤ uniformWeylError d t := by
  induction d with
  | zero => exact le_rfl
  | succ d ih =>
    exact Real.sqrt_le_sqrt (by linarith)

/-- A uniform estimate for polynomial phases on every prefix up to M.
The scale H is the degree-th root of the denominator up to a bounded
factor. H must be large and small compared with M. -/
theorem polynomialWeyl_uniform_scale (P : Polynomial ℝ) (d : ℕ)
    (hd : P.natDegree = d+1) (C ε : ℝ) (hε : 0 < ε) :
    ∃ t : ℝ, 0 < t ∧
      ∀ (M N H B : ℕ) (q : ℝ), N ≤ M → 0 < H → H ≤ M → 0 < B →
        2/(H : ℝ)+4*(B : ℝ)/H ≤ t →
        (H : ℝ)^(d+1) ≤ q → q ≤ C*(H : ℝ)^(d+1) →
        (↑(d+1).factorial : ℝ)*|P.leadingCoeff|/(H : ℝ) ≤ 1/2 →
        C*(H : ℝ)^(d+1) ≤ t*M*(2*(↑(d+1).factorial : ℝ)*(B : ℝ)^d*|P.leadingCoeff|) →
        ‖∑ n ∈ range N, polynomialPhase (P.eval (n : ℝ)/q)‖ ≤ ε*M := by
  have hc := (uniformWeylError_continuous d).continuousAt (x := (0 : ℝ))
  rw [Metric.continuousAt_iff] at hc
  obtain ⟨u, hu, hmod⟩ := hc ε hε
  let t := u/2
  have ht : 0 < t := by dsimp [t]; positivity
  have hte : uniformWeylError d t < ε := by
    have h := hmod (show dist t 0 < u by rw [Real.dist_eq, sub_zero, abs_of_pos ht]; dsimp [t]; linarith)
    rw [uniformWeylError_zero, Real.dist_eq, sub_zero] at h
    exact (le_abs_self _).trans_lt h
  refine ⟨t, ht, ?_⟩
  intro M N H B q hN hH hHM hB herr hq₁ hq₂ hu₁ hl₁
  have hq : 0 < q := (pow_pos (Nat.cast_pos.mpr hH) _).trans_le hq₁
  let Q := Polynomial.C q⁻¹ * P
  have hQd : Q.natDegree = d+1 := by
    dsimp [Q]
    rwa [natDegree_C_mul (inv_ne_zero hq.ne')]
  have hQa : |Q.leadingCoeff| = |P.leadingCoeff|/q := by
    dsimp [Q]
    rw [leadingCoeff_mul, leadingCoeff_C, abs_mul, abs_of_nonneg (inv_nonneg.mpr hq.le), div_eq_mul_inv,
      mul_comm]
  have hlead : 0 < |P.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr (by
    intro h
    simp [h] at hd))
  have hlow : (2*(↑(d+1).factorial : ℝ)*(B : ℝ)^d*|Q.leadingCoeff|)⁻¹ ≤ t*M := by
    rw [hQa]
    have he : 0 < 2*(↑(d+1).factorial : ℝ)*(B : ℝ)^d*|P.leadingCoeff| := by positivity
    rw [← mul_div_assoc,
      show ((2*(↑(d+1).factorial : ℝ)*(B : ℝ)^d*|P.leadingCoeff|)/q)⁻¹ =
        q/(2*(↑(d+1).factorial : ℝ)*(B : ℝ)^d*|P.leadingCoeff|) by rw [inv_div]]
    exact (div_le_iff₀ he).mpr (hq₂.trans hl₁)
  have hhigh : (↑(d+1).factorial : ℝ)*(H : ℝ)^d*|Q.leadingCoeff| ≤ 1/2 := by
    rw [hQa, ← mul_div_assoc]
    refine (div_le_div_of_nonneg_left (by positivity) (by positivity) hq₁).trans ?_
    rw [pow_succ]
    convert hu₁ using 1
    field_simp
  have hh := polynomialWeyl_iterate d Q hN hH hHM hB hQd ht.le hlow hhigh
  have heval (n : ℕ) : Q.eval (n : ℝ) = P.eval (n : ℝ) / q := by
    simp [Q, div_eq_mul_inv, mul_comm]
  simp only [heval] at hh
  apply hh.trans
  rw [mul_comm ε]
  exact mul_le_mul_of_nonneg_left ((polynomialWeylError_le_uniform H B herr d).trans hte.le)
    (Nat.cast_nonneg _)

/-- Choose the lag scale directly from the radix exponent. For each
positive error tolerance, only a fixed lower scale and a fixed
upper proportion of the input cutoff are required. -/
theorem polynomialWeyl_uniform_radix (P : Polynomial ℝ) (d b : ℕ)
    (hd : P.natDegree = d+1) (hb : 1 < b) {ε : ℝ} (hε : 0 < ε) :
    ∃ L η : ℝ, 0 < L ∧ 0 < η ∧ ∀ M N m : ℕ, N ≤ M →
      L ≤ (b : ℝ)^(m/(d+1)) →
      (b : ℝ)^(m/(d+1)) ≤ η*M →
      ‖∑ n ∈ range N, polynomialPhase (P.eval (n : ℝ)/(b : ℝ)^m)‖ ≤ ε*M := by
  let C := (b : ℝ)^(d+1)
  let F := (↑(d+1).factorial : ℝ)*|P.leadingCoeff|
  have hlead : 0 < |P.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr (by
    intro h
    simp [h] at hd))
  have hF : 0 < F := by dsimp [F]; positivity
  have hC : 0 < C := by dsimp [C]; positivity
  obtain ⟨t, ht, happly⟩ := polynomialWeyl_uniform_scale P d hd C ε hε
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  obtain ⟨j, hj⟩ := ((tendsto_pow_atTop_atTop_of_one_lt hbR).eventually
    (eventually_gt_atTop (8/t))).exists
  let K := (b : ℝ)^j
  have hK : 0 < K := by dsimp [K]; positivity
  let L := max (4/t) (max K (2*F))
  let η := min 1 (t*(2*F)/(C*K^d))
  have hη : 0 < η := lt_min zero_lt_one (by positivity)
  refine ⟨L, η, (by dsimp [L]; exact (div_pos (by norm_num) ht).trans_le (le_max_left _ _)),
    hη, ?_⟩
  intro M N m hN hL hHη
  let l := m/(d+1)
  let H := b^l
  let B := b^(l-j)
  let q := (b : ℝ)^m
  have hH : 0 < H := by dsimp [H]; positivity
  have hB : 0 < B := by dsimp [B]; positivity
  have hHR : (0 : ℝ) < H := Nat.cast_pos.mpr hH
  have hBR : (0 : ℝ) < B := Nat.cast_pos.mpr hB
  have hL' : L ≤ (H : ℝ) := by simpa only [H, l, Nat.cast_pow] using hL
  have hlarge : (H : ℝ) ≤ η*M := by simpa only [H, l, Nat.cast_pow] using hHη
  have hHM : H ≤ M := by
    exact_mod_cast hlarge.trans (mul_le_of_le_one_left (Nat.cast_nonneg M) (min_le_left _ _))
  have hjl : j ≤ l := (pow_le_pow_iff_right₀ hbR).mp (by
    simpa only [K, H, Nat.cast_pow] using (le_max_left K (2*F)).trans
      ((le_max_right (4/t) (max K (2*F))).trans hL'))
  have hScale : (H : ℝ) = K*(B : ℝ) := by
    dsimp [H, B, K]
    rw [Nat.cast_pow, Nat.cast_pow, ← pow_add, Nat.add_sub_of_le hjl]
  have hQ₁ : (H : ℝ)^(d+1) ≤ q := by
    rw [show (H : ℝ) = (b : ℝ)^l by simp [H], ← pow_mul]
    exact (pow_le_pow_iff_right₀ hbR).mpr (Nat.div_mul_le_self _ _)
  have hQ₂ : q ≤ C*(H : ℝ)^(d+1) := by
    rw [show (H : ℝ) = (b : ℝ)^l by simp [H], ← pow_mul, show C = (b : ℝ)^(d+1) from rfl, ← pow_add]
    apply (pow_le_pow_iff_right₀ hbR).mpr
    have hm := Nat.div_add_mod m (d+1)
    rw [Nat.mul_comm (d+1) (m/(d+1))] at hm
    have hr := Nat.mod_lt m (by omega : 0 < d+1)
    dsimp [l]
    omega
  have hhalf₁ : 2/(H : ℝ) ≤ t/2 := by
    have hFour : 4/t ≤ (H : ℝ) := (le_max_left _ _).trans hL'
    have hh := (div_le_iff₀ ht).mp hFour
    apply (div_le_iff₀ hHR).mpr
    linarith
  have hhalf₂ : 4*(B : ℝ)/H ≤ t/2 := by
    have hh := (div_lt_iff₀ ht).mp (show 8/t < K from hj)
    rw [hScale, mul_div_mul_right _ _ hBR.ne']
    apply (div_le_iff₀ hK).mpr
    linarith
  have hup : F/(H : ℝ) ≤ 1/2 := by
    have hl : 2*F ≤ (H : ℝ) :=
      (le_max_right _ _).trans ((le_max_right _ _).trans hL')
    exact (div_le_iff₀ hHR).mpr (by linarith)
  have hlo : C*(H : ℝ)^(d+1) ≤ t*M*(2*(↑(d+1).factorial : ℝ)*(B : ℝ)^d*|P.leadingCoeff|) := by
    have h' : (H : ℝ) ≤ t*(2*F)/(C*K^d)*M :=
      hlarge.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) (Nat.cast_nonneg _))
    have hmul := mul_le_mul_of_nonneg_right h' (show 0 ≤ C*K^d*(B : ℝ)^d by positivity)
    calc
      _ = (H : ℝ)*(C*K^d*(B : ℝ)^d) := by
        rw [pow_succ, show (H : ℝ)^d = K^d*(B : ℝ)^d by rw [hScale, mul_pow]]
        ring
      _ ≤ _ := hmul
      _ = _ := by dsimp [F]; field_simp
  exact happly M N H B q hN hH hHM hB (by linarith) hQ₁ hQ₂ hup hlo

end Normality
