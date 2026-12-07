/-
Copyright (c) 2024 David Loeffler; 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Alex Kontorovich, David Loeffler, Heather Macbeth, Sébastien Gouëzel,
  The Tau Ceti contributors
-/
module

public import Mathlib.Analysis.Fourier.FourierTransformDeriv
public import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
public import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.PSeries

/-!
# Selected Tau Ceti Fourier lemmas, ported for the PaperLib Bluhm modules

Provenance: TauCetiProject/TauCeti revision `d91980bdc255e6e50506be147ad9bcb88eb9fcc0`
(Apache-2.0), the revision pinned by PaperLib `91adefe6461210c45db016e24d90cbff62062886`.

* Verbatim: the body of `TauCeti/Analysis/Fourier/FourierTransformDeriv.lean`
  (`VectorFourier.fourierIntegral_iteratedFDeriv_of_differentiable`,
  `Real.fourier_iteratedFDeriv_of_differentiable`).
* Verbatim: four declarations from `TauCeti/Analysis/Fourier/Decay.lean`
  (`exists_norm_pow_mul_norm_fourier_le`, `exists_one_add_norm_pow_mul_norm_fourier_le`,
  `pow_mul_norm_fourier_le_integral_norm_iteratedFDeriv`,
  `one_add_norm_pow_mul_norm_fourier_le_of_tsupport_subset`).
* Re-proved locally (same names and statements as in
  `TauCeti/Analysis/Bochner/Fourier/Nonneg.lean`, without its positive-definiteness
  dependencies): `fourier_im_eq_zero_of_map_neg_eq_conj`, `fourier_eq_re_of_map_neg_eq_conj`.

Only these declarations are used by `BluhmGenerator` and `BluhmApproximation`.
-/

public section


open scoped FourierTransform

namespace VectorFourier

open Real Complex MeasureTheory

variable {V W E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  [MeasurableSpace V] [BorelSpace V]
  (L : V →L[ℝ] W →L[ℝ] ℝ) {f : V → E}

/-- The Fourier integral of the `n`-th derivative of a function is obtained by multiplying the
Fourier integral of the original function by `(2πI L w ⬝ )^n`. Unlike Mathlib's
`VectorFourier.fourierIntegral_iteratedFDeriv`, only the derivatives below order `n` need to be
differentiable. -/
theorem fourierIntegral_iteratedFDeriv_of_differentiable [FiniteDimensional ℝ V]
    {μ : Measure V} [Measure.IsAddHaarMeasure μ] {n : ℕ}
    (hf : ∀ k < n, Differentiable ℝ (iteratedFDeriv ℝ k f))
    (h'f : ∀ k ≤ n, Integrable (iteratedFDeriv ℝ k f) μ) :
    fourierIntegral 𝐞 μ L.toLinearMap₁₂ (iteratedFDeriv ℝ n f)
      = (fun w ↦ fourierPowSMulRight (-L.flip) (fourierIntegral 𝐞 μ L.toLinearMap₁₂ f) w n) := by
  classical
  induction n with
  | zero =>
    ext w m
    simp only [iteratedFDeriv_zero_apply, fourierPowSMulRight_apply, pow_zero, Finset.univ_eq_empty,
      neg_apply, ContinuousLinearMap.flip_apply, Finset.prod_empty, one_smul,
      fourierIntegral_continuousMultilinearMap_apply' ((h'f 0 le_rfl))]
  | succ n ih =>
    -- Select the normed structure before transporting integrability through currying.
    let : NormedAddCommGroup (V →L[ℝ] V [×n]→L[ℝ] E) := inferInstance
    ext w m
    have J : Integrable (fderiv ℝ (iteratedFDeriv ℝ n f)) μ := by
      specialize h'f (n + 1) le_rfl
      rwa [iteratedFDeriv_succ_eq_comp_left, Function.comp_def,
          LinearIsometryEquiv.integrable_comp_iff (𝕜 := ℝ) (φ := fderiv ℝ (iteratedFDeriv ℝ n f))]
        at h'f
    suffices H : (fourierIntegral 𝐞 μ L.toLinearMap₁₂ (fderiv ℝ (iteratedFDeriv ℝ n f)) w)
          (m 0) (Fin.tail m) =
        (-(2 * π * I)) ^ (n + 1) • (∏ x : Fin (n + 1), -L (m x) w) • ∫ v, 𝐞 (-L v w) • f v ∂μ by
      rw [fourierIntegral_continuousMultilinearMap_apply' (h'f _ le_rfl)]
      simp only [iteratedFDeriv_succ_apply_left, fourierPowSMulRight_apply, neg_apply,
        ContinuousLinearMap.flip_apply]
      rw [← fourierIntegral_continuousMultilinearMap_apply' ((J.apply_continuousLinearMap _)),
          ← fourierIntegral_continuousLinearMap_apply' J]
      exact H
    rw [fourierIntegral_fderiv _ (h'f n n.le_succ) (hf n n.lt_succ_self) J]
    simp only [ih (fun k hk ↦ hf k (hk.trans n.lt_succ_self))
        (fun k hk ↦ h'f k (hk.trans n.le_succ)), fourierSMulRight_apply, neg_apply,
      ContinuousLinearMap.flip_apply, neg_smul, smul_neg, neg_neg, smul_apply,
      fourierPowSMulRight_apply, ← coe_smul (E := E), smul_smul]
    congr 1
    simp only [ofReal_prod, ofReal_neg, pow_succ, mul_neg, Fin.prod_univ_succ, neg_mul,
      ofReal_mul, neg_neg, Fin.tail_def]
    ring

end VectorFourier

namespace Real

open MeasureTheory

variable {V E : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V] [NormedAddCommGroup E] [NormedSpace ℂ E] {f : V → E}

/-- The Fourier transform of the `n`-th derivative of a function is obtained by multiplying the
Fourier transform of the original function by `(2πI ⟪⬝, w⟫)^n`. Unlike Mathlib's
`Real.fourier_iteratedFDeriv`, only the derivatives below order `n` need to be differentiable. -/
theorem fourier_iteratedFDeriv_of_differentiable {n : ℕ}
    (hf : ∀ k < n, Differentiable ℝ (iteratedFDeriv ℝ k f))
    (h'f : ∀ k ≤ n, Integrable (iteratedFDeriv ℝ k f)) :
    𝓕 (iteratedFDeriv ℝ n f)
      = (fun w ↦ VectorFourier.fourierPowSMulRight (-innerSL ℝ) (𝓕 f) w n) := by
  rw [← flip_innerSL_real V]
  exact VectorFourier.fourierIntegral_iteratedFDeriv_of_differentiable (innerSL ℝ) hf h'f

end Real

open scoped ContDiff FourierTransform

namespace TauCeti

variable {V E : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V] [NormedAddCommGroup E] [NormedSpace ℂ E] {f : V → E}

/-- The Fourier transform of a smooth compactly supported function decays faster than every power
of `‖v‖⁻¹`, because it is a Schwartz function. -/
theorem exists_norm_pow_mul_norm_fourier_le (hf : ContDiff ℝ ∞ f) (hsupp : HasCompactSupport f)
    (k : ℕ) : ∃ C : ℝ, 0 < C ∧ ∀ v : V, ‖v‖ ^ k * ‖𝓕 f v‖ ≤ C := by
  obtain ⟨C, hC0, hC⟩ := (𝓕 (hsupp.toSchwartzMap hf) : SchwartzMap V E).decay k 0
  refine ⟨C, hC0, fun v ↦ ?_⟩
  have hcoe0 : ⇑(hsupp.toSchwartzMap hf) = f := by
    ext u
    simp
  have h := hC v
  rwa [norm_iteratedFDeriv_zero, SchwartzMap.fourier_coe, hcoe0] at h

/-- The Fourier transform of a smooth compactly supported function decays faster than every power
of `(1 + ‖v‖)⁻¹`, because it is a Schwartz function. -/
theorem exists_one_add_norm_pow_mul_norm_fourier_le (hf : ContDiff ℝ ∞ f)
    (hsupp : HasCompactSupport f) (k : ℕ) : ∃ C : ℝ, ∀ v : V, (1 + ‖v‖) ^ k * ‖𝓕 f v‖ ≤ C := by
  have hcoe : ⇑(hsupp.toSchwartzMap hf) = f := funext (hsupp.toSchwartzMap_toFun hf)
  let g : SchwartzMap V E := 𝓕 (hsupp.toSchwartzMap hf)
  refine ⟨2 ^ k * (Finset.Iic (k, 0)).sup (fun m ↦ SchwartzMap.seminorm ℂ m.1 m.2) g,
    fun v ↦ ?_⟩
  have h := SchwartzMap.one_add_le_sup_seminorm_apply (𝕜 := ℂ) (m := (k, 0)) le_rfl le_rfl g v
  rwa [norm_iteratedFDeriv_zero, SchwartzMap.fourier_coe, hcoe] at h

open MeasureTheory Real in
/-- **Integration by parts.** If the derivatives of `f` below order `N` are differentiable
and its derivatives of order at most `N` are integrable, then
`(2π ‖w‖) ^ N ‖𝓕 f w‖ ≤ ∫ ‖D^N f‖`. -/
theorem pow_mul_norm_fourier_le_integral_norm_iteratedFDeriv {N : ℕ}
    (hf : ∀ n < N, Differentiable ℝ (iteratedFDeriv ℝ n f))
    (hf' : ∀ n ≤ N, Integrable (iteratedFDeriv ℝ n f)) (w : V) :
    (2 * π * ‖w‖) ^ N * ‖𝓕 f w‖ ≤ ∫ v, ‖iteratedFDeriv ℝ N f v‖ := by
  have key := congrFun (Real.fourier_iteratedFDeriv_of_differentiable hf hf') w
  have hle : ‖𝓕 (iteratedFDeriv ℝ N f) w (fun _ ↦ w)‖ ≤
      (∫ v, ‖iteratedFDeriv ℝ N f v‖) * ‖w‖ ^ N := by
    refine ((𝓕 (iteratedFDeriv ℝ N f) w).le_opNorm _).trans ?_
    rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
    gcongr
    exact Real.norm_fourier_le_integral_norm _ _
  have heq : ‖𝓕 (iteratedFDeriv ℝ N f) w (fun _ ↦ w)‖ =
      (2 * π * ‖w‖) ^ N * ‖𝓕 f w‖ * ‖w‖ ^ N := by
    rw [key, VectorFourier.fourierPowSMulRight_apply]
    simp only [neg_apply, Finset.prod_const, Finset.card_univ, Fintype.card_fin, norm_smul,
      norm_pow, norm_neg, Complex.norm_mul, Complex.norm_ofNat, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos pi_pos, Complex.norm_I, mul_one]
    rw [innerSL_apply_apply, real_inner_self_eq_norm_sq, abs_of_nonneg (by positivity)]
    ring
  rcases eq_or_ne (‖w‖ ^ N) 0 with h | h
  · obtain ⟨hw, hN⟩ := pow_eq_zero_iff'.mp h
    rw [hw, mul_zero, zero_pow hN, zero_mul]
    exact integral_nonneg fun _ ↦ norm_nonneg _
  · exact le_of_mul_le_mul_right (heq ▸ hle) (lt_of_le_of_ne (by positivity) (Ne.symm h))

open MeasureTheory Real in
/-- **Explicit decay of the Fourier transform.** If `f` is `C^N`, its closed support `tsupport f`
is contained in any set `S` of finite outer volume, and its derivatives of order at most `N` are
bounded by `C`, then
`(1 + ‖w‖) ^ N ‖𝓕 f w‖ ≤ 2 ^ N * (C * vol(S))`. The constant depends on `f` only through `C`
and `S`, so the bound is uniform over families of functions with common such data. -/
theorem one_add_norm_pow_mul_norm_fourier_le_of_tsupport_subset {N : ℕ} (hf : ContDiff ℝ N f)
    {S : Set V} (hS' : volume S ≠ ⊤) (hfS : tsupport f ⊆ S) {C : ℝ}
    (hC : ∀ p ≤ N, ∀ x, ‖iteratedFDeriv ℝ p f x‖ ≤ C) (w : V) :
    (1 + ‖w‖) ^ N * ‖𝓕 f w‖ ≤ 2 ^ N * (C * volume.real S) := by
  have hC0 : 0 ≤ C := (norm_nonneg (iteratedFDeriv ℝ 0 f 0)).trans
    (hC 0 (Nat.zero_le _) 0)
  have hT : MeasurableSet (tsupport f) := (isClosed_tsupport f).measurableSet
  have hT' : volume (tsupport f) ≠ ⊤ := measure_ne_top_of_subset hfS hS'
  suffices h : (1 + ‖w‖) ^ N * ‖𝓕 f w‖ ≤ 2 ^ N * (C * volume.real (tsupport f)) by
    exact h.trans (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (measureReal_mono hfS hS') hC0) (by positivity))
  have hbound (p : ℕ) (hp : p ≤ N) (x : V) :
      ‖iteratedFDeriv ℝ p f x‖ ≤ (tsupport f).indicator (fun _ ↦ C) x := by
    by_cases hx : x ∈ tsupport f
    · simpa [hx] using hC p hp x
    · rw [Set.indicator_of_notMem hx, Function.notMem_support.1
        fun h ↦ hx (support_iteratedFDeriv_subset p h), norm_zero]
  have hind : Integrable ((tsupport f).indicator fun _ ↦ C) := (integrable_indicator_iff hT).2
    (integrableOn_const hT')
  have hint : ∀ p ≤ N, Integrable (iteratedFDeriv ℝ p f) := fun p hp ↦
    hind.mono' (hf.continuous_iteratedFDeriv (by exact_mod_cast hp)).aestronglyMeasurable
      (ae_of_all _ (hbound p hp))
  have hle : ∀ p ≤ N, ∫ x, ‖iteratedFDeriv ℝ p f x‖ ≤ C * volume.real (tsupport f) := fun p hp ↦ by
    refine (integral_mono (hint p hp).norm hind (hbound p hp)).trans_eq ?_
    rw [integral_indicator_const _ hT, smul_eq_mul, mul_comm]
  have h0 : ‖𝓕 f w‖ ≤ C * volume.real (tsupport f) :=
    (norm_fourier_le_integral_norm f w).trans (by simpa using hle 0 (Nat.zero_le _))
  rcases le_total ‖w‖ 1 with hw | hw
  · have h2 : (1 + ‖w‖) ^ N ≤ 2 ^ N := by gcongr; linarith
    exact mul_le_mul h2 h0 (norm_nonneg _) (by positivity)
  · have hN := (pow_mul_norm_fourier_le_integral_norm_iteratedFDeriv
      (fun n hn ↦ hf.differentiable_iteratedFDeriv (by exact_mod_cast hn)) hint w).trans
      (hle N le_rfl)
    calc (1 + ‖w‖) ^ N * ‖𝓕 f w‖ ≤ (2 * ‖w‖) ^ N * ‖𝓕 f w‖ := by
          gcongr
          linarith
      _ = 2 ^ N * (‖w‖ ^ N * ‖𝓕 f w‖) := by ring
      _ ≤ 2 ^ N * ((2 * π * ‖w‖) ^ N * ‖𝓕 f w‖) := by
          gcongr
          nlinarith [two_le_pi]
      _ ≤ 2 ^ N * (C * volume.real (tsupport f)) := by gcongr

end TauCeti

namespace TauCeti

open MeasureTheory ComplexConjugate

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V]

/-- The Fourier transform of a conjugate-symmetric function has vanishing imaginary part.
If the defining integral diverges, both sides are Mathlib's default value `0`. -/
theorem fourier_im_eq_zero_of_map_neg_eq_conj (F : V → ℂ)
    (hsymm : ∀ v : V, F (-v) = conj (F v)) (ξ : V) :
    (𝓕 F ξ).im = 0 := by
  rw [Real.fourier_eq]
  have hconj : conj (∫ v, Real.fourierChar (-inner ℝ v ξ) • F v) =
      ∫ v, Real.fourierChar (-inner ℝ v ξ) • F v := by
    rw [← integral_conj]
    have hc : ∀ t : ℝ, conj ((Real.fourierChar t : ℂ)) = (Real.fourierChar (-t) : ℂ) := by
      intro t
      rw [Real.fourierChar_apply, Real.fourierChar_apply, ← Complex.exp_conj]
      congr 1
      simp only [map_mul, Complex.conj_ofReal, Complex.conj_I]
      push_cast
      ring
    have hpt : ∀ v : V, conj (Real.fourierChar (-inner ℝ v ξ) • F v) =
        Real.fourierChar (-inner ℝ (-v) ξ) • F (-v) := by
      intro v
      rw [Circle.smul_def, Circle.smul_def, smul_eq_mul, smul_eq_mul, map_mul, ← hsymm v, hc]
      simp [inner_neg_left]
    simp_rw [hpt]
    exact integral_neg_eq_self (fun v => Real.fourierChar (-inner ℝ v ξ) • F v) volume
  have him := congrArg Complex.im hconj
  simp only [Complex.conj_im] at him
  linarith

/-- The Fourier transform of a conjugate-symmetric function is real. -/
theorem fourier_eq_re_of_map_neg_eq_conj (F : V → ℂ)
    (hsymm : ∀ v : V, F (-v) = conj (F v)) (ξ : V) :
    𝓕 F ξ = ((𝓕 F ξ).re : ℂ) := by
  refine Complex.ext (by simp) ?_
  simp [fourier_im_eq_zero_of_map_neg_eq_conj F hsymm ξ]

end TauCeti
