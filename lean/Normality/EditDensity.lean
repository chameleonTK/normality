module

public import Normality.EditBounds

@[expose] public section

/-!
# Normality under zero-density edits

For each fixed word, the finite window-to-edit bound makes the difference
in normalized counts tend to zero when edited coordinates have density zero.
-/

namespace Normality

open Filter
open scoped Topology

/-- A natural-number sequence has density zero when it is eventually bounded
by every positive constant times the prefix length. -/
def HasDensityZero (f : ℕ → ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ N : ℕ in atTop, (f N : ℝ) ≤ ε * N

/-- The eventual bound is equivalent to convergence of the normalized count. -/
theorem hasDensityZero_iff_tendsto (f : ℕ → ℕ) :
    HasDensityZero f ↔ Tendsto (fun N : ℕ => (f N : ℝ) / (N : ℝ)) atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  constructor
  · intro hf ε hε
    filter_upwards [hf (ε / 2) (by positivity), eventually_gt_atTop (0 : ℕ)] with N hN hpos
    have hNpos : (0 : ℝ) < N := by exact_mod_cast hpos
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)]
    exact ((div_le_iff₀ hNpos).2 hN).trans_lt (half_lt_self hε)
  · intro hf ε hε
    filter_upwards [hf ε hε, eventually_gt_atTop (0 : ℕ)] with N hN hpos
    have hNpos : (0 : ℝ) < N := by exact_mod_cast hpos
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at hN
    exact (div_lt_iff₀ hNpos).1 hN |>.le

/-- Enlarging the prefix cutoff by a fixed `k` preserves density zero when
the resulting count is still normalized by the original prefix length. -/
theorem HasDensityZero.shifted_cutoff {f : ℕ → ℕ} (hf : HasDensityZero f)
    (k : ℕ) : HasDensityZero (fun N => f (N + k)) := by
  intro ε hε
  have hhalf := hf (ε / 2) (by positivity)
  obtain ⟨N₀, hN₀⟩ := (eventually_atTop.1 hhalf)
  filter_upwards [eventually_ge_atTop (max N₀ k)] with N hN
  have hlarge : N₀ ≤ N := le_trans (le_max_left _ _) hN
  have hk : k ≤ N := le_trans (le_max_right _ _) hN
  have hcount := hN₀ (N + k) (by omega)
  have hkn : (k : ℝ) ≤ (N : ℝ) := by exact_mod_cast hk
  have hscale : (ε / 2) * ((N : ℝ) + (k : ℝ)) ≤ ε * N := by
    nlinarith [mul_nonneg hε.le (sub_nonneg.mpr hkn)]
  exact hcount.trans (by simpa only [Nat.cast_add] using hscale)

/-- The changed coordinates visible to starts below `N` have zero density,
provided the full disagreement set has ordinary zero density. -/
theorem tendsto_changedPositions_shifted_density_zero {b : ℕ} (x y : ℕ → Fin b)
    (hxy : HasDensityZero (fun N => (changedPositions x y N).card)) (k : ℕ) :
    Tendsto (fun N : ℕ => ((changedPositions x y (N + k)).card : ℝ) / (N : ℝ))
      atTop (𝓝 0) :=
  (hasDensityZero_iff_tendsto _).1 (hxy.shifted_cutoff k)

/-- Under zero-density edits, the normalized counts of any fixed word
converge to the same limit whenever either converges. -/
theorem tendsto_occurrenceFrequency_iff_of_densityZero_edits {b k : ℕ}
    (x y : ℕ → Fin b) (w : Fin k → Fin b) (L : ℝ)
    (hxy : HasDensityZero (fun N => (changedPositions x y N).card)) :
    Tendsto (fun N : ℕ => (occurrenceCount x w N : ℝ) / (N : ℝ)) atTop (𝓝 L) ↔
      Tendsto (fun N : ℕ => (occurrenceCount y w N : ℝ) / (N : ℝ)) atTop (𝓝 L) := by
  apply tendsto_iff_of_dist
  have herror :
      Tendsto (fun N : ℕ => (k : ℝ) * (((changedPositions x y (N + k)).card : ℝ) / N))
        atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_changedPositions_shifted_density_zero x y hxy k).const_mul
      (k : ℝ)
  refine squeeze_zero (fun _ => dist_nonneg) (fun N => ?_) herror
  have hbound := changedStarts_card_le_mul_changedPositions_card (k := k) x y N
  have hleft : occurrenceCount x w N ≤
      occurrenceCount y w N + k * (changedPositions x y (N + k)).card :=
    (occurrenceCount_le_add_changedStarts x y w N).trans (Nat.add_le_add_left hbound _)
  have hright : occurrenceCount y w N ≤
      occurrenceCount x w N + k * (changedPositions x y (N + k)).card := by
    refine (occurrenceCount_le_add_changedStarts y x w N).trans (Nat.add_le_add_left ?_ _)
    simpa only [changedStarts, ne_comm] using hbound
  have hleftReal : (occurrenceCount x w N : ℝ) ≤
      (occurrenceCount y w N : ℝ) + (k : ℝ) * ((changedPositions x y (N + k)).card : ℝ) := by
    exact_mod_cast hleft
  have hrightReal : (occurrenceCount y w N : ℝ) ≤
      (occurrenceCount x w N : ℝ) + (k : ℝ) * ((changedPositions x y (N + k)).card : ℝ) := by
    exact_mod_cast hright
  have hden : |(N : ℝ)| = (N : ℝ) := abs_of_nonneg (Nat.cast_nonneg N)
  rw [Real.dist_eq, ← sub_div, abs_div, hden, ← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Changing a zero-density set of coordinates preserves symbolic base-`b`
normality. The same bound transfers normality in either direction. -/
theorem isNormalStream_iff_of_densityZero_edits {b : ℕ} (x y : ℕ → Fin b)
    (hxy : HasDensityZero (fun N => (changedPositions x y N).card)) :
    isNormalStream b x ↔ isNormalStream b y := by
  simp only [isNormalStream]
  refine and_congr_right (fun _ => ?_)
  exact forall_congr' (fun k => forall_congr' (fun _ =>
    forall_congr' (fun w => tendsto_occurrenceFrequency_iff_of_densityZero_edits x y w _ hxy)))

end Normality
