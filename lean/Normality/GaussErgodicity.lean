module

public import Normality.GaussBranchGeometry
public import Normality.GaussErgodicCriterion
public import Mathlib.MeasureTheory.Covering.DensityTheorem
public import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

@[expose] public section

namespace Normality

open Filter Set MeasureTheory
open scoped ENNReal Topology

private theorem gaussBranch_mem_Ioo (w : List ℕ) {x : ℝ} (hx : x ∈ Ioo 0 1) :
    gaussBranch w x ∈ Ioo 0 1 := by
  induction w with
  | nil => exact hx
  | cons n w ih =>
    have hh : 1 < (n : ℝ) + 1 + gaussBranch w x := by
      linarith [Nat.cast_nonneg (α := ℝ) n, ih.1]
    exact ⟨inv_pos.mpr (by linarith), inv_lt_one_of_one_lt₀ hh⟩

private theorem gaussMap_gaussBranch_cons (n : ℕ) (w : List ℕ) {x : ℝ}
    (hx : x ∈ Ioo 0 1) : gaussMap (gaussBranch (n :: w) x) = gaussBranch w x := by
  unfold gaussMap
  rw [gaussBranch, inv_inv]
  apply Int.fract_eq_iff.2
  have hy := gaussBranch_mem_Ioo w hx
  refine ⟨hy.1.le, hy.2, (n : ℤ) + 1, ?_⟩
  push_cast
  ring

private theorem iterate_gaussMap_gaussBranch (w : List ℕ) {x : ℝ} (hx : x ∈ Ioo 0 1) :
    (gaussMap^[w.length]) (gaussBranch w x) = x := by
  induction w with
  | nil => rfl
  | cons n w ih =>
    rw [List.length_cons, Function.iterate_succ_apply, gaussMap_gaussBranch_cons n w hx]
    exact ih

private theorem exists_gaussBranch (x : ℝ) (hx : x ∈ Ioo 0 1) (hirr : Irrational x)
    (N : ℕ) : ∃ (w : List ℕ) (y : ℝ), w.length = N ∧ y ∈ Ioo 0 1 ∧ gaussBranch w y = x := by
  induction N generalizing x with
  | zero => exact ⟨[], x, rfl, hx, rfl⟩
  | succ N ih =>
    have hg := gaussMap_mem_unitInterval x
    have hirrg := irrational_gaussMap hirr
    have hg' : gaussMap x ∈ Ioo 0 1 := ⟨lt_of_le_of_ne hg.1 hirrg.ne_zero.symm, hg.2⟩
    obtain ⟨w, y, hw, hy, he⟩ := ih (gaussMap x) hg' hirrg
    let d := ⌊x⁻¹⌋₊
    have hp := inv_pos.mpr hx.1
    have hd : 1 ≤ d := Nat.le_floor (by simpa using ((one_lt_inv₀ hx.1).2 hx.2).le)
    let n := d - 1
    have hn : (n : ℝ) + 1 = (d : ℝ) := by
      exact_mod_cast Nat.sub_add_cancel hd
    have hfrac : gaussMap x = x⁻¹ - (d : ℝ) := by
      unfold gaussMap Int.fract
      rw [← natCast_floor_eq_intCast_floor hp.le]
    refine ⟨n :: w, y, by simpa using congrArg Nat.succ hw, hy, ?_⟩
    rw [gaussBranch, he, hn, hfrac]
    rw [show (d : ℝ) + (x⁻¹ - (d : ℝ)) = x⁻¹ by ring, inv_inv]

/-- An invariant set of positive volume inside the unit interval forces
a uniform positive proportion of that set in arbitrarily small balls
around every irrational in the interval. -/
private theorem invariant_gauss_density_bound {A : Set ℝ}
    (hA : MeasurableSet A) (hinv : gaussMap ⁻¹' A = A)
    {x : ℝ} (hx : x ∈ Ioo 0 1) (hirr : Irrational x) :
    ∃ l : ℕ → ℝ, (∀ N, 0 < l N) ∧ Tendsto l atTop (𝓝[>] 0) ∧
      ∀ N, (l N / 4) * (volume.real (A ∩ Ioo 0 1)) ≤
        volume.real (A ∩ Metric.closedBall x (l N)) := by
  classical
  have heach (N : ℕ) : ∃ r : ℝ, 0 < r ∧ r ≤ 1 / ((N + 1 : ℕ) : ℝ)^2 ∧
      (r / 4) * volume.real (A ∩ Ioo 0 1) ≤
        volume.real (A ∩ Metric.closedBall x r) := by
    obtain ⟨w, y, hw, hy, he⟩ := exists_gaussBranch x hx hirr (N + 1)
    obtain ⟨r, hr, hsmall, hdist, hvol⟩ := gaussBranch_geometry w
    refine ⟨r, hr, by simpa only [hw] using hsmall (by omega), ?_⟩
    have hstay (z : ℝ) : gaussMap z ∈ A ↔ z ∈ A := by
      change z ∈ gaussMap ⁻¹' A ↔ z ∈ A
      rw [hinv]
    have hiter (n : ℕ) (z : ℝ) : (gaussMap^[n]) z ∈ A ↔ z ∈ A := by
      induction n generalizing z with
      | zero => rfl
      | succ n ih => rw [Function.iterate_succ_apply, ih, hstay]
    have himg : gaussBranch w '' (A ∩ Ioo (0 : ℝ) 1) ⊆ A ∩ Metric.closedBall x r := by
      rintro z ⟨u, ⟨huA, hu⟩, rfl⟩
      constructor
      · apply (hiter w.length _).1
        rwa [iterate_gaussMap_gaussBranch w hu]
      · have hh := (hdist u (Ioo_subset_Icc_self hu) y (Ioo_subset_Icc_self hy)).2
        rw [he] at hh
        have habs : |u - y| ≤ 1 := abs_le.2 ⟨by linarith [hu.1, hy.2], by linarith [hu.2, hy.1]⟩
        simpa only [Metric.mem_closedBall, Real.dist_eq] using
          hh.trans (mul_le_of_le_one_right hr.le habs)
    have ht := (hvol (A ∩ Ioo 0 1) (fun _ h => Ioo_subset_Icc_self h.2)
      (hA.inter measurableSet_Ioo)).trans (measure_mono himg)
    have hfin : volume (A ∩ Metric.closedBall x r) ≠ ⊤ :=
      ne_top_of_le_ne_top (by rw [Real.volume_closedBall]; exact ENNReal.ofReal_ne_top)
        (measure_mono inter_subset_right)
    have hreal := ENNReal.toReal_mono hfin ht
    simpa only [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity : 0 ≤ r / 4),
      measureReal_def] using hreal
  choose r hr hsmall hbound using heach
  refine ⟨r, hr, ?_, hbound⟩
  have hcast : Tendsto (fun N : ℕ => ((N + 1 : ℕ) : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)
  have hsq : Tendsto (fun N : ℕ => ((N+1 : ℕ) : ℝ)^2) atTop atTop := by
    refine tendsto_atTop.2 (fun a => ?_)
    filter_upwards [hcast.eventually_ge_atTop (max a 1)] with N hN
    have ha := (le_max_left a 1).trans hN
    have h1 := (le_max_right a 1).trans hN
    exact ha.trans (by nlinarith)
  have hlim : Tendsto (fun N : ℕ => 1 / ((N+1 : ℕ) : ℝ)^2) atTop (𝓝 0) := by
    simpa only [pow_two] using (tendsto_const_nhds (x := (1 : ℝ))).div_atTop hsq
  exact tendsto_nhdsWithin_iff.2 ⟨squeeze_zero (fun N => (hr N).le) hsmall hlim,
    Eventually.of_forall hr⟩

private theorem ae_gaussMeasure_Ioo : ∀ᵐ x ∂gaussMeasure, x ∈ Ioo (0 : ℝ) 1 := by
  have h0 : ∀ᵐ x ∂volume, x ≠ (0 : ℝ) := by simp [ae_iff]
  have h0g := gaussMeasure_absolutelyContinuous.ae_le
    ((Measure.absolutelyContinuous_of_le Measure.restrict_le_self).ae_le h0)
  filter_upwards [ae_gaussMeasure_Ico, h0g] with x hx hx0
  exact ⟨lt_of_le_of_ne hx.1 hx0.symm, hx.2⟩

private theorem positive_volume_of_positive_gaussMeasure {A : Set ℝ} (hA : gaussMeasure A ≠ 0) :
    volume (A ∩ Ioo 0 1) ≠ 0 := by
  intro h
  apply hA
  calc
    gaussMeasure A = gaussMeasure (A ∩ Ioo 0 1) := by
      apply measure_congr
      filter_upwards [ae_gaussMeasure_Ioo] with x hx
      exact propext ⟨fun h => ⟨h, hx⟩, And.left⟩
    _ = 0 := gaussMeasure_absolutelyContinuous
      (Measure.absolutelyContinuous_of_le Measure.restrict_le_self h)

theorem ergodic_gaussMap : Ergodic gaussMap gaussMeasure := by
  apply Ergodic.of_preimage_eq measurePreserving_gaussMap
  intro A hA hinv
  rw [eventuallyEmptyOrUniv_iff]
  by_cases ha : gaussMeasure A = 0
  · exact Or.inr (measure_eq_zero_iff_ae_notMem.1 ha)
  by_cases hc : gaussMeasure Aᶜ = 0
  · exact Or.inl (by simpa using (measure_eq_zero_iff_ae_notMem.1 hc))
  exfalso
  let S := Aᶜ ∩ Ioo (0 : ℝ) 1
  have hS : MeasurableSet S := hA.compl.inter measurableSet_Ioo
  have hSpos := positive_volume_of_positive_gaussMeasure hc
  have : (ae (volume.restrict S)).NeBot := ae_neBot.2 (fun h => by
    apply hSpos
    change volume S = 0
    rw [← Measure.restrict_apply_univ, h]
    simp)
  have hirr : ∀ᵐ x ∂volume.restrict S, Irrational x :=
    (Measure.absolutelyContinuous_of_le Measure.restrict_le_self).ae_le
      (measure_eq_zero_iff_ae_notMem.1
        ((Set.countable_range ((↑) : ℚ → ℝ)).measure_zero volume))
  have hden := IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div volume S 1
  obtain ⟨x, hx, hxi, hd⟩ := ((ae_restrict_mem hS).and (hirr.and hden)).exists
  obtain ⟨r, hr, hr0, hb⟩ := invariant_gauss_density_bound hA hinv hx.2 hxi
  have ht := hd (fun _ : ℕ => x) r hr0
    (Eventually.of_forall (fun N => Metric.mem_closedBall_self (by simpa using (hr N).le)))
  have htReal := (ENNReal.continuousAt_toReal (by simp : (1 : ℝ≥0∞) ≠ ⊤)).tendsto.comp ht
  have hmfin : volume (A ∩ Ioo 0 1) ≠ ⊤ :=
    ne_top_of_le_ne_top (by rw [Real.volume_Ioo]; exact ENNReal.ofReal_ne_top)
      (measure_mono inter_subset_right)
  have hmpos : 0 < volume.real (A ∩ Ioo 0 1) :=
    ENNReal.toReal_pos (positive_volume_of_positive_gaussMeasure ha) hmfin
  have hratio (N : ℕ) :
      (volume (S ∩ Metric.closedBall x (r N)) / volume (Metric.closedBall x (r N))).toReal ≤
        1 - volume.real (A ∩ Ioo 0 1) / 8 := by
    let B := Metric.closedBall x (r N)
    have hB : MeasurableSet B := Metric.isClosed_closedBall.measurableSet
    have hBfin : volume B ≠ ⊤ := by
      change volume (Metric.closedBall x (r N)) ≠ ⊤
      rw [Real.volume_closedBall]
      exact ENNReal.ofReal_ne_top
    have hdj : Disjoint (S ∩ B) (A ∩ B) := by
      refine Set.disjoint_left.2 ?_
      intro z hz hza
      exact hz.1.1 hza.1
    have hsub : (S ∩ B) ∪ (A ∩ B) ⊆ B := union_subset inter_subset_right inter_subset_right
    have hsum := measure_mono (μ := volume) hsub
    rw [measure_union hdj (hA.inter hB)] at hsum
    have hfinS := ne_top_of_le_ne_top hBfin (measure_mono (μ := volume) (inter_subset_right :
      S ∩ B ⊆ B))
    have hfinA := ne_top_of_le_ne_top hBfin (measure_mono (μ := volume) (inter_subset_right :
      A ∩ B ⊆ B))
    have hsumReal := ENNReal.toReal_mono hBfin hsum
    rw [ENNReal.toReal_add hfinS hfinA] at hsumReal
    change volume.real (S ∩ B) + volume.real (A ∩ B) ≤ volume.real B at hsumReal
    change (volume (S ∩ B) / volume B).toReal ≤ _
    rw [ENNReal.toReal_div]
    have hBr : volume.real B = 2 * r N := by
      change (volume (Metric.closedBall x (r N))).toReal = _
      rw [Real.volume_closedBall, ENNReal.toReal_ofReal (mul_nonneg (by norm_num) (hr N).le)]
    change volume.real (S ∩ B) / volume.real B ≤ _
    rw [hBr] at hsumReal ⊢
    have hp : 0 < 2 * r N := mul_pos (by norm_num) (hr N)
    apply (div_le_iff₀ hp).2
    have hBnd := hb N
    change (r N / 4) * volume.real (A ∩ Ioo 0 1) ≤ volume.real (A ∩ B) at hBnd
    nlinarith
  have hlim := le_of_tendsto htReal (Eventually.of_forall hratio)
  rw [ENNReal.toReal_one] at hlim
  linarith

/-- There exists a real number normal to every integer base and normal
in its continued-fraction expansion with respect to the Gauss law. -/
theorem exists_absolutelyNormal_and_continuedFractionNormal :
    ∃ x : ℝ, isAbsolutelyNormal x ∧ isContinuedFractionNormal x :=
  exists_absolutelyNormal_and_continuedFractionNormal_of_gaussErgodic ergodic_gaussMap

end Normality
