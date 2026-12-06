module

public import Normality.CircleIntervals
public import Mathlib.Dynamics.Ergodic.AddCircle
public import Mathlib.Dynamics.Ergodic.Extreme
public import Mathlib.MeasureTheory.Measure.Prokhorov

@[expose] public section

namespace Normality

open Filter MeasureTheory Set
open scoped BoundedContinuousFunction ENNReal Topology

local instance orbitDominationFactPosOne : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
local instance orbitDominationHaarProbability : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  ⟨UnitAddCircle.measure_univ⟩

/-- At every fixed nonnegative continuous test, empirical integrals
eventually satisfy the same finite domination bound up to any tolerance. -/
def EventuallyDominatesOrbitTests (z : ℕ → UnitAddCircle) (C : ℝ) : Prop :=
  ∀ f : UnitAddCircle →ᵇ ℝ, (∀ x, 0 ≤ f x) → ∀ ε > (0 : ℝ),
    ∀ᶠ N in atTop, (∫ x, f x ∂(empiricalSequenceMeasure z N : Measure UnitAddCircle)) ≤
      C * (∫ x, f x) + ε

private theorem absolutelyContinuous_of_boundedTests (μ : ProbabilityMeasure UnitAddCircle)
    {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ f : UnitAddCircle →ᵇ ℝ, (∀ x, 0 ≤ f x) →
        (∫ x, f x ∂(μ : Measure UnitAddCircle)) ≤ C * (∫ x, f x)) :
    (μ : Measure UnitAddCircle) ≪ volume := by
  refine Measure.AbsolutelyContinuous.mk fun s hs hs0 => ?_
  rw [hs.measure_eq_iSup_isCompact]
  simp only [ENNReal.iSup_eq_zero]
  intro K hKs hK
  have hK0 : volume K = 0 := measure_mono_null hKs hs0
  have hKm := hK.isClosed.measurableSet
  apply (measureReal_eq_zero_iff (μ := (μ : Measure UnitAddCircle))).1
  apply le_antisymm _ (by positivity)
  apply le_of_forall_pos_le_add
  intro δ hδ
  simp only [zero_add]
  let η := δ / (C + 1)
  have hη : 0 < η := div_pos hδ (by positivity)
  obtain ⟨U, hKU, hUo, hU⟩ := hK.exists_isOpen_lt_of_lt (μ := (volume : Measure UnitAddCircle))
    (ENNReal.ofReal η) (by rw [hK0]; exact ENNReal.ofReal_pos.mpr hη)
  obtain ⟨g, hgK, _, hgU, hg01⟩ := exists_continuousMap_one_of_isCompact_subset_isOpen hK hUo hKU
  let f : UnitAddCircle →ᵇ ℝ := ContinuousMap.equivBoundedOfCompact _ _ g
  have hf0 (x : UnitAddCircle) : 0 ≤ f x := (hg01 x).1
  have hKf (x : UnitAddCircle) : K.indicator (fun _ => (1 : ℝ)) x ≤ f x := by
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      exact le_of_eq (hgK hx).symm
    · rw [indicator_of_notMem hx]
      exact hf0 x
  have hfU (x : UnitAddCircle) : f x ≤ U.indicator (fun _ => (1 : ℝ)) x := by
    by_cases hx : x ∈ U
    · rw [indicator_of_mem hx]
      change g x ≤ (1 : ℝ)
      exact (hg01 x).2
    · rw [indicator_of_notMem hx]
      apply le_of_eq
      exact image_eq_zero_of_notMem_tsupport (fun hy => hx (hgU hy))
  have hUr : volume.real U ≤ η := by
    have hh := ENNReal.toReal_mono ENNReal.ofReal_ne_top hU.le
    simpa only [measureReal_def, ENNReal.toReal_ofReal hη.le] using hh
  calc
    (μ : Measure UnitAddCircle).real K =
        ∫ x, K.indicator (fun _ => (1 : ℝ)) x ∂(μ : Measure UnitAddCircle) :=
      (integral_indicator_one hKm).symm
    _ ≤ ∫ x, f x ∂(μ : Measure UnitAddCircle) :=
      integral_mono ((integrable_const _).indicator hKm) (f.integrable _) hKf
    _ ≤ C * (∫ x, f x) := h f hf0
    _ ≤ C * volume.real U := by
      rw [← integral_indicator_one hUo.measurableSet]
      exact mul_le_mul_of_nonneg_left
        (integral_mono (f.integrable _) ((integrable_const _).indicator hUo.measurableSet) hfU) hC
    _ ≤ C * η := mul_le_mul_of_nonneg_left hUr hC
    _ ≤ δ := by
      dsimp [η]
      rw [← mul_div_assoc]
      apply (div_le_iff₀ (by positivity : 0 < C + 1)).2
      linarith

/-- A fixed-base orbit is equidistributed when each of its weak
subsequential limits is absolutely continuous relative to circle Haar measure. -/
theorem isUniformlyDistributedCircle_of_absolutelyContinuous_limits {b : ℕ}
    (hb : 2 ≤ b) (x : UnitAddCircle)
    (h : ∀ (φ : ℕ → ℕ), Tendsto φ atTop atTop →
      ∀ μ : ProbabilityMeasure UnitAddCircle,
        Tendsto (fun n => empiricalSequenceMeasure (fun j => b ^ j • x) (φ n))
          atTop (𝓝 μ) → (μ : Measure UnitAddCircle) ≪ volume) :
    isUniformlyDistributedCircle (fun n => b ^ n • x) := by
  let haar : ProbabilityMeasure UnitAddCircle := ⟨volume, inferInstance⟩
  let orbit : ℕ → UnitAddCircle := fun n => b ^ n • x
  change Tendsto (empiricalSequenceMeasure orbit) atTop (𝓝 haar)
  apply tendsto_nhds_of_unique_mapClusterPt
  intro μ hμ
  obtain ⟨φ, hφμ, hφ⟩ := hμ.exists_seq_tendsto
  have hweak : Tendsto (fun n => empiricalSequenceMeasure orbit (φ n)) atTop (𝓝 μ) := hφμ
  have hiter (n : ℕ) : ((fun z : UnitAddCircle => b • z)^[n]) x = orbit n := by
    induction n with
    | zero => simp [orbit]
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      simp only [orbit, pow_succ', mul_smul]
  have hinv : MeasurePreserving (fun z : UnitAddCircle => b • z) (μ : Measure UnitAddCircle) μ := by
    apply measurePreserving_circleMul_of_tendsto_empiricalOrbitMeasure b x hφ μ
    simpa only [empiricalOrbitMeasure, hiter] using hweak
  have hac : (μ : Measure UnitAddCircle) ≪ volume := h φ hφ μ hweak
  apply ProbabilityMeasure.toMeasure_injective
  change (μ : Measure UnitAddCircle) = volume
  exact (AddCircle.ergodic_nsmul (show 1 < b by omega)).eq_of_absolutelyContinuous hinv hac

/-- An orbit with an eventual common bound on all nonnegative tests
is equidistributed under multiplication by a fixed base. -/
theorem isUniformlyDistributedCircle_of_eventuallyDominatesOrbitTests {b : ℕ}
    (hb : 2 ≤ b) (x : UnitAddCircle) {C : ℝ} (hC : 0 ≤ C)
    (h : EventuallyDominatesOrbitTests (fun n => b ^ n • x) C) :
    isUniformlyDistributedCircle (fun n => b ^ n • x) := by
  apply isUniformlyDistributedCircle_of_absolutelyContinuous_limits hb x
  intro φ hφ μ hweak
  apply absolutelyContinuous_of_boundedTests μ hC
  intro f hf
  apply le_of_forall_pos_le_add
  intro ε hε
  exact le_of_tendsto (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.1 hweak f)
    (hφ.eventually (h f hf ε hε))

end Normality
