module

public import Normality.Borel
public import Normality.GaussMeasurePreserving
public import Mathlib.Dynamics.BirkhoffSum.Average

@[expose] public section

namespace Normality

open Filter MeasureTheory Set
open scoped Topology

/-- The continued-fraction digits obtained by iteration of the Gauss map. -/
noncomputable def continuedFractionDigit (x : ℝ) (n : ℕ) : ℕ :=
  gaussDigit (gaussMap^[n] x)

theorem irrational_gaussMap {x : ℝ} (hx : Irrational x) : Irrational (gaussMap x) := by
  unfold gaussMap Int.fract
  exact hx.inv.sub_intCast _

theorem continuedFractionDigit_pos {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1)
    (hxirr : Irrational x) (n : ℕ) : 0 < continuedFractionDigit x n := by
  have hy : (gaussMap^[n]) x ∈ Ioo (0 : ℝ) 1 ∧ Irrational ((gaussMap^[n]) x) := by
    induction n with
    | zero => exact ⟨hx, hxirr⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      have hv := gaussMap_mem_unitInterval ((gaussMap^[n]) x)
      have hirr := irrational_gaussMap ih.2
      exact ⟨⟨lt_of_le_of_ne hv.1 hirr.ne_zero.symm, hv.2⟩, hirr⟩
  change 1 ≤ ⌊((gaussMap^[n]) x)⁻¹⌋₊
  apply Nat.le_floor
  simpa only [Nat.cast_one] using ((one_lt_inv₀ hy.1.1).2 hy.1.2).le

/-- Counts occurrences of a fixed word at Gauss-orbit starts below the cutoff. -/
noncomputable def continuedFractionCount (x : ℝ) (w : List ℕ) (N : ℕ) : ℕ :=
  open Classical in
  ((Finset.range N).filter (fun n => (gaussMap^[n]) x ∈ continuedFractionCylinder w)).card

theorem mem_continuedFractionCylinder_iterate_iff {x : ℝ} (hx : x ∈ Icc 0 1)
    (w : List ℕ) (n : ℕ) :
    (gaussMap^[n]) x ∈ continuedFractionCylinder w ↔
      ∀ i : Fin w.length, continuedFractionDigit x (n + i.val) = w.get i := by
  have hn : (gaussMap^[n]) x ∈ Icc (0 : ℝ) 1 := by
    cases n with
    | zero => exact hx
    | succ n =>
      rw [Function.iterate_succ_apply']
      exact Ico_subset_Icc_self (gaussMap_mem_unitInterval _)
  simp only [continuedFractionCylinder, mem_inter_iff, hn, true_and, mem_iInter,
    mem_ofPred_eq, continuedFractionDigit]
  simp only [Nat.add_comm n _, Function.iterate_add_apply]

/-- Cylinder frequencies are exactly the Birkhoff averages of cylinder
indicators, including the zero-length prefix. -/
theorem birkhoffAverage_continuedFractionCylinder (x : ℝ) (w : List ℕ) (N : ℕ) :
    birkhoffAverage ℝ gaussMap ((continuedFractionCylinder w).indicator (fun _ => (1 : ℝ))) N x =
      (continuedFractionCount x w N : ℝ) / (N : ℝ) := by
  classical
  rw [birkhoffAverage, birkhoffSum, smul_eq_mul, div_eq_inv_mul, continuedFractionCount,
    ← Finset.sum_boole]
  simp only [indicator_apply]

/-- Continued-fraction normality for an irrational point of the unit interval,
using Gauss cylinder masses as the target frequencies. -/
def isContinuedFractionNormal (x : ℝ) : Prop :=
  x ∈ Ioo (0 : ℝ) 1 ∧ Irrational x ∧
    ∀ w : List ℕ, (∀ d ∈ w, 0 < d) →
      Tendsto (fun N : ℕ => (continuedFractionCount x w N : ℝ) / (N : ℝ)) atTop
        (nhds (gaussMeasure.real (continuedFractionCylinder w)))

private theorem ae_gaussMeasure_irrational : ∀ᵐ x ∂gaussMeasure, Irrational x := by
  apply gaussMeasure_absolutelyContinuous.ae_le
  apply (Measure.absolutelyContinuous_of_le Measure.restrict_le_self).ae_le
  exact measure_eq_zero_iff_ae_notMem.1
    ((Set.countable_range ((↑) : ℚ → ℝ)).measure_zero volume)

/-- An almost-everywhere frequency theorem for each fixed positive word
gives jointly absolutely and continued-fraction normal points. -/
theorem exists_absolutelyNormal_and_continuedFractionNormal_of_cylinderLimits
    (h : ∀ w : List ℕ, (∀ d ∈ w, 0 < d) →
      ∀ᵐ x ∂gaussMeasure, Tendsto
        (fun N : ℕ => (continuedFractionCount x w N : ℝ) / (N : ℝ)) atTop
        (nhds (gaussMeasure.real (continuedFractionCylinder w)))) :
    ∃ x : ℝ, isAbsolutelyNormal x ∧ isContinuedFractionNormal x := by
  have hwords : ∀ᵐ x ∂gaussMeasure, ∀ w : List ℕ, (∀ d ∈ w, 0 < d) →
      Tendsto (fun N : ℕ => (continuedFractionCount x w N : ℝ) / (N : ℝ)) atTop
        (nhds (gaussMeasure.real (continuedFractionCylinder w))) := by
    apply ae_all_iff.2
    intro w
    by_cases hw : ∀ d ∈ w, 0 < d
    · exact (h w hw).mono fun _ hx _ => hx
    · exact Eventually.of_forall fun _ hpos => (hw hpos).elim
  have habs : ∀ᵐ x ∂gaussMeasure, isAbsolutelyNormal x :=
    gaussMeasure_absolutelyContinuous.ae_le
      ((Measure.absolutelyContinuous_of_le Measure.restrict_le_self).ae_le ae_isAbsolutelyNormal)
  refine (show ∀ᵐ x ∂gaussMeasure, isAbsolutelyNormal x ∧ isContinuedFractionNormal x by
    filter_upwards [habs, ae_gaussMeasure_Ico, ae_gaussMeasure_irrational, hwords]
      with x hx hI hirr hw
    exact ⟨hx, ⟨lt_of_le_of_ne hI.1 hirr.ne_zero.symm, hI.2⟩, hirr, hw⟩).exists

end Normality
