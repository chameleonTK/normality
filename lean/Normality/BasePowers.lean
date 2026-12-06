module

public import Normality.OrbitDomination
public import Mathlib.MeasureTheory.Measure.Haar.Unique

@[expose] public section

namespace Normality

open Filter MeasureTheory
open scoped BoundedContinuousFunction Topology

local instance basePowersFactPosOne : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
local instance basePowersHaarProbability : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  ⟨UnitAddCircle.measure_univ⟩

/-- The finite test formulation of weak Haar convergence. -/
theorem isUniformlyDistributedCircle_iff_testAverage (z : ℕ → UnitAddCircle) :
    isUniformlyDistributedCircle z ↔
      ∀ f : UnitAddCircle →ᵇ ℝ,
        Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N.succ, f (z n)) / (N.succ : ℝ))
          atTop (𝓝 (∫ x, f x)) := by
  let μ : ProbabilityMeasure UnitAddCircle := ⟨volume, inferInstance⟩
  change Tendsto (empiricalSequenceMeasure z) atTop (𝓝 μ) ↔ _
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  simp only [integral_empiricalSequenceMeasure]
  rfl

/-- A continuous Haar-preserving map carries an equidistributed sequence
to another equidistributed sequence. -/
theorem isUniformlyDistributedCircle_comp_of_measurePreserving {z : ℕ → UnitAddCircle}
    (hz : isUniformlyDistributedCircle z) {T : UnitAddCircle → UnitAddCircle}
    (hc : Continuous T)
    (hp : MeasurePreserving T (volume : Measure UnitAddCircle) volume) :
    isUniformlyDistributedCircle (fun n => T (z n)) := by
  rw [isUniformlyDistributedCircle_iff_testAverage] at hz ⊢
  intro f
  have h := hz (f.compContinuous ⟨T, hc⟩)
  have he : (∫ x, f (T x)) = ∫ x, f x := by
    calc
      _ = ∫ x, f x ∂Measure.map T volume :=
        (integral_map hp.measurable.aemeasurable f.continuous.aestronglyMeasurable).symm
      _ = _ := by rw [hp.map_eq]
  simpa only [BoundedContinuousFunction.compContinuous_apply, ContinuousMap.coe_mk, he] using h

theorem measurePreserving_circle_nsmul {m : ℕ} (hm : 0 < m) :
    MeasurePreserving (fun x : UnitAddCircle => m • x) volume volume := by
  simpa only [natCast_zsmul] using
    Measure.measurePreserving_zsmul (volume : Measure UnitAddCircle)
      (n := (m : ℤ)) (by exact_mod_cast hm.ne')

private theorem isUniformlyDistributedCircle_basePow {b m : ℕ} (hb : 2 ≤ b) (hm : 0 < m)
    (x : UnitAddCircle)
    (h : isUniformlyDistributedCircle (fun n => b^n • x)) :
    isUniformlyDistributedCircle (fun n => (b^m)^n • x) := by
  have hd : 2 ≤ b^m := one_lt_pow₀ (show 1 < b by omega) hm.ne'
  apply isUniformlyDistributedCircle_of_eventuallyDominatesOrbitTests hd x
    (C := (m : ℝ)) (by positivity)
  intro f hf ε hε
  have hlim := (isUniformlyDistributedCircle_iff_testAverage _).1 h f
  have hmul : Tendsto (fun N : ℕ => m * (N+1) - 1) atTop atTop := by
    apply tendsto_atTop.2
    intro k
    filter_upwards [eventually_ge_atTop k] with N hN
    have h1 : N + 1 ≤ m * (N+1) := Nat.le_mul_of_pos_left (N+1) hm
    omega
  have hlim' := ((hlim.comp hmul).const_mul (m : ℝ))
  filter_upwards [(tendsto_order.1 hlim').2 _ (lt_add_of_pos_right _ hε)] with N hN
  rw [integral_empiricalSequenceMeasure]
  apply le_trans _ hN.le
  have hpos : 0 < m * (N+1) := Nat.mul_pos hm (by omega)
  have hcut : (m * (N+1) - 1).succ = m * N.succ :=
    Nat.succ_pred_eq_of_pos hpos
  change (∑ n ∈ Finset.range N.succ, f ((b^m)^n • x)) / (N.succ : ℝ) ≤
    (m : ℝ) * ((∑ n ∈ Finset.range (m * (N+1) - 1).succ, f (b^n • x)) /
      ((m * (N+1) - 1).succ : ℝ))
  rw [hcut, Nat.cast_mul]
  have hmR : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  rw [← mul_div_assoc, mul_div_mul_left _ _ hmR]
  apply div_le_div_of_nonneg_right _ (by positivity)
  simp_rw [← pow_mul]
  apply Finset.sum_le_sum_of_injOn (fun n : ℕ => m*n)
  · intro i _ j _ hij
    exact Nat.eq_of_mul_eq_mul_left hm hij
  · intro j hj
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
    exact Finset.mem_range.2 (Nat.mul_lt_mul_of_pos_left (Finset.mem_range.1 hi) hm)
  · exact fun _ _ => le_rfl
  · exact fun _ _ _ => hf _

private theorem isUniformlyDistributedCircle_of_basePow {b m : ℕ} (hb : 2 ≤ b) (hm : 0 < m)
    (x : UnitAddCircle) (h : isUniformlyDistributedCircle (fun n => (b^m)^n • x)) :
    isUniformlyDistributedCircle (fun n => b^n • x) := by
  classical
  apply isUniformlyDistributedCircle_of_eventuallyDominatesOrbitTests hb x
    (C := (m : ℝ)) (by positivity)
  intro f hf ε hε
  have phase (r : ℕ) := isUniformlyDistributedCircle_comp_of_measurePreserving h
    (continuous_nsmul (b^r)) (measurePreserving_circle_nsmul (pow_pos (by omega) _))
  have hphase (r : ℕ) (n : ℕ) : b ^ (m*n+r) • x = b^r • ((b^m)^n • x) := by
    rw [smul_smul, ← pow_mul, ← pow_add, add_comm r]
  have hlim : Tendsto (fun N : ℕ => ∑ r ∈ Finset.range m,
      (∑ n ∈ Finset.range N.succ, f (b ^ (m*n+r) • x)) / (N.succ : ℝ))
      atTop (𝓝 ((m : ℝ) * ∫ x, f x)) := by
    have he : (∑ _ ∈ Finset.range m, ∫ x, f x) = (m : ℝ) * ∫ x, f x := by
      simp [nsmul_eq_mul]
    rw [← he]
    apply tendsto_finsetSum
    intro r _
    simpa only [hphase] using (isUniformlyDistributedCircle_iff_testAverage _).1 (phase r) f
  filter_upwards [(tendsto_order.1 hlim).2 _ (lt_add_of_pos_right _ hε)] with N hN
  rw [integral_empiricalSequenceMeasure]
  refine le_trans ?_ hN.le
  rw [← Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [← Finset.sum_product' _ _ (fun r n => f (b ^ (m*n+r) • x))]
  apply Finset.sum_le_sum_of_injOn
    (g := fun p : ℕ × ℕ => f (b^(m*p.2+p.1) • x))
    (fun i : ℕ => (i % m, i / m))
  · intro i _ j _ hij
    have h1 : i % m = j % m := congrArg Prod.fst hij
    have h2 : i / m = j / m := congrArg Prod.snd hij
    rw [← Nat.mod_add_div i m, h1, h2, Nat.mod_add_div]
  · intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
    exact Finset.mem_product.2 ⟨Finset.mem_range.2 (Nat.mod_lt _ hm),
      Finset.mem_range.2 ((Nat.div_le_self i m).trans_lt (Finset.mem_range.1 hi))⟩
  · intro i _
    rw [add_comm, Nat.mod_add_div]
  · exact fun _ _ _ => hf _

/-- Normality in a base is equivalent to normality in each of its positive
integer powers. -/
theorem isNormalReal_basePow_iff {b m : ℕ} (hb : 2 ≤ b) (hm : 0 < m) (x : ℝ) :
    isNormalReal (b^m) x ↔ isNormalReal b x := by
  have hd : 2 ≤ b^m := one_lt_pow₀ (show 1 < b by omega) hm.ne'
  rw [isNormalReal_iff_isUniformlyDistributedCircle_power hd,
    isNormalReal_iff_isUniformlyDistributedCircle_power hb]
  exact ⟨isUniformlyDistributedCircle_of_basePow hb hm _, isUniformlyDistributedCircle_basePow hb hm _⟩

/-- Normality agrees for two integer bases having a common positive power. -/
theorem isNormalReal_iff_of_common_basePow {a b m n : ℕ} (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hm : 0 < m) (hn : 0 < n) (h : a^m = b^n) (x : ℝ) :
    isNormalReal a x ↔ isNormalReal b x := by
  rw [← isNormalReal_basePow_iff ha hm, h, isNormalReal_basePow_iff hb hn]

end Normality
