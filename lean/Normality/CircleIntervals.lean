module

public import Normality.Wall
public import Normality.OrbitMeasures
public import Mathlib.MeasureTheory.Measure.Portmanteau

@[expose] public section

/-! # Haar equidistribution implies convergence of half-open interval counts -/

namespace Normality

open Filter MeasureTheory Set
open scoped BoundedContinuousFunction ENNReal Topology

local instance : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩

theorem mem_arc_iff {u v x : ℝ} (hu : 0 ≤ u) (hv : v ≤ 1) (hx : x ∈ Ico (0 : ℝ) 1) :
    ((x : UnitAddCircle) ∈ ((↑) : ℝ → UnitAddCircle) '' Ico u v) ↔ x ∈ Ico u v := by
  constructor
  · rintro ⟨y, hy, h⟩
    have hy' : y ∈ Ico (0 : ℝ) (0+1) := ⟨hu.trans hy.1, by simpa using hy.2.trans_le hv⟩
    have hx' : x ∈ Ico (0 : ℝ) (0+1) := by simpa using hx
    have he := (AddCircle.coe_eq_coe_iff_of_mem_Ico hy' hx').1 h
    simpa only [← he] using hy
  · exact fun h => ⟨x, h, rfl⟩

theorem measurableSet_arc {u v : ℝ} (huv : u < v) (hlen : v < u+1) :
    MeasurableSet (((↑) : ℝ → UnitAddCircle) '' Ico u v) := by
  have hclosed : IsClosed (((↑) : ℝ → UnitAddCircle) '' Icc u v) :=
    (isCompact_Icc.image (AddCircle.continuous_mk' 1)).isClosed
  have he : ((↑) : ℝ → UnitAddCircle) '' Ico u v =
      (((↑) : ℝ → UnitAddCircle) '' Icc u v) \ ({(v : UnitAddCircle)} : Set UnitAddCircle) := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨x, ⟨hx.1, hx.2.le⟩, rfl⟩, ?_⟩
      intro hz
      have hx' : x ∈ Ico u (u+1) := ⟨hx.1, hx.2.trans hlen⟩
      have hv' : v ∈ Ico u (u+1) := ⟨huv.le, hlen⟩
      have hxv := (AddCircle.coe_eq_coe_iff_of_mem_Ico hx' hv').1 (mem_singleton_iff.1 hz)
      exact hx.2.ne hxv
    · rintro ⟨⟨x, hx, rfl⟩, hz⟩
      exact ⟨x, ⟨hx.1, lt_of_le_of_ne hx.2 (fun he => hz (by simp [he]))⟩, rfl⟩
  rw [he]
  exact hclosed.measurableSet.diff (measurableSet_singleton _)

/-- The frontier of a quotient image of a half-open interval lies at its two ends. -/
theorem frontier_arc_subset {u v : ℝ} :
    frontier (((↑) : ℝ → UnitAddCircle) '' Ico u v) ⊆
      ({(u : UnitAddCircle), (v : UnitAddCircle)} : Set UnitAddCircle) := by
  let q : ℝ → UnitAddCircle := (↑)
  have hclosed : IsClosed (q '' Icc u v) :=
    (isCompact_Icc.image (AddCircle.continuous_mk' 1)).isClosed
  have hclosure : closure (q '' Ico u v) ⊆ q '' Icc u v :=
    closure_minimal (image_mono Ico_subset_Icc_self) hclosed
  have hOpen : IsOpen (q '' Ioo u v) := QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo
  have hinterior : q '' Ioo u v ⊆ interior (q '' Ico u v) :=
    hOpen.subset_interior_iff.2 (image_mono Ioo_subset_Ico_self)
  intro z hz
  obtain ⟨t, ht, rfl⟩ := hclosure hz.1
  have hnot : t ∉ Ioo u v := fun h => hz.2 (hinterior ⟨t, h, rfl⟩)
  by_cases htu : t = u
  · simp [q, htu]
  · have htv : t = v := eq_of_le_of_not_lt ht.2 (fun hl => hnot ⟨lt_of_le_of_ne ht.1 (Ne.symm htu), hl⟩)
    simp [q, htv]

private theorem volume_circle_eq_volume_lift {s : Set UnitAddCircle} (hm : MeasurableSet s) :
    volume s = volume (((↑) : ℝ → UnitAddCircle) ⁻¹' s ∩ Ico 0 1) := by
  rw [AddCircle.add_projection_respects_measure 1 0 hm, zero_add]
  apply measure_congr
  exact EventuallyEqSet.inter EventuallyEqSet.rfl Ico_ae_eq_Ioc.symm

private theorem volume_circle_singleton (x : UnitAddCircle) : volume ({x} : Set UnitAddCircle) = 0 := by
  rw [volume_circle_eq_volume_lift (measurableSet_singleton _)]
  have h : x ∈ ((↑) : ℝ → UnitAddCircle) '' Ico (0 : ℝ) (0+1) := by
    rw [AddCircle.coe_image_Ico_eq]
    exact mem_univ _
  obtain ⟨y, hy, rfl⟩ := h
  have he : ((↑) : ℝ → UnitAddCircle) ⁻¹' ({(y : UnitAddCircle)} : Set UnitAddCircle) ∩
      Ico 0 1 = {y} := by
    ext z
    simp only [mem_inter_iff, mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨hzy, hz⟩
      exact (AddCircle.coe_eq_coe_iff_of_mem_Ico (by simpa using hz) hy).1 hzy
    · rintro rfl
      exact ⟨rfl, by simpa using hy⟩
  rw [he, measure_singleton]

theorem volume_arc {u v : ℝ} (hu : 0 ≤ u) (hv : v ≤ 1) (hm :
    MeasurableSet (((↑) : ℝ → UnitAddCircle) '' Ico u v)) :
    volume (((↑) : ℝ → UnitAddCircle) '' Ico u v) = ENNReal.ofReal (v-u) := by
  rw [volume_circle_eq_volume_lift hm]
  have he : ((↑) : ℝ → UnitAddCircle) ⁻¹' (((↑) : ℝ → UnitAddCircle) '' Ico u v) ∩ Ico 0 1 =
      Ico u v := by
    ext r
    constructor
    · intro h
      exact (mem_arc_iff hu hv h.2).1 h.1
    · intro h
      have hr : r ∈ Ico (0 : ℝ) 1 := ⟨hu.trans h.1, h.2.trans_le hv⟩
      exact ⟨(mem_arc_iff hu hv hr).2 h, hr⟩
  rw [he, Real.volume_Ico]

theorem empirical_apply_toReal {X : Type*} [MeasurableSpace X] (x : ℕ → X) (N : ℕ)
    {s : Set X} [DecidablePred (fun n => x n ∈ s)] (hs : MeasurableSet s) :
    ((empiricalSequenceMeasure x N : Measure X) s).toReal =
      (((Finset.range N.succ).filter fun n => x n ∈ s).card : ℝ) / (N.succ : ℝ) := by
  change ((((N.succ : ℝ≥0∞)⁻¹) • ∑ n ∈ Finset.range N.succ, Measure.dirac (x n)) s).toReal = _
  rw [Measure.smul_apply, Measure.finsetSum_apply]
  simp only [smul_eq_mul, Measure.dirac_apply' _ hs, indicator_apply, Pi.one_apply, ← Finset.sum_filter,
    Finset.sum_const, nsmul_one, ENNReal.toReal_mul, ENNReal.toReal_inv, ENNReal.toReal_natCast,
    div_eq_inv_mul]

/-- Weak Haar convergence of circle classes implies interval frequencies
for their representatives in `[0,1)`. -/
theorem isUniformlyDistributed_of_circle {x : ℕ → ℝ} (hx : ∀ n, x n ∈ Ico (0 : ℝ) 1)
    (h : isUniformlyDistributedCircle (fun n => (x n : UnitAddCircle))) :
    isUniformlyDistributed x := by
  classical
  refine ⟨hx, ?_⟩
  intro u v hu huv hv
  by_cases hfull : u = 0 ∧ v = 1
  · obtain ⟨rfl, rfl⟩ := hfull
    have hcount (N : ℕ) : (Finset.range N).filter (fun n => 0 ≤ x n ∧ x n < 1) = Finset.range N := by
      ext n
      exact Finset.mem_filter.trans (and_iff_left (hx n))
    simp only [hcount, Finset.card_range, sub_zero]
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop 1] with N hN
    exact (div_self (by exact_mod_cast (show N ≠ 0 by omega))).symm
  have hlen : v < u+1 := by
    by_contra! hbad
    apply hfull
    exact ⟨by linarith, by linarith⟩
  let arc : Set UnitAddCircle := ((↑) : ℝ → UnitAddCircle) '' Ico u v
  have hm : MeasurableSet arc := measurableSet_arc huv hlen
  have hb : volume (frontier arc) = 0 :=
    measure_mono_null frontier_arc_subset
      (measure_union_null (volume_circle_singleton (u : UnitAddCircle))
        (volume_circle_singleton (v : UnitAddCircle)))
  let μ : ProbabilityMeasure UnitAddCircle := ⟨volume, ⟨UnitAddCircle.measure_univ⟩⟩
  have hweak : Tendsto (empiricalSequenceMeasure (fun n => (x n : UnitAddCircle))) atTop (𝓝 μ) := h
  have ht := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' hweak hb
  have hvol : (μ : Measure UnitAddCircle) arc = ENNReal.ofReal (v-u) := volume_arc hu hv hm
  rw [hvol] at ht
  have hr : Tendsto (fun N : ℕ =>
      ((empiricalSequenceMeasure (fun n => (x n : UnitAddCircle)) N : Measure UnitAddCircle)
        arc).toReal) atTop (𝓝 (ENNReal.ofReal (v-u)).toReal) :=
    (ENNReal.tendsto_toReal ENNReal.ofReal_ne_top).comp ht
  rw [ENNReal.toReal_ofReal (sub_nonneg.mpr huv.le)] at hr
  apply (tendsto_add_atTop_iff_nat 1).1
  simpa only [empirical_apply_toReal _ _ hm, arc, mem_arc_iff hu hv (hx _), Set.mem_Ico] using hr

/-- Convergence of interval frequencies implies weak Haar convergence of the circle classes. -/
theorem isUniformlyDistributedCircle_of_intervals {x : ℕ → ℝ} (hx : isUniformlyDistributed x) :
    isUniformlyDistributedCircle (fun n => (x n : UnitAddCircle)) := by
  classical
  let μ : ProbabilityMeasure UnitAddCircle := ⟨volume, ⟨UnitAddCircle.measure_univ⟩⟩
  let μs := empiricalSequenceMeasure (fun n => (x n : UnitAddCircle))
  change Tendsto μs atTop (𝓝 μ)
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro f
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨δ, hδ, hf⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous f.continuous) (ε/4) (by positivity)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  let d := m + 2
  have hd : 1 < (d : ℝ) := by dsimp [d]; push_cast; linarith [Nat.cast_nonneg (α := ℝ) m]
  have hd₀ : 0 < (d : ℝ) := zero_lt_one.trans hd
  have hdδ : 1 / (d : ℝ) < δ :=
    (one_div_le_one_div_of_le (by positivity) (by dsimp [d]; push_cast; linarith)).trans_lt hm
  let lo (j : Fin d) := (j.val : ℝ) / d
  let hi (j : Fin d) := ((j.val : ℝ) + 1) / d
  let A (j : Fin d) := ((↑) : ℝ → UnitAddCircle) '' Ico (lo j) (hi j)
  have hlo (j : Fin d) : 0 ≤ lo j := by dsimp [lo]; positivity
  have hhi (j : Fin d) : hi j ≤ 1 := by
    apply (div_le_one hd₀).2
    exact_mod_cast Nat.succ_le_of_lt j.isLt
  have hcell (j : Fin d) : lo j < hi j :=
    div_lt_div_of_pos_right (lt_add_one _) hd₀
  have hlength (j : Fin d) : hi j - lo j = 1 / (d : ℝ) := by
    dsimp [hi, lo]
    rw [← sub_div, add_sub_cancel_left]
  have hA (j : Fin d) : MeasurableSet (A j) := measurableSet_arc (hcell j) (by
    have hlt := (div_lt_one hd₀).2 hd
    linarith [hlength j])
  let g (z : UnitAddCircle) : ℝ :=
    ∑ j : Fin d, (A j).indicator (fun _ => f (lo j : UnitAddCircle)) z
  have hgdiff (z : UnitAddCircle) : ‖f z - g z‖ ≤ ε/4 := by
    have hz : z ∈ ((↑) : ℝ → UnitAddCircle) '' Ico (0 : ℝ) (0+1) := by
      rw [AddCircle.coe_image_Ico_eq]
      exact mem_univ _
    obtain ⟨y, hy, rfl⟩ := hz
    have hy' : y ∈ Ico (0 : ℝ) 1 := by simpa using hy
    let a : Fin d := ⟨⌊(d : ℝ)*y⌋₊,
      (Nat.floor_lt (mul_nonneg hd₀.le hy'.1)).2 (mul_lt_of_lt_one_right hd₀ hy'.2)⟩
    have hpart (j : Fin d) : (y : UnitAddCircle) ∈ A j ↔ a = j := by
      rw [mem_arc_iff (hlo j) (hhi j) hy', ← Fin.val_inj]
      change y ∈ Ico ((j.val : ℝ)/d) (((j.val : ℝ)+1)/d) ↔ ⌊(d : ℝ)*y⌋₊ = j.val
      rw [Set.mem_Ico, div_le_iff₀ hd₀, lt_div_iff₀ hd₀, mul_comm (a := y),
        Nat.floor_eq_iff (mul_nonneg hd₀.le hy'.1)]
    have hgy : g (y : UnitAddCircle) = f (lo a : UnitAddCircle) := by
      unfold g
      rw [Fintype.sum_eq_single a]
      · exact indicator_of_mem ((hpart a).2 rfl) _
      · intro j hj
        exact indicator_of_notMem (fun hj' => hj ((hpart j).1 hj').symm) _
    have hya := (mem_arc_iff (hlo a) (hhi a) hy').1 ((hpart a).2 rfl)
    have hdist : dist (y : UnitAddCircle) (lo a : UnitAddCircle) < δ := by
      rw [dist_eq_norm, ← AddCircle.coe_sub]
      apply QuotientAddGroup.norm_mk_le_norm.trans_lt
      rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hya.1)]
      exact (sub_lt_sub_right hya.2 _).trans (hlength a ▸ hdδ)
    rw [hgy, ← dist_eq_norm]
    exact (hf hdist).le
  have hI (ν : ProbabilityMeasure UnitAddCircle) :
      (∫ z, g z ∂(ν : Measure UnitAddCircle)) =
        ∑ j : Fin d, ((ν : Measure UnitAddCircle) (A j)).toReal * f (lo j : UnitAddCircle) := by
    unfold g
    rw [integral_finsetSum _ (fun j _ => (integrable_const _).indicator (hA j))]
    exact Finset.sum_congr rfl fun j _ => by
      rw [integral_indicator_const _ (hA j), smul_eq_mul]
      rfl
  have hGap (ν : ProbabilityMeasure UnitAddCircle) :
      dist (∫ z, f z ∂(ν : Measure UnitAddCircle)) (∫ z, g z ∂(ν : Measure UnitAddCircle)) ≤ ε/4 := by
    rw [dist_eq_norm, ← integral_sub (f.integrable _)
      (integrable_finsetSum _ (fun j _ => (integrable_const _).indicator (hA j)))]
    simpa using norm_integral_le_of_norm_le_const (μ := (ν : Measure UnitAddCircle))
      (Eventually.of_forall hgdiff)
  have hmass (j : Fin d) :
      Tendsto (fun N => ((μs N : Measure UnitAddCircle) (A j)).toReal) atTop
        (𝓝 (((μ : Measure UnitAddCircle) (A j)).toReal)) := by
    rw [show ((μ : Measure UnitAddCircle) (A j)).toReal = hi j - lo j by
      change (volume (A j)).toReal = _
      rw [volume_arc (hlo j) (hhi j) (hA j), ENNReal.toReal_ofReal (sub_nonneg.mpr (hcell j).le)]]
    simpa only [μs, empirical_apply_toReal _ _ (hA j), A,
      mem_arc_iff (hlo j) (hhi j) (hx.1 _), Set.mem_Ico] using
      (tendsto_add_atTop_iff_nat 1).2 (hx.2 (lo j) (hi j) (hlo j) (hcell j) (hhi j))
  have hg : Tendsto (fun N => ∫ z, g z ∂(μs N : Measure UnitAddCircle)) atTop
      (𝓝 (∫ z, g z ∂(μ : Measure UnitAddCircle))) := by
    simp only [hI]
    exact tendsto_finsetSum _ fun j _ => (hmass j).mul_const _
  filter_upwards [(Metric.tendsto_nhds.1 hg (ε/4) (by positivity))] with N hN
  have hμ := hGap μ
  rw [dist_comm] at hμ
  have hnext := dist_triangle (∫ z, g z ∂(μs N : Measure UnitAddCircle))
    (∫ z, g z ∂(μ : Measure UnitAddCircle)) (∫ z, f z ∂(μ : Measure UnitAddCircle))
  have htriangle := (dist_triangle (∫ z, f z ∂(μs N : Measure UnitAddCircle))
    (∫ z, g z ∂(μs N : Measure UnitAddCircle)) (∫ z, f z ∂(μ : Measure UnitAddCircle))).trans
      (add_le_add le_rfl hnext)
  linarith [hGap (μs N)]

theorem radixOrbit_coe_eq_power (b : ℕ) (x : ℝ) (n : ℕ) :
    (radixOrbit b x n : UnitAddCircle) = b ^ n • (x : UnitAddCircle) := by
  unfold radixOrbit
  rw [AddCircle.coe_fract, ← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_pow]

/-- Density of a radix orbit on the circle guarantees an occurrence of every word. -/
theorem exists_occursAt_radixDigits_of_denseRange {b k : ℕ} [NeZero b] (x : ℝ)
    (h : DenseRange (fun n : ℕ => b ^ n • (x : UnitAddCircle))) (w : Fin k → Fin b) :
    ∃ n, occursAt (radixDigits b x) w n := by
  let a := (radixWordEquiv b k w).val
  let u := (a : ℝ) / (b : ℝ) ^ k
  let v := ((a : ℝ) + 1) / (b : ℝ) ^ k
  have hd : 0 < (b : ℝ) ^ k := pow_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero (NeZero.ne b))) _
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hv : v ≤ 1 := by
    apply (div_le_one hd).2
    have ha := Nat.succ_le_of_lt (radixWordEquiv b k w).isLt
    exact_mod_cast ha
  have huv : u < v := (div_lt_div_iff_of_pos_right hd).2 (lt_add_one _)
  let arc := ((↑) : ℝ → UnitAddCircle) '' Ioo u v
  have hopen : IsOpen arc := QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo
  have hnonempty : arc.Nonempty := (nonempty_Ioo.mpr huv).image _
  obtain ⟨n, hz⟩ := h.exists_mem_open hopen hnonempty
  rw [← radixOrbit_coe_eq_power] at hz
  refine ⟨n, (occursAt_radixDigits_iff x w n).2 ?_⟩
  change radixOrbit b x n ∈ Ico u v
  apply (mem_arc_iff hu hv (radixOrbit_mem_Ico b x n)).1
  exact image_mono Ioo_subset_Ico_self hz

/-- Radix normality is equivalent to weak Haar equidistribution of its multiplication orbit. -/
theorem isNormalReal_iff_isUniformlyDistributedCircle_power {b : ℕ} (hb : 2 ≤ b) (x : ℝ) :
    isNormalReal b x ↔ isUniformlyDistributedCircle (fun n => b^n • (x : UnitAddCircle)) := by
  rw [isNormalReal_iff_isUniformlyDistributed_radixOrbit hb]
  constructor
  · intro h
    simpa only [radixOrbit_coe_eq_power] using isUniformlyDistributedCircle_of_intervals h
  · intro h
    exact isUniformlyDistributed_of_circle (radixOrbit_mem_Ico b x) (by simpa only [radixOrbit_coe_eq_power] using h)

end Normality
