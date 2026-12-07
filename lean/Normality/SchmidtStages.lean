module

public import Normality.PolynomialWeyl
public import Normality.FourierLimits
public import Mathlib.Analysis.Asymptotics.SpecificAsymptotics

@[expose] public section

namespace Normality

open Finset Filter Asymptotics
open scoped Topology Asymptotics

/-- Relative bounds for whole stages, together with sublinear gaps
between endpoints, control every prefix of the underlying sequence. -/
theorem schmidt_prefix_littleO_of_stages {z : ℕ → ℂ} (hz : ∀ n, ‖z n‖ ≤ 1)
    {a : ℕ → ℕ} (ha₀ : a 0 = 0) (ha : Monotone a) (haTop : Tendsto a atTop atTop)
    (hsmall : (fun n => ∑ j ∈ Ico (a n) (a (n+1)), z j)
      =o[atTop] (fun n => ((a (n+1)-a n : ℕ) : ℝ)))
    (hgap : (fun n => ((a (n+1)-a n : ℕ) : ℝ))
      =o[atTop] (fun n => (a n : ℝ))) :
    (fun N => ∑ j ∈ range N, z j) =o[atTop] fun N => (N : ℝ) := by
  let d (n : ℕ) : ℝ := (a (n+1)-a n : ℕ)
  have hd (n : ℕ) : d n = (a (n+1) : ℝ)-(a n : ℝ) := Nat.cast_sub (ha (Nat.le_succ n))
  have hdt (n : ℕ) : ∑ i ∈ range n, d i = (a n : ℝ) := by
    rw [show (∑ i ∈ range n, d i) = ∑ i ∈ range n, ((a (i+1) : ℝ)-(a i : ℝ)) from sum_congr rfl (fun i _ => hd i),
      sum_range_sub (fun i => (a i : ℝ)), ha₀, Nat.cast_zero, sub_zero]
  have hzt (n : ℕ) :
      ∑ i ∈ range n, ∑ j ∈ Ico (a i) (a (i+1)), z j = ∑ j ∈ range (a n), z j := by
    induction n with
    | zero => simp [ha₀]
    | succ n ih =>
        rw [sum_range_succ, ih, sum_range_add_sum_Ico _ (ha (Nat.le_succ n))]
  have hs : (fun n => ∑ j ∈ range (a n), z j) =o[atTop] fun n => (a n : ℝ) := by
    have hsum := hsmall.sum_range (show 0 ≤ d from fun _ => Nat.cast_nonneg _)
      ((tendsto_natCast_atTop_atTop (R := ℝ)).comp haTop |>.congr (fun n => (hdt n).symm))
    exact hsum.congr hzt hdt
  apply isLittleO_iff.mpr
  intro ε hε
  obtain ⟨m₀, hm₀⟩ := eventually_atTop.mp ((isLittleO_iff.mp hs) (half_pos hε))
  obtain ⟨m₁, hm₁⟩ := eventually_atTop.mp ((isLittleO_iff.mp hgap) (half_pos hε))
  filter_upwards [eventually_ge_atTop (a (max m₀ m₁))] with N hN
  have hex : ∃ i : ℕ, N < a (i+1) :=
    ((haTop.comp (tendsto_add_atTop_nat 1)).eventually_gt_atTop N).exists
  let i := Nat.find hex
  have hNhi : N < a (i+1) := Nat.find_spec hex
  have hNlo : a i ≤ N := by
    by_cases hi : i = 0
    · simp [hi, ha₀]
    have hprev := Nat.find_min hex (show i-1 < Nat.find hex by change i-1 < i; omega)
    rw [Nat.sub_add_cancel (by omega : 1 ≤ i)] at hprev
    exact le_of_not_gt hprev
  have him : max m₀ m₁ ≤ i := by
    by_contra! h
    exact (hNhi.trans_le ((ha h).trans hN)).false
  have hcast : (a i : ℝ) ≤ N := by exact_mod_cast hNlo
  have hgap' : ((N-a i : ℕ) : ℝ) ≤ ε/2*(a i : ℝ) := by
    refine (Nat.cast_le.mpr (Nat.sub_le_sub_right hNhi.le _)).trans ?_
    simpa only [Real.norm_of_nonneg (Nat.cast_nonneg _)] using hm₁ i ((le_max_right _ _).trans him)
  have hhead : ‖∑ j ∈ range (a i), z j‖ ≤ ε/2*(a i : ℝ) := by
    simpa only [Real.norm_of_nonneg (Nat.cast_nonneg _)] using hm₀ i ((le_max_left _ _).trans him)
  have htail : ‖∑ j ∈ Ico (a i) N, z j‖ ≤ ((N-a i : ℕ) : ℝ) := by
    calc
      _ ≤ ∑ _ ∈ Ico (a i) N, (1 : ℝ) := norm_sum_le_of_le _ (fun j _ => hz j)
      _ = _ := by simp
  calc
    ‖∑ j ∈ range N, z j‖ = ‖(∑ j ∈ range (a i), z j)+(∑ j ∈ Ico (a i) N, z j)‖ := by
      rw [sum_range_add_sum_Ico _ hNlo]
    _ ≤ _ := norm_add_le _ _
    _ ≤ ε/2*(a i : ℝ)+ε/2*(a i : ℝ) := add_le_add hhead (htail.trans hgap')
    _ = ε*(a i : ℝ) := by ring
    _ ≤ ε*‖(N : ℝ)‖ := by
      rw [Real.norm_of_nonneg (Nat.cast_nonneg _)]
      exact mul_le_mul_of_nonneg_left hcast hε.le


/-- A change in the real argument changes the unit phase by at most
`2*π` times the change. -/
theorem schmidt_norm_phase_sub_le (x y : ℝ) :
    ‖polynomialPhase x-polynomialPhase y‖ ≤ 2*Real.pi * |x-y| := by
  have he : polynomialPhase x-polynomialPhase y =
      polynomialPhase y*(polynomialPhase (x-y)-1) := by
    rw [mul_sub, ← polynomialPhase_add]
    simp only [mul_one]
    congr 2
    ring
  rw [he, norm_mul, norm_polynomialPhase, one_mul, polynomialPhase]
  calc
    _ ≤ ‖2*Real.pi*(x-y)‖ := Real.norm_exp_I_mul_ofReal_sub_one_le
    _ = _ := by simp [Real.norm_eq_abs, abs_of_nonneg Real.pi_pos.le]

/-- Carrying a stage estimate from its endpoint to the limit incurs a
geometric error, bounded independently of the number of test exponents
when the final precision controls the largest phase. -/
theorem schmidt_stage_phase_transport_le {r : ℕ} (hr : 2 ≤ r) (t x y : ℝ) (H M : ℕ) :
    ‖(∑ i ∈ range M, polynomialPhase (t*(r : ℝ)^(H+i)*x)) -
      (∑ i ∈ range M, polynomialPhase (t*(r : ℝ)^(H+i)*y))‖ ≤
      2*Real.pi * |t| *(r : ℝ)^(H+M) * |x-y| := by
  have hr' : (2 : ℝ) ≤ r := by exact_mod_cast hr
  have hsum : ∑ i ∈ range M, (r : ℝ)^(H+i) ≤ (r : ℝ)^(H+M) := by
    simp only [pow_add, ← mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    have hgeom := geom_sum_mul (r : ℝ) M
    have h₀ : 0 ≤ ∑ i ∈ range M, (r : ℝ)^i := sum_nonneg (fun _ _ => by positivity)
    nlinarith only [hgeom, h₀, mul_nonneg h₀ (show 0 ≤ (r : ℝ)-2 by linarith)]
  rw [← sum_sub_distrib]
  calc
    _ ≤ ∑ i ∈ range M, 2*Real.pi * |t| *(r : ℝ)^(H+i) * |x-y| := by
      apply norm_sum_le_of_le
      intro i _
      refine (schmidt_norm_phase_sub_le _ _).trans (le_of_eq ?_)
      rw [← mul_sub, abs_mul, abs_mul, abs_of_nonneg (show 0 ≤ (r : ℝ)^(H+i) by positivity)]
      ring
    _ = (2*Real.pi * |t|)*((∑ i ∈ range M, (r : ℝ)^(H+i)) * |x-y|) := by
      simp only [sum_mul, mul_sum, mul_assoc]
    _ ≤ _ := by
      have h := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hsum (abs_nonneg (x-y)))
        (show 0 ≤ 2*Real.pi * |t| by positivity)
      simpa only [mul_assoc] using h


/-- Full normality follows from relative cancellation on growing stages
for every positive frequency in the fixed base. -/
theorem schmidt_isNormalReal_of_stages {b : ℕ} (hb : 2 ≤ b) (x : ℝ) {a : ℕ → ℕ}
    (ha₀ : a 0 = 0) (ha : Monotone a) (haTop : Tendsto a atTop atTop)
    (hgap : (fun n => ((a (n+1)-a n : ℕ) : ℝ)) =o[atTop] (fun n => (a n : ℝ)))
    (hsmall : ∀ t : ℕ, 0 < t → (fun n => ∑ j ∈ Ico (a n) (a (n+1)),
      polynomialPhase ((t : ℝ)*(b : ℝ)^j*x)) =o[atTop] (fun n => ((a (n+1)-a n : ℕ) : ℝ))) :
    isNormalReal b x := by
  apply (isNormalReal_iff_isUniformlyDistributedCircle_power hb x).mpr
  apply (isUniformlyDistributedCircle_iff_fourier_average _).mpr
  have hp (h : ℤ) (j : ℕ) : fourier h (b^j • (x : UnitAddCircle)) =
      polynomialPhase ((h : ℝ)*(b : ℝ)^j*x) := by
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul, fourier_coe_apply]
    simp only [polynomialPhase, Complex.ofReal_one, div_one, Nat.cast_pow]
    congr 1
    push_cast
    ring
  have ht (t : ℕ) (ht : 0 < t) :
      Tendsto (fun N : ℕ =>
        (∑ j ∈ range N, fourier (t : ℤ) (b^j • (x : UnitAddCircle)))/(N : ℂ)) atTop (𝓝 0) := by
    simp only [hp, Int.cast_natCast]
    apply IsLittleO.tendsto_div_nhds_zero
    rw [isLittleO_iff]
    intro c hc
    have h := schmidt_prefix_littleO_of_stages (fun _ => (norm_polynomialPhase _).le)
      ha₀ ha haTop (hsmall t ht) hgap
    simpa only [Complex.norm_natCast, Real.norm_of_nonneg (Nat.cast_nonneg _)] using
      (isLittleO_iff.mp h) hc
  intro h hh
  obtain hneg | hpos := lt_or_gt_of_ne hh
  · let t := h.natAbs
    have htpos : 0 < t := Int.natAbs_pos.mpr hh
    have he : h = -(t : ℤ) := by
      dsimp [t]
      omega
    rw [he, tendsto_zero_iff_norm_tendsto_zero]
    have h := (tendsto_zero_iff_norm_tendsto_zero).mp (ht t htpos)
    simpa only [fourier_neg, ← map_sum, norm_div, Complex.norm_conj] using h
  · obtain ⟨t, rfl⟩ := Int.eq_ofNat_of_zero_le hpos.le
    exact ht t (by exact_mod_cast hpos)

end Normality
