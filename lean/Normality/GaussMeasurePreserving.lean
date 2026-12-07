module

public import Normality.GaussInvariance
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Order

@[expose] public section

namespace Normality

open MeasureTheory Set

private theorem measure_Ico_clip (μ : Measure ℝ)
    (hμ : ∀ᵐ x ∂μ, x ∈ Ico (0 : ℝ) 1) (a b : ℝ) :
    μ (Ico a b) = μ (Ico (max a 0) (min b 1)) := by
  rw [← Ico_inter_Ico (a₁ := a) (b₁ := b) (a₂ := 0) (b₂ := 1)]
  apply measure_congr
  filter_upwards [hμ] with x hx
  exact propext ⟨fun h => ⟨h, hx⟩, And.left⟩

/-- The Gauss map preserves the probability measure whose density on the
unit interval is proportional to `1 / (1 + x)`. -/
theorem measurePreserving_gaussMap : MeasurePreserving gaussMap gaussMeasure gaussMeasure := by
  refine ⟨measurable_gaussMap, ?_⟩
  let μ := gaussMeasure.map gaussMap
  have hμ : ∀ᵐ x ∂μ, x ∈ Ico (0 : ℝ) 1 :=
    (ae_map_iff measurable_gaussMap.aemeasurable measurableSet_Ico).2
      (Filter.Eventually.of_forall gaussMap_mem_unitInterval)
  change μ = gaussMeasure
  apply Measure.ext_of_Ico_finite
  · exact Measure.map_apply measurable_gaussMap MeasurableSet.univ
  · intro a b _
    rw [measure_Ico_clip μ hμ a b, measure_Ico_clip gaussMeasure ae_gaussMeasure_Ico a b]
    by_cases h : max a 0 ≤ min b 1
    · change (gaussMeasure.map gaussMap) (Ico _ _) = gaussMeasure (Ico _ _)
      rw [Measure.map_apply measurable_gaussMap measurableSet_Ico]
      exact gaussMeasure_preimage_Ico (le_max_right _ _) h (min_le_right _ _)
    · simp [Ico_eq_empty_of_le (le_of_not_ge h)]

end Normality
