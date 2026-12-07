module

public import Normality.R17SecondMoment
public import PaperLib.Port.TauCetiFourier

@[expose] public section

/-!
# Good points for finitely many weighted mean-square tests (R17 Lemmas 9–11)
-/

namespace Normality

open MeasureTheory Finset
open scoped FourierTransform ContDiff

/-- **Markov selection.** If the weighted test masses sum to less than the total mass,
some point of positive weight passes every test. -/
theorem exists_pos_forall_lt_one_of_sum_lt {ι : Type*} (W : Finset ι) {f : ℝ → ℝ}
    (hf0 : ∀ y, 0 ≤ f y) (hfi : Integrable f) (F : ι → ℝ → ℝ) (hF0 : ∀ w y, 0 ≤ F w y)
    (hFi : ∀ w ∈ W, Integrable (fun y => f y * F w y))
    (hsum : ∑ w ∈ W, ∫ y, f y * F w y < ∫ y, f y) :
    ∃ y, 0 < f y ∧ ∀ w ∈ W, F w y < 1 := by
  by_contra hcon
  push Not at hcon
  have hpt : ∀ y, f y ≤ ∑ w ∈ W, f y * F w y := by
    intro y
    rcases (hf0 y).lt_or_eq with hy | hy
    · obtain ⟨w, hw, hFw⟩ := hcon y hy
      calc f y = f y * 1 := (mul_one _).symm
        _ ≤ f y * F w y := mul_le_mul_of_nonneg_left hFw (hf0 y)
        _ ≤ ∑ w ∈ W, f y * F w y :=
          Finset.single_le_sum (f := fun w => f y * F w y)
            (fun w _ => mul_nonneg (hf0 y) (hF0 w y)) hw
    · rw [← hy]
      exact Finset.sum_nonneg fun w _ => by rw [zero_mul]
  have hint : ∫ y, f y ≤ ∫ y, ∑ w ∈ W, f y * F w y :=
    integral_mono hfi (integrable_finsetSum _ hFi) hpt
  rw [integral_finsetSum _ hFi] at hint
  linarith

/-- Bluhm's weight is dominated by a negative power. -/
theorem exists_bluhmTheta_le_rpow (k : ℕ) :
    ∃ A : ℝ, 0 < A ∧ ∀ ξ : ℝ,
      Fourier.bluhmTheta k ξ ≤ A * (1 + |ξ|) ^ (-(1 / (2 * (2 + (k : ℝ))))) := by
  set α : ℝ := 1 / (2 * (2 + (k : ℝ))) with hα
  have hαpos : 0 < α := by positivity
  set β : ℝ := α / 2 with hβ
  have hβpos : 0 < β := by positivity
  set e : ℝ := Real.exp 1
  have he1 : 1 ≤ e := Real.one_le_exp zero_le_one
  have he0 : 0 < e := Real.exp_pos 1
  refine ⟨(e ^ β / β) * ((2 * e) ^ β / β) + 1, by positivity, fun ξ => ?_⟩
  set t : ℝ := 1 + |ξ| with ht
  have ht1 : 1 ≤ t := by simp [t]
  have ht0 : 0 < t := by linarith
  have hlog1 : Real.log (e + |ξ|) ≤ (e * t) ^ β / β := by
    refine (Real.log_le_log (by positivity) (show e + |ξ| ≤ e * t by
      rw [ht]; nlinarith [abs_nonneg ξ])).trans ?_
    exact Real.log_le_rpow_div (by positivity) hβpos
  have hlog1' : Real.log (e + |ξ|) ≤ e * t := by
    have := Real.log_le_sub_one_of_pos (show 0 < e + |ξ| by positivity)
    nlinarith [abs_nonneg ξ]
  have hlog2 : Real.log (e + Real.log (e + |ξ|)) ≤ (2 * e * t) ^ β / β := by
    have hpos : 0 < e + Real.log (e + |ξ|) := by
      have := Fourier.one_le_log_exp_add_abs ξ
      linarith
    refine (Real.log_le_log hpos (show e + Real.log (e + |ξ|) ≤ 2 * e * t by nlinarith)).trans ?_
    exact Real.log_le_rpow_div (by positivity) hβpos
  have hL1 : 0 ≤ Real.log (e + |ξ|) := by
    have := Fourier.one_le_log_exp_add_abs ξ
    linarith
  have hprod : Real.log (e + |ξ|) * Real.log (e + Real.log (e + |ξ|)) ≤
      ((e ^ β / β) * ((2 * e) ^ β / β)) * t ^ α := by
    have h2 : 0 ≤ Real.log (e + Real.log (e + |ξ|)) := by
      apply Real.log_nonneg
      have := Fourier.one_le_log_exp_add_abs ξ
      linarith
    calc Real.log (e + |ξ|) * Real.log (e + Real.log (e + |ξ|))
        ≤ ((e * t) ^ β / β) * ((2 * e * t) ^ β / β) :=
          mul_le_mul hlog1 hlog2 h2 (by positivity)
      _ = ((e ^ β / β) * ((2 * e) ^ β / β)) * (t ^ β * t ^ β) := by
          rw [Real.mul_rpow he0.le ht0.le, Real.mul_rpow (by positivity) ht0.le]
          ring
      _ = ((e ^ β / β) * ((2 * e) ^ β / β)) * t ^ α := by
          rw [← Real.rpow_add ht0, hβ, add_halves]
  have hθ : Fourier.bluhmTheta k ξ = t ^ (-(1 / (2 + (k : ℝ)))) *
      (Real.log (e + |ξ|) * Real.log (e + Real.log (e + |ξ|))) := by
    rw [Fourier.bluhmTheta_def]
    ring
  have hsplit : t ^ (-(1 / (2 + (k : ℝ)))) * t ^ α = t ^ (-α) := by
    rw [← Real.rpow_add ht0]
    congr 1
    rw [hα]
    field_simp
    ring
  rw [hθ]
  calc t ^ (-(1 / (2 + (k : ℝ)))) * (Real.log (e + |ξ|) * Real.log (e + Real.log (e + |ξ|)))
      ≤ t ^ (-(1 / (2 + (k : ℝ)))) * (((e ^ β / β) * ((2 * e) ^ β / β)) * t ^ α) :=
        mul_le_mul_of_nonneg_left hprod (by positivity)
    _ = ((e ^ β / β) * ((2 * e) ^ β / β)) * t ^ (-α) := by
        rw [← hsplit]; ring
    _ ≤ ((e ^ β / β) * ((2 * e) ^ β / β) + 1) * t ^ (-α) := by
        have : 0 ≤ t ^ (-α) := by positivity
        nlinarith

/-- Negative powers summed over separated frequency differences. -/
theorem sum_sum_rpow_neg_le {γ : ℝ} (hγ : 0 < γ) (L : ℕ) (ξ : ℕ → ℝ)
    (hsep : ∀ j j', j ≠ j' → (2 : ℝ) ^ (max j j') ≤ |ξ j' - ξ j|) :
    ∑ j ∈ range L, ∑ j' ∈ (range L).erase j, (1 + |ξ j' - ξ j|) ^ (-γ) ≤
      (1 - (2 : ℝ) ^ (-(γ / 2))) ⁻¹ ^ 2 := by
  set r : ℝ := (2 : ℝ) ^ (-(γ / 2)) with hr
  have hr0 : 0 < r := by positivity
  have hr1 : r < 1 := Real.rpow_lt_one_of_one_lt_of_neg one_lt_two (by linarith)
  have hterm : ∀ j j', j ≠ j' → (1 + |ξ j' - ξ j|) ^ (-γ) ≤ r ^ j * r ^ j' := by
    intro j j' hjj'
    have hbase : (2 : ℝ) ^ (max j j') ≤ 1 + |ξ j' - ξ j| := (hsep j j' hjj').trans (by linarith)
    calc (1 + |ξ j' - ξ j|) ^ (-γ) ≤ ((2 : ℝ) ^ (max j j')) ^ (-γ) :=
          Real.rpow_le_rpow_of_nonpos (by positivity) hbase (by linarith)
      _ = (2 : ℝ) ^ (-(γ / 2) * (2 * ((max j j' : ℕ) : ℝ))) := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
          congr 1; ring
      _ ≤ (2 : ℝ) ^ (-(γ / 2) * ((j : ℝ) + j')) := by
          apply Real.rpow_le_rpow_of_exponent_le one_le_two
          have h1 : (j : ℝ) ≤ ((max j j' : ℕ) : ℝ) := by exact_mod_cast le_max_left j j'
          have h2 : (j' : ℝ) ≤ ((max j j' : ℕ) : ℝ) := by exact_mod_cast le_max_right j j'
          nlinarith
      _ = r ^ j * r ^ j' := by
          rw [hr, ← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num),
            ← Real.rpow_mul (by norm_num), ← Real.rpow_add (by norm_num)]
          congr 1; ring
  have hgeom : ∑ j ∈ range L, r ^ j ≤ (1 - r)⁻¹ := by
    rw [geom_sum_eq hr1.ne]
    rw [div_eq_mul_inv, show (r ^ L - 1) * (r - 1)⁻¹ = (1 - r ^ L) * (1 - r)⁻¹ by
      rw [show r - 1 = -(1 - r) by ring, inv_neg]; ring]
    have : 0 ≤ (1 - r)⁻¹ := inv_nonneg.mpr (by linarith)
    have hpow : 0 ≤ r ^ L := by positivity
    nlinarith
  calc ∑ j ∈ range L, ∑ j' ∈ (range L).erase j, (1 + |ξ j' - ξ j|) ^ (-γ)
      ≤ ∑ j ∈ range L, ∑ j' ∈ range L, r ^ j * r ^ j' := by
        refine Finset.sum_le_sum fun j _ => ?_
        refine (Finset.sum_le_sum fun j' hj' => hterm j j'
          (Finset.ne_of_mem_erase hj').symm).trans ?_
        exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
          fun _ _ _ => by positivity
    _ = (∑ j ∈ range L, r ^ j) ^ 2 := by rw [sq, Finset.sum_mul_sum]
    _ ≤ (1 - r)⁻¹ ^ 2 := by
        gcongr

/-- The localized Bluhm density `φ · g_{M,k}`. -/
noncomputable def bluhmDensity (φ : ℝ → ℝ) (M k : ℕ) (y : ℝ) : ℝ :=
  φ y * Fourier.bluhmPrimeKernel M k y

theorem bluhmDensity_nonneg {φ : ℝ → ℝ} (hφ0 : ∀ y, 0 ≤ φ y) (M k : ℕ) (y : ℝ) :
    0 ≤ bluhmDensity φ M k y :=
  mul_nonneg (hφ0 y) (Fourier.bluhmPrimeKernel_nonneg M k y)

theorem continuous_bluhmDensity {φ : ℝ → ℝ} (hφc : Continuous φ) (M k : ℕ) :
    Continuous (bluhmDensity φ M k) :=
  hφc.mul (Fourier.continuous_bluhmPrimeKernel M k)

theorem hasCompactSupport_bluhmDensity {φ : ℝ → ℝ} (hφs : HasCompactSupport φ) (M k : ℕ) :
    HasCompactSupport (bluhmDensity φ M k) :=
  hφs.mul_right

theorem integrable_bluhmDensity {φ : ℝ → ℝ} (hφc : Continuous φ) (hφs : HasCompactSupport φ)
    (M k : ℕ) : Integrable (bluhmDensity φ M k) :=
  (continuous_bluhmDensity hφc M k).integrable_of_hasCompactSupport
    (hasCompactSupport_bluhmDensity hφs M k)

theorem fourier_ofReal_zero (f : ℝ → ℝ) : 𝓕 (fun y => (f y : ℂ)) 0 = ((∫ y, f y : ℝ) : ℂ) := by
  rw [fourier_eq_integral_polynomialPhase, ← integral_complex_ofReal]
  congr 1
  ext y
  simp [polynomialPhase]

/-- **Uniform mean-square bound for the localized Bluhm densities.** For a fixed smooth
compactly supported nonnegative bump `φ` and Bluhm exponent `k`, there is a constant `K`
such that, for all large prime windows, the density `φ g_{M,k}` has at least half the mass of
`φ` and every trigonometric sum with unimodular coefficients and dyadically separated
frequencies has weighted mean square at most `L · mass + K`. -/
theorem exists_bluhmDensity_bounds {φ : ℝ → ℝ} (hφ : ContDiff ℝ ∞ φ)
    (hφs : HasCompactSupport φ) (hφ0 : ∀ y, 0 ≤ φ y) (hφpos : 0 < ∫ y, φ y) (k : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      (∫ y, φ y) / 2 ≤ ∫ y, bluhmDensity φ M k y ∧
      ∀ (L : ℕ) (c : ℕ → ℂ), (∀ j, ‖c j‖ ≤ 1) → ∀ ξ : ℕ → ℝ,
        (∀ j j', j ≠ j' → (2 : ℝ) ^ (max j j') ≤ |ξ j' - ξ j|) →
        ∫ y, bluhmDensity φ M k y *
            ‖∑ j ∈ range L, c j * polynomialPhase (ξ j * y)‖ ^ 2 ≤
          L * (∫ y, bluhmDensity φ M k y) + K := by
  set ψ : ℝ → ℂ := fun y => (φ y : ℂ) with hψ
  have hψsmooth : ContDiff ℝ ∞ ψ := Complex.ofRealCLM.contDiff.comp hφ
  have hψs : HasCompactSupport ψ := hφs.comp_left Complex.ofReal_zero
  obtain ⟨Cφ, hCφ⟩ := TauCeti.exists_one_add_norm_pow_mul_norm_fourier_le
    hψsmooth hψs 2
  obtain ⟨A, hA0, hA⟩ := exists_bluhmTheta_le_rpow k
  set α : ℝ := 1 / (2 * (2 + (k : ℝ))) with hα
  have hαpos : 0 < α := by positivity
  set θ0 : ℝ := Fourier.bluhmTheta k 0
  have hθ0 : 0 < θ0 := Fourier.bluhmTheta_pos k 0
  set δ : ℝ := min 1 ((∫ y, φ y) / (2 * θ0)) with hδ
  have hδpos : 0 < δ := lt_min one_pos (by positivity)
  have hδ1 : δ ≤ 1 := min_le_left _ _
  have hCφ0 : 0 ≤ Cφ := (mul_nonneg (by positivity) (norm_nonneg _)).trans (hCφ 0)
  set K : ℝ := Cφ * (1 - (2 : ℝ) ^ (-((2 : ℝ) / 2)))⁻¹ ^ 2 +
    A * (1 - (2 : ℝ) ^ (-(α / 2)))⁻¹ ^ 2 with hK
  have hK0 : 0 ≤ K := by
    have h1 : (2 : ℝ) ^ (-((2 : ℝ) / 2)) < 1 :=
      Real.rpow_lt_one_of_one_lt_of_neg one_lt_two (by norm_num)
    have h2 : (2 : ℝ) ^ (-(α / 2)) < 1 :=
      Real.rpow_lt_one_of_one_lt_of_neg one_lt_two (by linarith)
    have h1' : 0 ≤ (1 - (2 : ℝ) ^ (-((2 : ℝ) / 2)))⁻¹ := inv_nonneg.mpr (by linarith)
    have h2' : 0 ≤ (1 - (2 : ℝ) ^ (-(α / 2)))⁻¹ := inv_nonneg.mpr (by linarith)
    positivity
  refine ⟨K, hK0, ?_⟩
  obtain ⟨M₀, hM₀⟩ := Fourier.norm_fourier_mul_bluhmPrimeKernel_sub_le
    (hψsmooth.of_le (by first | exact ENat.LEInfty.out | simp | exact_mod_cast le_top))
    hψs k hδpos
  refine ⟨M₀, fun M hM => ?_⟩
  have hfeq : (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) =
      fun x : ℝ => ψ x * (Fourier.bluhmPrimeKernel M k x : ℂ) := by
    ext y; simp [bluhmDensity, hψ]
  have happrox : ∀ w : ℝ, ‖𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) w - 𝓕 ψ w‖ ≤
      δ * Fourier.bluhmTheta k w := fun w => by rw [hfeq]; exact hM₀ M hM w
  have hmass_eq : 𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) 0 =
      ((∫ y, bluhmDensity φ M k y : ℝ) : ℂ) := fourier_ofReal_zero _
  have hφmass : 𝓕 ψ 0 = ((∫ y, φ y : ℝ) : ℂ) := fourier_ofReal_zero φ
  have hmass : (∫ y, φ y) / 2 ≤ ∫ y, bluhmDensity φ M k y := by
    have h := happrox 0
    rw [hmass_eq, hφmass, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at h
    have hδθ : δ * θ0 ≤ (∫ y, φ y) / 2 := by
      have : δ ≤ (∫ y, φ y) / (2 * θ0) := min_le_right _ _
      calc δ * θ0 ≤ (∫ y, φ y) / (2 * θ0) * θ0 := mul_le_mul_of_nonneg_right this hθ0.le
        _ = (∫ y, φ y) / 2 := by field_simp
    have := (abs_le.mp (h.trans hδθ)).1
    linarith
  refine ⟨hmass, fun L c hc ξ hsep => ?_⟩
  have hint := integrable_bluhmDensity hφ.continuous hφs M k
  refine (integral_mul_norm_sum_sq_le hint L c hc ξ).trans ?_
  have hdiag : ∀ j, ‖𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) (ξ j - ξ j)‖ =
      ∫ y, bluhmDensity φ M k y := by
    intro j
    rw [sub_self, hmass_eq, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (integral_nonneg (bluhmDensity_nonneg hφ0 M k))]
  have hoff : ∀ w : ℝ, ‖𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) w‖ ≤
      Cφ * (1 + |w|) ^ (-(2 : ℝ)) + A * (1 + |w|) ^ (-α) := by
    intro w
    have h1 : ‖𝓕 ψ w‖ ≤ Cφ * (1 + |w|) ^ (-(2 : ℝ)) := by
      have hw := hCφ w
      rw [Real.norm_eq_abs] at hw
      have hpos : 0 < (1 + |w|) ^ 2 := by positivity
      rw [Real.rpow_neg (by positivity), Real.rpow_two, ← div_eq_mul_inv,
        le_div_iff₀ hpos, mul_comm]
      exact hw
    have h2 : δ * Fourier.bluhmTheta k w ≤ A * (1 + |w|) ^ (-α) := by
      calc δ * Fourier.bluhmTheta k w ≤ 1 * Fourier.bluhmTheta k w :=
            mul_le_mul_of_nonneg_right hδ1 (Fourier.bluhmTheta_nonneg k w)
        _ ≤ A * (1 + |w|) ^ (-α) := by rw [one_mul]; exact hA w
    calc ‖𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) w‖
        ≤ ‖𝓕 ψ w‖ + ‖𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) w - 𝓕 ψ w‖ := by
          have := norm_add_le (𝓕 ψ w) (𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) w - 𝓕 ψ w)
          rwa [add_sub_cancel] at this
      _ ≤ _ := add_le_add h1 ((happrox w).trans h2)
  set F : ℕ → ℕ → ℝ := fun j j' => ‖𝓕 (fun y => ((bluhmDensity φ M k y : ℝ) : ℂ)) (ξ j' - ξ j)‖
  have hsplit : ∀ j ∈ range L, ∑ j' ∈ range L, F j j' =
      F j j + ∑ j' ∈ (range L).erase j, F j j' := fun j hj => (Finset.add_sum_erase _ _ hj).symm
  rw [Finset.sum_congr rfl hsplit, Finset.sum_add_distrib]
  have hd : ∑ j ∈ range L, F j j = L * ∫ y, bluhmDensity φ M k y := by
    simp only [F, hdiag, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  rw [hd]
  suffices hsuff : ∑ j ∈ range L, ∑ j' ∈ (range L).erase j, F j j' ≤ K by linarith
  calc ∑ j ∈ range L, ∑ j' ∈ (range L).erase j, F j j'
      ≤ ∑ j ∈ range L, ∑ j' ∈ (range L).erase j,
          (Cφ * (1 + |ξ j' - ξ j|) ^ (-(2 : ℝ)) + A * (1 + |ξ j' - ξ j|) ^ (-α)) :=
        Finset.sum_le_sum fun j _ => Finset.sum_le_sum fun j' _ => hoff _
    _ = Cφ * ∑ j ∈ range L, ∑ j' ∈ (range L).erase j, (1 + |ξ j' - ξ j|) ^ (-(2 : ℝ)) +
        A * ∑ j ∈ range L, ∑ j' ∈ (range L).erase j, (1 + |ξ j' - ξ j|) ^ (-α) := by
        simp only [Finset.sum_add_distrib, Finset.mul_sum]
    _ ≤ K := by
        rw [hK]
        exact add_le_add
          (mul_le_mul_of_nonneg_left (sum_sum_rpow_neg_le (by norm_num) L ξ hsep) hCφ0)
          (mul_le_mul_of_nonneg_left (sum_sum_rpow_neg_le hαpos L ξ hsep) hA0.le)

end Normality
