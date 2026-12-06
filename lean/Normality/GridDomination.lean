module

public import Normality.OrbitDomination

@[expose] public section

namespace Normality

open Filter MeasureTheory Set
open scoped BoundedContinuousFunction ENNReal Topology

local instance gridDominationFactPosOne : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
local instance gridDominationHaarProbability : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  ⟨UnitAddCircle.measure_univ⟩

/-- The circle image of one cell in a fixed equal-spaced grid. -/
def circleGridCell (d : ℕ) (j : Fin d) : Set UnitAddCircle :=
  ((↑) : ℝ → UnitAddCircle) '' Ico ((j.val : ℝ) / d) (((j.val : ℝ) + 1) / d)

private theorem gridCell_bounds {d : ℕ} (hd : 1 < d) (j : Fin d) :
    0 ≤ (j.val : ℝ) / d ∧ (j.val : ℝ) / d < ((j.val : ℝ) + 1) / d ∧
      ((j.val : ℝ) + 1) / d ≤ 1 := by
  have hpos : 0 < (d : ℝ) := Nat.cast_pos.mpr (by omega)
  exact ⟨by positivity, div_lt_div_of_pos_right (lt_add_one _) hpos,
    (div_le_one hpos).2 (by exact_mod_cast Nat.succ_le_of_lt j.isLt)⟩

theorem measurableSet_circleGridCell {d : ℕ} (hd : 1 < d) (j : Fin d) :
    MeasurableSet (circleGridCell d j) := by
  change MeasurableSet (((↑) : ℝ → UnitAddCircle) '' Ico _ _)
  apply measurableSet_arc (gridCell_bounds hd j).2.1
  have hdiff : ((j.val : ℝ) + 1) / d - (j.val : ℝ) / d = 1 / d := by
    rw [← sub_div, add_sub_cancel_left]
  have hgt : 1 < (d : ℝ) := by exact_mod_cast hd
  have hsmall := (div_lt_one (zero_lt_one.trans hgt)).2 hgt
  linarith

theorem volume_circleGridCell {d : ℕ} (hd : 1 < d) (j : Fin d) :
    volume (circleGridCell d j) = ENNReal.ofReal (1 / d : ℝ) := by
  unfold circleGridCell
  rw [volume_arc (gridCell_bounds hd j).1 (gridCell_bounds hd j).2.2
      (measurableSet_circleGridCell hd j), ← sub_div, add_sub_cancel_left]

private theorem disjoint_circleGridCell {d : ℕ} (hd : 1 < d) {i j : Fin d}
    (hij : i ≠ j) : Disjoint (circleGridCell d i) (circleGridCell d j) := by
  apply Set.disjoint_left.2
  intro x hxi hxj
  have hx : x ∈ ((↑) : ℝ → UnitAddCircle) '' Ico (0 : ℝ) (0+1) := by
    rw [AddCircle.coe_image_Ico_eq]
    exact mem_univ _
  obtain ⟨y, hy, rfl⟩ := hx
  have hy' : y ∈ Ico (0 : ℝ) 1 := by simpa using hy
  have hi := (mem_arc_iff (gridCell_bounds hd i).1 (gridCell_bounds hd i).2.2 hy').1 hxi
  have hj := (mem_arc_iff (gridCell_bounds hd j).1 (gridCell_bounds hd j).2.2 hy').1 hxj
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr (by omega)
  rcases lt_or_gt_of_ne hij with he | he
  · have hval : i.val + 1 ≤ j.val := Nat.succ_le_of_lt he
    have hdiv : ((i.val : ℝ) + 1) / d ≤ (j.val : ℝ) / d :=
      div_le_div_of_nonneg_right (by exact_mod_cast hval) hdR.le
    exact (not_lt_of_ge (hdiv.trans hj.1)) hi.2
  · have hval : j.val + 1 ≤ i.val := Nat.succ_le_of_lt he
    have hdiv : ((j.val : ℝ) + 1) / d ≤ (i.val : ℝ) / d :=
      div_le_div_of_nonneg_right (by exact_mod_cast hval) hdR.le
    exact (not_lt_of_ge (hdiv.trans hi.1)) hj.2

/-- The same domination constant works on each fixed finite union of grid cells. -/
theorem eventually_gridUnion_mass_le {d : ℕ} (hd : 1 < d)
    (ν : ℕ → ProbabilityMeasure UnitAddCircle) (C : ℝ) (s : Finset (Fin d))
    (h : ∀ j : Fin d, ∀ δ > (0 : ℝ), ∀ᶠ N in atTop,
      (ν N : Measure UnitAddCircle).real (circleGridCell d j) ≤ C / (d : ℝ) + δ)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ N in atTop, (ν N : Measure UnitAddCircle).real (⋃ j ∈ s, circleGridCell d j) ≤
      C * (volume : Measure UnitAddCircle).real (⋃ j ∈ s, circleGridCell d j) + ε := by
  have hpair : Set.PairwiseDisjoint (↑s : Set (Fin d)) (circleGridCell d) :=
    fun _ _ _ _ hij => disjoint_circleGridCell hd hij
  have hhaar : (volume : Measure UnitAddCircle).real (⋃ j ∈ s, circleGridCell d j) =
      (s.card : ℝ) * (1 / (d : ℝ)) := by
    rw [measureReal_biUnion_finset hpair (fun j _ => measurableSet_circleGridCell hd j)]
    have hmass : 0 ≤ (1 / (d : ℝ)) := by positivity
    simp only [measureReal_def, volume_circleGridCell hd, ENNReal.toReal_ofReal hmass,
      Finset.sum_const, nsmul_eq_mul]
  let δ := ε / ((s.card : ℝ) + 1)
  have hδ : 0 < δ := div_pos hε (by positivity)
  have hAll := (eventually_all.2 (fun j => h j δ hδ))
  filter_upwards [hAll] with N hN
  rw [hhaar]
  calc
    _ ≤ ∑ j ∈ s, (ν N : Measure UnitAddCircle).real (circleGridCell d j) :=
      measureReal_biUnion_finset_le _ _
    _ ≤ ∑ _ ∈ s, (C / (d : ℝ) + δ) := Finset.sum_le_sum (fun j _ => hN j)
    _ = C * ((s.card : ℝ) * (1 / (d : ℝ))) + (s.card : ℝ) * δ := by
      rw [Finset.sum_const, nsmul_eq_mul]
      ring
    _ ≤ _ := by
      gcongr
      have he : ((s.card : ℝ) + 1) * δ = ε := by
        dsimp [δ]
        field_simp
      nlinarith [hδ.le]

/-- A common eventual upper bound on every radix-grid cell passes to all
fixed nonnegative continuous tests. The grid is chosen before the prefix cutoff. -/
theorem eventuallyDominatesOrbitTests_of_gridMass {b : ℕ} (hb : 2 ≤ b)
    (z : ℕ → UnitAddCircle) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ k > 0, ∀ j : Fin (b^k), ∀ η > (0 : ℝ),
      ∀ᶠ N in atTop, (empiricalSequenceMeasure z N : Measure UnitAddCircle).real
        (circleGridCell (b^k) j) ≤ C / (b : ℝ)^k + η) :
    EventuallyDominatesOrbitTests z C := by
  classical
  intro f hf ε hε
  let τ : ℝ := ε / (C + 3)
  have hτ : 0 < τ := div_pos hε (by positivity)
  obtain ⟨δ, hδ, hcont⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous f.continuous) τ hτ
  have hbR : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (1 + 1/δ) hbR
  have hkpos : 0 < k := by
    by_contra! hzero
    have he : k = 0 := by omega
    rw [he, pow_zero] at hk
    linarith [one_div_pos.mpr hδ]
  let d := b^k
  have hd : 1 < d := one_lt_pow₀ (show 1 < b by omega) hkpos.ne'
  have hdR : 0 < (d : ℝ) := Nat.cast_pos.mpr (zero_lt_one.trans hd)
  have hmesh : 1 / (d : ℝ) < δ := by
    apply (div_lt_iff₀ hdR).2
    rw [mul_comm]
    apply (div_lt_iff₀ hδ).1
    have hcast : (d : ℝ) = (b : ℝ)^k := Nat.cast_pow b k
    rw [hcast]
    linarith
  let a (j : Fin d) : ℝ := (j.val : ℝ) / d
  let A (j : Fin d) := circleGridCell d j
  let c (j : Fin d) : ℝ := f (a j : UnitAddCircle)
  let g (x : UnitAddCircle) : ℝ := ∑ j : Fin d, (A j).indicator (fun _ => c j) x
  have hdiff (x : UnitAddCircle) : ‖f x - g x‖ ≤ τ := by
    have hx : x ∈ ((↑) : ℝ → UnitAddCircle) '' Ico (0 : ℝ) (0+1) := by
      rw [AddCircle.coe_image_Ico_eq]
      exact mem_univ _
    obtain ⟨y, hy, rfl⟩ := hx
    have hy' : y ∈ Ico (0 : ℝ) 1 := by simpa using hy
    let i : Fin d := ⟨⌊(d : ℝ)*y⌋₊,
      (Nat.floor_lt (mul_nonneg hdR.le hy'.1)).2 (mul_lt_of_lt_one_right hdR hy'.2)⟩
    have hpart (j : Fin d) : (y : UnitAddCircle) ∈ A j ↔ i = j := by
      change (y : UnitAddCircle) ∈ circleGridCell d j ↔ i = j
      rw [circleGridCell, mem_arc_iff (gridCell_bounds hd j).1
        (gridCell_bounds hd j).2.2 hy', ← Fin.val_inj]
      change y ∈ Ico ((j.val : ℝ)/d) (((j.val : ℝ)+1)/d) ↔ ⌊(d : ℝ)*y⌋₊ = j.val
      rw [Set.mem_Ico, div_le_iff₀ hdR, lt_div_iff₀ hdR, mul_comm (a := y),
        Nat.floor_eq_iff (mul_nonneg hdR.le hy'.1)]
    have hgi : g (y : UnitAddCircle) = c i := by
      unfold g
      rw [Fintype.sum_eq_single i]
      · exact indicator_of_mem ((hpart i).2 rfl) _
      · intro j hj
        exact indicator_of_notMem (fun hj' => hj ((hpart j).1 hj').symm) _
    have hyi := (mem_arc_iff (gridCell_bounds hd i).1 (gridCell_bounds hd i).2.2 hy').1
      ((hpart i).2 rfl)
    have hdist : dist (y : UnitAddCircle) (a i : UnitAddCircle) < δ := by
      rw [dist_eq_norm, ← AddCircle.coe_sub]
      apply QuotientAddGroup.norm_mk_le_norm.trans_lt
      rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hyi.1)]
      have hlen : ((i.val : ℝ) + 1) / d - a i = 1 / d := by
        dsimp [a]
        rw [← sub_div, add_sub_cancel_left]
      exact (sub_lt_sub_right hyi.2 _).trans (hlen ▸ hmesh)
    rw [hgi, ← dist_eq_norm]
    exact (hcont hdist).le
  have hgint (ν : ProbabilityMeasure UnitAddCircle) : Integrable g (ν : Measure UnitAddCircle) :=
    integrable_finsetSum _ (fun j _ => (integrable_const _).indicator (measurableSet_circleGridCell hd j))
  have hgval (ν : ProbabilityMeasure UnitAddCircle) :
      (∫ x, g x ∂(ν : Measure UnitAddCircle)) =
        ∑ j : Fin d, (ν : Measure UnitAddCircle).real (A j) * c j := by
    unfold g
    rw [integral_finsetSum _ (fun j _ => (integrable_const _).indicator (measurableSet_circleGridCell hd j))]
    exact Finset.sum_congr rfl fun j _ => by
      rw [integral_indicator_const _ (measurableSet_circleGridCell hd j), smul_eq_mul]
  have hgap (ν : ProbabilityMeasure UnitAddCircle) :
      |(∫ x, f x ∂(ν : Measure UnitAddCircle)) - (∫ x, g x ∂(ν : Measure UnitAddCircle))| ≤ τ := by
    rw [← Real.norm_eq_abs, ← integral_sub (f.integrable _) (hgint ν)]
    simpa using norm_integral_le_of_norm_le_const
      (μ := (ν : Measure UnitAddCircle)) (Eventually.of_forall hdiff)
  let haar : ProbabilityMeasure UnitAddCircle := ⟨volume, inferInstance⟩
  have hhaar (j : Fin d) : (haar : Measure UnitAddCircle).real (A j) = 1 / (d : ℝ) := by
    change (volume (circleGridCell d j)).toReal = _
    rw [volume_circleGridCell hd j, ENNReal.toReal_ofReal (by positivity)]
  let s : ℝ := ∑ j : Fin d, c j
  have hs : 0 ≤ s := Finset.sum_nonneg fun j _ => hf _
  let η : ℝ := τ / (s + 1)
  have hη : 0 < η := div_pos hτ (by positivity)
  have hall : ∀ᶠ N in atTop, ∀ j : Fin d,
      (empiricalSequenceMeasure z N : Measure UnitAddCircle).real (A j) ≤ C / (d : ℝ) + η := by
    apply eventually_all.2
    intro j
    simpa only [A, d, Nat.cast_pow] using h k hkpos j η hη
  filter_upwards [hall] with N hN
  have hsum : (∫ x, g x ∂(empiricalSequenceMeasure z N : Measure UnitAddCircle)) ≤
      C * (∫ x, g x ∂(haar : Measure UnitAddCircle)) + τ := by
    rw [hgval, hgval]
    simp only [hhaar]
    calc
      _ ≤ ∑ j : Fin d, (C / (d : ℝ) + η) * c j :=
        Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_right (hN j) (hf _)
      _ = C * (∑ j : Fin d, (1 / (d : ℝ)) * c j) + η * s := by
        have hterm (j : Fin d) : (C / (d : ℝ) + η) * c j =
            C * ((1 / (d : ℝ)) * c j) + η * c j := by ring
        simp only [hterm, Finset.sum_add_distrib, ← Finset.mul_sum, s]
      _ ≤ _ := by
        gcongr
        dsimp [η]
        rw [div_mul_eq_mul_div]
        apply (div_le_iff₀ (by positivity : 0 < s + 1)).2
        nlinarith
  have hτid : (C + 3) * τ = ε := by dsimp [τ]; field_simp
  have hN' := (abs_le.mp (hgap (empiricalSequenceMeasure z N))).2
  have hHaar' := (abs_le.mp (hgap haar)).1
  calc
    _ ≤ (∫ x, g x ∂(empiricalSequenceMeasure z N : Measure UnitAddCircle)) + τ := by linarith
    _ ≤ C * (∫ x, g x ∂(haar : Measure UnitAddCircle)) + 2 * τ := by linarith
    _ ≤ C * (∫ x, f x ∂(haar : Measure UnitAddCircle)) + (C+2) * τ := by
      linarith [mul_le_mul_of_nonneg_left (show
        (∫ x, g x ∂(haar : Measure UnitAddCircle)) ≤ (∫ x, f x ∂(haar : Measure UnitAddCircle)) + τ
        by linarith) hC]
    _ ≤ _ := by change _ ≤ C * (∫ x, f x ∂(haar : Measure UnitAddCircle)) + ε; nlinarith

end Normality
