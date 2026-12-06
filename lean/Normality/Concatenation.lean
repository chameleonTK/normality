module

public import Normality.PrefixInterpolation

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

/-- The error of a digit-mass-weighted average is at most the tolerance
on regular terms plus the total normalized weight of the exceptional terms. -/
theorem abs_weightedCount_sub_le_exceptionalMass (length count : ℕ → ℝ)
    {q ε : ℝ} (hq : q ∈ Set.Icc 0 1) (hε : 0 ≤ ε)
    (hcount : ∀ i, count i ∈ Set.Icc 0 (length i)) (N : ℕ) :
    |(∑ i ∈ Finset.range N, count i) - q * (∑ i ∈ Finset.range N, length i)| ≤
      ε * (∑ i ∈ Finset.range N, length i) +
        ∑ i ∈ (Finset.range N).filter (fun i => ε * length i < |count i - q * length i|),
          length i := by
  have hlength (i) := (hcount i).1.trans (hcount i).2
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_filter,
    ← Finset.sum_add_distrib]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  split_ifs with hi
  · have hq0 := mul_nonneg hq.1 (hlength i)
    have hq1 := mul_le_of_le_one_left (hlength i) hq.2
    have hterm : |count i - q * length i| ≤ length i := by
      apply abs_le.2
      exact ⟨by linarith [(hcount i).1], by linarith [(hcount i).2]⟩
    exact hterm.trans (le_add_of_nonneg_left (mul_nonneg hε (hlength i)))
  · simpa only [add_zero] using le_of_not_gt hi

/-- Vanishing exceptional digit mass for every positive tolerance
gives the expected normalized count at whole-concatenand cutoffs. -/
theorem tendsto_weightedCount_of_exceptionalMass (length count : ℕ → ℝ)
    {q : ℝ} (hq : q ∈ Set.Icc 0 1) (hcount : ∀ i, count i ∈ Set.Icc 0 (length i))
    (hpos : ∀ᶠ N : ℕ in atTop, 0 < ∑ i ∈ Finset.range N, length i)
    (hmass : ∀ ε > (0 : ℝ), Tendsto (fun N : ℕ =>
      (∑ i ∈ (Finset.range N).filter (fun i => ε * length i < |count i - q * length i|),
        length i) / (∑ i ∈ Finset.range N, length i)) atTop (𝓝 0)) :
    Tendsto (fun N : ℕ => (∑ i ∈ Finset.range N, count i) /
      (∑ i ∈ Finset.range N, length i)) atTop (𝓝 q) := by
  apply Metric.tendsto_atTop.2
  intro δ hδ
  have hδ2 : 0 < δ / 2 := by positivity
  have hm := (tendsto_order.1 (hmass (δ/2) hδ2)).2 _ hδ2
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.1 (hpos.and hm)
  refine ⟨N₀, fun N hN => ?_⟩
  obtain ⟨hD, hbad⟩ := hN₀ N hN
  let D := ∑ i ∈ Finset.range N, length i
  let C := ∑ i ∈ Finset.range N, count i
  have hdiv : C / D - q = (C - q * D) / D := by
    rw [sub_div, mul_div_cancel_right₀ _ (show D ≠ 0 from hD.ne')]
  rw [Real.dist_eq, hdiv, abs_div, abs_of_pos hD]
  have hbound := div_le_div_of_nonneg_right
    (abs_weightedCount_sub_le_exceptionalMass length count hq hδ2.le hcount N) hD.le
  rw [add_div, mul_div_cancel_right₀ _ hD.ne'] at hbound
  exact hbound.trans_lt (by linarith)

end Normality
