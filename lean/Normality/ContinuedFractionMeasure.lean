module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.MeasureTheory.Function.Floor
public import Mathlib.MeasureTheory.Measure.WithDensity

@[expose] public section

/-!
# Gauss measure and continued-fraction cylinders

The probability calculation and equivalence with restricted Lebesgue measure
are inputs to the almost-everywhere continued-fraction normality theorem.
-/

open MeasureTheory Set
open scoped ENNReal

namespace Normality

/-- The Gauss map, defined at zero by `T 0 = 0` through the real inverse. -/
noncomputable def gaussMap (x : ℝ) : ℝ := Int.fract (x⁻¹)

/-- The digit read at the current point of the Gauss orbit. -/
noncomputable def gaussDigit (x : ℝ) : ℕ := ⌊x⁻¹⌋₊

theorem measurable_gaussMap : Measurable gaussMap :=
  measurable_id.inv.fract

theorem gaussMap_mem_unitInterval (x : ℝ) : gaussMap x ∈ Ico 0 1 :=
  ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩

theorem measurable_gaussDigit : Measurable gaussDigit :=
  measurable_id.inv.nat_floor

/-- The continued-fraction cylinder associated to a finite word of digits. -/
def continuedFractionCylinder (w : List ℕ) : Set ℝ :=
  Icc 0 1 ∩ ⋂ i : Fin w.length, {x | gaussDigit (gaussMap^[i.val] x) = w.get i}

theorem measurableSet_continuedFractionCylinder (w : List ℕ) :
    MeasurableSet (continuedFractionCylinder w) := by
  refine measurableSet_Icc.inter (MeasurableSet.iInter fun i => ?_)
  exact (measurable_gaussDigit.comp (measurable_gaussMap.iterate i.val))
    (measurableSet_singleton (w.get i))

/-- The density of Gauss measure on the unit interval. -/
noncomputable def gaussDensity (x : ℝ) : ℝ :=
  (Real.log 2)⁻¹ * (1 + x)⁻¹

private theorem gaussDensity_pos {x : ℝ} (hx : 0 ≤ x) : 0 < gaussDensity x := by
  unfold gaussDensity
  exact mul_pos (inv_pos.mpr (Real.log_pos (by norm_num))) (inv_pos.mpr (by positivity))

/-- Gauss measure on the real line, supported on the unit interval. -/
noncomputable def gaussMeasure : Measure ℝ :=
  (volume.restrict (Icc 0 1)).withDensity (fun x => ENNReal.ofReal (gaussDensity x))

theorem gaussMeasure_absolutelyContinuous :
    gaussMeasure ≪ volume.restrict (Icc 0 1) :=
  withDensity_absolutelyContinuous _ _

theorem restrict_volume_absolutelyContinuous_gaussMeasure :
    volume.restrict (Icc (0 : ℝ) 1) ≪ gaussMeasure := by
  unfold gaussMeasure
  apply withDensity_absolutelyContinuous'
  · exact (ENNReal.measurable_ofReal.comp
      ((measurable_const.add measurable_id).inv.const_mul (Real.log 2)⁻¹)).aemeasurable
  · filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Icc]
      with x hx
    exact ne_of_gt (ENNReal.ofReal_pos.mpr (gaussDensity_pos hx.1))

/-- Gauss mass of a subinterval of the unit interval, including endpoints. -/
theorem gaussMeasure_Icc {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    gaussMeasure (Icc a b) = ENNReal.ofReal
      ((Real.log 2)⁻¹ * Real.log ((1 + b) / (1 + a))) := by
  have hsub : Icc a b ⊆ Icc 0 1 := Icc_subset_Icc ha hb
  have hcont : ContinuousOn gaussDensity (Icc a b) := by
    unfold gaussDensity
    refine continuousOn_const.mul ((continuousOn_const.add continuousOn_id).inv₀ ?_)
    intro x hx
    exact ne_of_gt (add_pos_of_pos_of_nonneg zero_lt_one (ha.trans hx.1))
  have hint : Integrable gaussDensity (volume.restrict (Icc a b)) :=
    hcont.integrableOn_compact isCompact_Icc
  have hpos : 0 ≤ᵐ[volume.restrict (Icc a b)] gaussDensity := by
    filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Icc]
      with x hx
    exact (gaussDensity_pos (ha.trans hx.1)).le
  rw [gaussMeasure, withDensity_apply _ measurableSet_Icc,
    Measure.restrict_restrict_of_subset hsub,
    ← ofReal_integral_eq_lintegral_ofReal hint hpos, integral_Icc_eq_integral_Ioc,
    ← intervalIntegral.integral_of_le hab]
  unfold gaussDensity
  have hb₀ : 0 ≤ b := ha.trans hab
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_add_left (fun y : ℝ => y⁻¹),
    integral_inv_of_pos (show 0 < 1 + a by positivity) (show 0 < 1 + b by positivity)]

/-- The density integrates to one over the unit interval. -/
theorem gaussMeasure_univ : gaussMeasure Set.univ = 1 := by
  rw [gaussMeasure, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    ← Measure.restrict_restrict_of_subset (subset_rfl : Icc (0 : ℝ) 1 ⊆ Icc 0 1),
    ← withDensity_apply _ measurableSet_Icc, ← gaussMeasure]
  rw [gaussMeasure_Icc le_rfl zero_le_one le_rfl]
  norm_num [show Real.log 2 ≠ 0 from ne_of_gt (Real.log_pos (by norm_num))]

instance : IsProbabilityMeasure gaussMeasure := ⟨gaussMeasure_univ⟩

end Normality
