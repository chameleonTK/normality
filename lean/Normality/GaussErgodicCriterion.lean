module

public import Normality.ContinuedFractionNormality
public import Normality.External.Birkhoff

@[expose] public section

namespace Normality

open Filter MeasureTheory Set
open scoped Topology

/-- Ergodicity of the Gauss map implies the fixed-word frequency limit,
using the checked pointwise ergodic theorem for a cylinder indicator. -/
theorem ae_continuedFractionCount_of_ergodic (h : Ergodic gaussMap gaussMeasure)
    (w : List ℕ) :
    ∀ᵐ x ∂gaussMeasure,
      Tendsto (fun N : ℕ => (continuedFractionCount x w N : ℝ) / (N : ℝ)) atTop
        (𝓝 (gaussMeasure.real (continuedFractionCylinder w))) := by
  have hw := measurableSet_continuedFractionCylinder w
  have hfi : Integrable ((continuedFractionCylinder w).indicator (fun _ => (1 : ℝ)))
      gaussMeasure := (integrable_const (1 : ℝ)).indicator hw
  have hav := FractalGeometry.Ergodic.birkhoff_ergodic h hfi
  have hmass : (∫ x, (continuedFractionCylinder w).indicator (fun _ => (1 : ℝ)) x ∂gaussMeasure) =
      gaussMeasure.real (continuedFractionCylinder w) := integral_indicator_one hw
  simpa only [birkhoffAverage_continuedFractionCylinder, hmass] using hav

/-- Joint absolute and continued-fraction normality follows from the
single remaining dynamical premise of Gauss-map ergodicity. -/
theorem exists_absolutelyNormal_and_continuedFractionNormal_of_gaussErgodic
    (h : Ergodic gaussMap gaussMeasure) :
    ∃ x : ℝ, isAbsolutelyNormal x ∧ isContinuedFractionNormal x :=
  exists_absolutelyNormal_and_continuedFractionNormal_of_cylinderLimits
    (fun w _ => ae_continuedFractionCount_of_ergodic h w)

end Normality
