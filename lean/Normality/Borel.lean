module

public import Normality.FourierLimits

@[expose] public section

namespace Normality

open Filter MeasureTheory Set ComplexConjugate
open scoped ENNReal Topology

local instance borelFactPosOne : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
local instance borelHaarProbability : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  ⟨UnitAddCircle.measure_univ⟩

private theorem fourier_nsmul (n : ℕ) (h : ℤ) (x : UnitAddCircle) :
    fourier h (n • x) = fourier (h * n) x := by
  simp only [fourier_apply, ← natCast_zsmul, smul_smul]

noncomputable def lacunaryAverage (b : ℕ) (h : ℤ) (x : UnitAddCircle) (N : ℕ) : ℂ :=
  (∑ n ∈ Finset.range N, fourier h (b ^ n • x)) / (N : ℂ)

private theorem continuous_lacunaryAverage (b : ℕ) (h : ℤ) (N : ℕ) :
    Continuous (fun x : UnitAddCircle => lacunaryAverage b h x N) := by
  unfold lacunaryAverage
  exact (continuous_finsetSum _ fun n _ => (fourier h).continuous.comp
    (continuous_nsmul (b ^ n))).div_const _

/-- Orthogonality gives the exact second moment of each normalized
nonzero-frequency sum on the additive circle. -/
theorem integral_sq_norm_lacunaryAverage {b : ℕ} (hb : 2 ≤ b) {h : ℤ} (hh : h ≠ 0)
    (N : ℕ) :
    (∫ x : UnitAddCircle, ‖lacunaryAverage b h x N‖^2) = 1 / (N : ℝ) := by
  classical
  let q (n : ℕ) : ℤ := h * ((b ^ n : ℕ) : ℤ)
  have hq : Function.Injective q := by
    intro m n he
    have he' := mul_left_cancel₀ hh he
    have hpow : b ^ m = b ^ n := Int.ofNat.inj he'
    exact (pow_right_strictMono₀ (show 1 < b by omega)).injective hpow
  let S (x : UnitAddCircle) : ℂ := ∑ n ∈ Finset.range N, fourier (q n) x
  have hsq (x : UnitAddCircle) :
      ((‖S x‖^2 : ℝ) : ℂ) =
        ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N, fourier (q i - q j) x := by
    rw [Complex.ofReal_pow, ← Complex.mul_conj']
    unfold S
    simp only [map_sum, Finset.sum_mul, Finset.mul_sum, ← fourier_neg,
      ← fourier_add, ← sub_eq_add_neg]
    rw [Finset.sum_comm]
  have hint (g : ℤ) : Integrable (fourier g : UnitAddCircle → ℂ) volume :=
    (ContinuousMap.equivBoundedOfCompact _ _ (fourier g)).integrable _
  have hi : (∫ x : UnitAddCircle, ‖S x‖^2) = N := by
    apply Complex.ofReal_injective
    rw [← integral_complex_ofReal]
    simp_rw [hsq]
    rw [integral_finsetSum _ (fun i _ => integrable_finsetSum _ (fun j _ => hint _))]
    simp_rw [integral_finsetSum _ (fun _ _ => hint _)]
    have hz (i j : ℕ) : (∫ x : UnitAddCircle, fourier (q i - q j) x) =
        if i = j then (1 : ℂ) else 0 := by
      by_cases he : i = j
      · subst j
        simp
      · rw [ite_eq_right he]
        exact integral_fourier_nonzero (sub_ne_zero.mpr (fun h => he (hq h)))
    simp_rw [hz]
    have hfilter : (Finset.range N).filter (fun i => i < N) = Finset.range N := by
      ext i
      simp
    simp [hfilter]
  have hrep (x : UnitAddCircle) : lacunaryAverage b h x N = S x / N := by
    simp only [lacunaryAverage, S, q, fourier_nsmul]
  simp_rw [hrep, norm_div, Complex.norm_natCast, div_pow, div_eq_mul_inv]
  rw [integral_mul_const, hi]
  by_cases hN : N = 0
  · simp [hN]
  · field_simp

private theorem tendsto_average_of_squares (z : ℕ → ℂ) (hz : ∀ n, ‖z n‖ ≤ 1)
    (hs : Tendsto (fun j : ℕ => (∑ n ∈ Finset.range ((j+1)^2), z n) / ((j+1 : ℕ)^2 : ℕ))
      atTop (𝓝 0)) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, z n) / (N : ℂ)) atTop (𝓝 0) := by
  let A (N : ℕ) : ℂ := (∑ n ∈ Finset.range N, z n) / (N : ℂ)
  change Tendsto A atTop (𝓝 0)
  apply tendsto_zero_iff_norm_tendsto_zero.2
  have hq : Tendsto (fun N : ℕ => N.sqrt) atTop atTop := by
    apply tendsto_atTop.2
    intro n
    filter_upwards [eventually_ge_atTop (n*n)] with N hN
    exact Nat.le_sqrt.mpr hN
  have hs' : Tendsto (fun j : ℕ => A (j^2)) atTop (𝓝 0) := by
    apply (tendsto_add_atTop_iff_nat 1).1
    exact hs
  have hsq := (tendsto_zero_iff_norm_tendsto_zero.1 hs').comp hq
  have hnq : Tendsto (fun N : ℕ => (N.sqrt : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp hq
  have ht : Tendsto (fun N : ℕ => (2 : ℝ) / N.sqrt) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hnq
  have hlim : Tendsto (fun N : ℕ => ‖A (N.sqrt^2)‖ + (2 : ℝ) / N.sqrt) atTop (𝓝 0) := by
    simpa only [Function.comp_def, add_zero] using hsq.add ht
  refine squeeze_zero_norm' ?_ hlim
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with N hN
  let q := N.sqrt
  have hq0 : 0 < q := Nat.le_sqrt.mpr (by simpa using hN)
  have hqR : 0 < (q : ℝ) := Nat.cast_pos.mpr hq0
  have hNR : 0 < (N : ℝ) := Nat.cast_pos.mpr hN
  have hle : q^2 ≤ N := by simpa [q, pow_two] using Nat.sqrt_le N
  have hgap : N - q^2 ≤ 2*q := by
    have he := Nat.sqrt_le_add N
    change N ≤ q*q + q + q at he
    rw [pow_two]
    omega
  have hsum : ‖∑ n ∈ Finset.range N, z n‖ ≤
      ‖∑ n ∈ Finset.range (q^2), z n‖ + (N - q^2 : ℕ) := by
    have he : N = q^2 + (N - q^2) := by omega
    conv_lhs => rw [he, Finset.sum_range_add]
    refine (norm_add_le _ _).trans (add_le_add_right ?_ _)
    calc
      _ ≤ ∑ n ∈ Finset.range (N - q^2), ‖z (q^2+n)‖ := norm_sum_le _ _
      _ ≤ ∑ _ ∈ Finset.range (N - q^2), (1 : ℝ) :=
        Finset.sum_le_sum (fun n _ => hz _)
      _ = _ := by simp
  change ‖‖A N‖‖ ≤ ‖A (q^2)‖ + 2 / (q : ℝ)
  rw [Real.norm_eq_abs, abs_of_nonneg (norm_nonneg _)]
  simp only [A, norm_div, Complex.norm_natCast]
  have hleR : (↑(q^2 : ℕ) : ℝ) ≤ N := by exact_mod_cast hle
  calc
    _ ≤ (‖∑ n ∈ Finset.range (q^2), z n‖ + (N - q^2 : ℕ)) / (N : ℝ) :=
      div_le_div_of_nonneg_right hsum hNR.le
    _ = ‖∑ n ∈ Finset.range (q^2), z n‖ / (N : ℝ) +
        (N - q^2 : ℕ) / (N : ℝ) := add_div _ _ _
    _ ≤ _ := by
      apply add_le_add
      · exact div_le_div_of_nonneg_left (norm_nonneg _)
          (Nat.cast_pos.mpr (pow_pos hq0 _)) hleR
      · have hg : (↑(N - q^2 : ℕ) : ℝ) ≤ 2 * (q : ℝ) := by exact_mod_cast hgap
        have h1 := div_le_div_of_nonneg_right hg hNR.le
        have h2 := div_le_div_of_nonneg_left (by positivity : 0 ≤ 2 * (q : ℝ))
          (by positivity : 0 < (q : ℝ)^2) (by simpa using hleR)
        refine h1.trans (h2.trans_eq ?_)
        field_simp

/-- The square-prefix second moments are summable, yielding almost-sure
convergence first along squares and then on all prefixes. -/
private theorem ae_tendsto_lacunaryAverage {b : ℕ} (hb : 2 ≤ b) {h : ℤ} (hh : h ≠ 0) :
    ∀ᵐ x : UnitAddCircle, Tendsto (lacunaryAverage b h x) atTop (𝓝 0) := by
  let F (j : ℕ) (x : UnitAddCircle) : ℝ := ‖lacunaryAverage b h x ((j+1)^2)‖^2
  have hm (j : ℕ) : Continuous (F j) := (continuous_lacunaryAverage b h _).norm.pow _
  have hi (j : ℕ) : ∫ x, F j x = 1 / ((j+1 : ℕ) : ℝ)^2 := by
    rw [show (∫ x, F j x) = ∫ x, ‖lacunaryAverage b h x ((j+1)^2)‖^2 from rfl,
      integral_sq_norm_lacunaryAverage hb hh, Nat.cast_pow]
  have ht : (∫⁻ x, ∑' j, ENNReal.ofReal (F j x)) ≠ ∞ := by
    have hF (j : ℕ) : 0 ≤ᵐ[(volume : Measure UnitAddCircle)] F j :=
      Eventually.of_forall fun x => sq_nonneg _
    have ho (j : ℕ) : ENNReal.ofReal (∫ x, F j x) = ∫⁻ x, ENNReal.ofReal (F j x) :=
      ofReal_integral_eq_lintegral_ofReal
        ((ContinuousMap.equivBoundedOfCompact _ _ ⟨F j, hm j⟩).integrable _) (hF j)
    rw [lintegral_tsum (fun j => (hm j).measurable.ennreal_ofReal.aemeasurable)]
    simp_rw [← ho, hi]
    apply Summable.tsum_ofReal_ne_top
    simpa only [one_div] using (summable_nat_add_iff 1).2
      (Real.summable_nat_pow_inv.2 (by decide : 1 < 2))
  have hfin := ae_lt_top (f := fun x => ∑' j, ENNReal.ofReal (F j x))
    (Measurable.tsum (fun j => (hm j).measurable.ennreal_ofReal)) ht
  filter_upwards [hfin] with x hx
  have hf : Tendsto (fun j => F j x) atTop (𝓝 0) := by
    have h' := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp
      (ENNReal.tendsto_atTop_zero_of_tsum_ne_top hx.ne)
    have hn (j : ℕ) : 0 ≤ F j x := sq_nonneg _
    simpa only [Function.comp_def, ENNReal.toReal_ofReal (hn _), ENNReal.toReal_zero] using h'
  have ha : Tendsto (fun j : ℕ => lacunaryAverage b h x ((j+1)^2)) atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.2
    have hs := (Real.continuous_sqrt.tendsto 0).comp hf
    simpa only [Function.comp_def, F, Real.sqrt_sq (norm_nonneg _), Real.sqrt_zero] using hs
  apply tendsto_average_of_squares (fun n => fourier h (b ^ n • x))
  · intro n
    exact ((fourier h).norm_coe_le_norm _).trans_eq (fourier_norm h)
  · exact ha

/-- Almost every circle point has an equidistributed multiplication orbit
for any fixed integer base at least two. -/
theorem ae_isUniformlyDistributedCircle_power {b : ℕ} (hb : 2 ≤ b) :
    ∀ᵐ x : UnitAddCircle, isUniformlyDistributedCircle (fun n => b ^ n • x) := by
  have h : ∀ᵐ x : UnitAddCircle, ∀ h : ℤ, h ≠ 0 →
      Tendsto (lacunaryAverage b h x) atTop (𝓝 0) :=
    ae_all_iff.2 fun h => by
      by_cases hh : h = 0
      · exact Eventually.of_forall fun _ h' => (h' hh).elim
      · exact (ae_tendsto_lacunaryAverage hb hh).mono fun _ hx _ => hx
  exact h.mono fun x hx => (isUniformlyDistributedCircle_iff_fourier_average _).2 hx

/-- Borel's theorem for Lebesgue measure on the whole real line. -/
theorem ae_isAbsolutelyNormal : ∀ᵐ x : ℝ, isAbsolutelyNormal x := by
  apply ae_all_iff.2
  intro b
  by_cases hb : 2 ≤ b
  · have hI (j : ℤ) : ∀ᵐ x ∂(volume.restrict (Ioc (j : ℝ) ((j : ℝ)+1))), isNormalReal b x := by
      have hp := (AddCircle.measurePreserving_mk (T := 1) (j : ℝ)).quasiMeasurePreserving
      exact (hp.ae (ae_isUniformlyDistributedCircle_power hb)).mono fun x hx =>
        (isNormalReal_iff_isUniformlyDistributedCircle_power hb x).2 hx
    have hall : ∀ᵐ x : ℝ, ∀ j : ℤ, x ∈ Ioc (j : ℝ) ((j : ℝ)+1) → isNormalReal b x :=
      ae_all_iff.2 fun j => (ae_restrict_iff' measurableSet_Ioc).1 (hI j)
    filter_upwards [hall] with x hx _
    refine hx (⌈x⌉ - 1) ⟨?_, ?_⟩
    · push_cast
      linarith [Int.ceil_lt_add_one x]
    · push_cast
      linarith [Int.le_ceil x]
  · exact Eventually.of_forall fun _ h => (hb h).elim

end Normality
