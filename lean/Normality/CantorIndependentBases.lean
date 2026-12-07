module

public import Normality.CantorSecondMoment
public import Normality.MetricPowerDecay
public import Normality.FourierLimits

@[expose] public section

namespace Normality

open Filter Finset MeasureTheory
open scoped Topology

/-- Under Cassels's fair ternary law, the normalized Weyl sums at a
fixed positive frequency vanish along all prefixes almost surely. -/
theorem ae_cantorMeasure01_weyl {b : RadixBase}
    (hb : ¬ commonBasePower b ⟨3, by decide⟩) (h : ℕ) (hh : 0 < h) :
    ∀ᵐ x ∂cantorMeasure01, Tendsto (fun N : ℕ =>
      (∑ j ∈ range N, polynomialPhase ((h : ℝ)*(b.val : ℝ)^j*x))/(N : ℂ)) atTop (𝓝 0) := by
  obtain ⟨ε, C, hε, hC, hm⟩ := cantor_weyl_secondMoment_le hb h hh
  exact ae_tendsto_complexPrefixMean_of_secondMoment_power cantorMeasure01
    (fun j x => polynomialPhase ((h : ℝ)*(b.val : ℝ)^j*x))
    (fun j => by unfold polynomialPhase; fun_prop)
    (fun _ _ => (norm_polynomialPhase _).le) hC hε hm

/-- Cassels's fair zero-one ternary law is almost surely normal in a
fixed base multiplicatively independent of three. -/
theorem ae_isNormalReal_cantorMeasure01_of_independent {b : RadixBase}
    (hb : ¬ commonBasePower b ⟨3, by decide⟩) :
    ∀ᵐ x ∂cantorMeasure01, isNormalReal b.val x := by
  have hall : ∀ᵐ x ∂cantorMeasure01, ∀ t : ℕ, 0 < t →
      Tendsto (fun N : ℕ =>
        (∑ j ∈ range N, polynomialPhase ((t : ℝ)*(b.val : ℝ)^j*x))/(N : ℂ)) atTop (𝓝 0) :=
    ae_all_iff.mpr fun t => by
      by_cases ht : 0 < t
      · exact (ae_cantorMeasure01_weyl hb t ht).mono fun _ h _ => h
      · exact Eventually.of_forall fun _ hh => (ht hh).elim
  filter_upwards [hall] with x hx
  apply (isNormalReal_iff_isUniformlyDistributedCircle_power b.property x).mpr
  apply (isUniformlyDistributedCircle_iff_fourier_average _).mpr
  have hp (h : ℤ) (j : ℕ) : fourier h (b.val^j • (x : UnitAddCircle)) =
      polynomialPhase ((h : ℝ)*(b.val : ℝ)^j*x) := by
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul, fourier_coe_apply]
    simp only [polynomialPhase, Complex.ofReal_one, div_one, Nat.cast_pow]
    congr 1
    push_cast
    ring
  have ht (t : ℕ) (ht : 0 < t) : Tendsto (fun N : ℕ =>
      (∑ j ∈ range N, fourier (t : ℤ) (b.val^j • (x : UnitAddCircle)))/(N : ℂ))
      atTop (𝓝 0) := by
    simpa only [hp, Int.cast_natCast] using hx t ht
  intro h hh
  obtain hneg | hpos := lt_or_gt_of_ne hh
  · let t := h.natAbs
    have htpos : 0 < t := Int.natAbs_pos.mpr hh
    have he : h = -(t : ℤ) := by
      dsimp [t]
      omega
    rw [he, tendsto_zero_iff_norm_tendsto_zero]
    have h := tendsto_zero_iff_norm_tendsto_zero.mp (ht t htpos)
    simpa only [fourier_neg, ← map_sum, norm_div, Complex.norm_conj] using h
  · obtain ⟨t, rfl⟩ := Int.eq_ofNat_of_zero_le hpos.le
    exact ht t (by exact_mod_cast hpos)

/-- Almost every point of the usual Cantor measure is normal
simultaneously in all integer bases multiplicatively independent of three. -/
theorem ae_isNormalReal_cantorMeasure02_independent :
    ∀ᵐ x ∂cantorMeasure02, ∀ b : RadixBase,
      ¬ commonBasePower b ⟨3, by decide⟩ → isNormalReal b.val x := by
  apply ae_all_iff.mpr
  intro b
  by_cases hb : ¬ commonBasePower b ⟨3, by decide⟩
  · exact ((ae_isNormalReal_cantorMeasure02_iff b.property).mpr
      (ae_isNormalReal_cantorMeasure01_of_independent hb)).mono fun _ h _ => h
  · exact Eventually.of_forall fun _ h => (hb h).elim

end Normality
