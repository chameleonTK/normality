module

public import Normality.OrbitMeasures

@[expose] public section

/-!
# Perturbed multiplication on the circle

For a fixed integer base, a vanishing forcing sequence gives an exact
correction to the multiplication orbit of the point encoded by the forcing.
-/

namespace Normality

open Filter MeasureTheory
open scoped Topology

/-- The orbit with forcing `r (n + 1)` at the step from `n` to `n + 1`. -/
noncomputable def forcedCircleOrbit (b : ℕ) (r : ℕ → ℝ) (x₀ : UnitAddCircle) :
    ℕ → UnitAddCircle
  | 0 => x₀
  | n + 1 => b • forcedCircleOrbit b r x₀ n + (r (n + 1) : UnitAddCircle)

/-- The forcing after position `n`, rescaled by the `n`th power of the base. -/
noncomputable def forcingTail (b : ℕ) (r : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑' j : ℕ, r (n + j + 1) * (b : ℝ)⁻¹ ^ (j + 1)

/-- The initial point of the multiplication orbit associated to the forcing. -/
noncomputable def encodedCirclePoint (b : ℕ) (r : ℕ → ℝ) (x₀ : UnitAddCircle) :
    UnitAddCircle :=
  x₀ + (forcingTail b r 0 : UnitAddCircle)

private theorem one_lt_realBase {b : ℕ} (hb : 2 ≤ b) : 1 < (b : ℝ) := by
  exact_mod_cast (show 1 < b by omega)

private theorem summable_forcingMajorant {b : ℕ} (hb : 2 ≤ b) (M : ℝ) :
    Summable fun j : ℕ => M * (b : ℝ)⁻¹ ^ (j + 1) := by
  have hgeo := summable_geometric_of_lt_one (inv_nonneg.mpr (Nat.cast_nonneg b))
    (inv_lt_one_of_one_lt₀ (one_lt_realBase hb))
  simpa only [pow_succ', mul_assoc] using hgeo.mul_left (M * (b : ℝ)⁻¹)

private theorem norm_forcingTerm_le {b : ℕ} {r : ℕ → ℝ} {n : ℕ} {M : ℝ}
    (hM : ∀ j : ℕ, |r (n + j + 1)| ≤ M) (j : ℕ) :
    ‖r (n + j + 1) * (b : ℝ)⁻¹ ^ (j + 1)‖ ≤ M * (b : ℝ)⁻¹ ^ (j + 1) := by
  rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (by positivity : 0 ≤
    (b : ℝ)⁻¹ ^ (j + 1))]
  exact mul_le_mul_of_nonneg_right (hM j) (by positivity)

private theorem bounded_forcing {r : ℕ → ℝ} (hr : Tendsto r atTop (𝓝 0)) :
    ∃ M : ℝ, ∀ j : ℕ, |r j| ≤ M := by
  obtain ⟨M, hM⟩ := isBounded_iff_forall_norm_le.mp (Metric.isBounded_range_of_tendsto r hr)
  exact ⟨M, fun j => by simpa only [Real.norm_eq_abs] using hM (r j) ⟨j, rfl⟩⟩

/-- Each of the shifted series defining a tail is absolutely summable. -/
theorem summable_abs_forcingTail {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (n : ℕ) :
    Summable fun j : ℕ => ‖r (n + j + 1) * (b : ℝ)⁻¹ ^ (j + 1)‖ := by
  obtain ⟨M, hM⟩ := bounded_forcing hr
  refine (summable_forcingMajorant hb M).of_norm_bounded ?_
  intro j
  rw [Real.norm_of_nonneg (norm_nonneg _)]
  exact norm_forcingTerm_le (fun i => hM (n + i + 1)) j

/-- Any common bound on the future forcing terms bounds the rescaled tail. -/
theorem abs_forcingTail_le {b : ℕ} (hb : 2 ≤ b) (r : ℕ → ℝ) (n : ℕ)
    {M : ℝ} (hM : ∀ j : ℕ, |r (n + j + 1)| ≤ M) :
    |forcingTail b r n| ≤ M / ((b : ℝ) - 1) := by
  have hmaj := summable_forcingMajorant hb M
  have hterm := norm_forcingTerm_le (b := b) hM
  have habs := hmaj.of_norm_bounded
    (fun j => (Real.norm_of_nonneg (norm_nonneg _)).trans_le (hterm j))
  have hq₀ : 0 ≤ (b : ℝ)⁻¹ := inv_nonneg.mpr (Nat.cast_nonneg b)
  have hq₁ : (b : ℝ)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (one_lt_realBase hb)
  calc
    |forcingTail b r n| ≤ ∑' j : ℕ, ‖r (n + j + 1) * (b : ℝ)⁻¹ ^ (j + 1)‖ := by
      simpa only [forcingTail, Real.norm_eq_abs] using norm_tsum_le_tsum_norm habs
    _ ≤ ∑' j : ℕ, M * (b : ℝ)⁻¹ ^ (j + 1) := habs.tsum_le_tsum hterm hmaj
    _ = M / ((b : ℝ) - 1) := by
      simp_rw [pow_succ', ← mul_assoc]
      rw [tsum_mul_left, tsum_geometric_of_lt_one hq₀ hq₁]
      have hb₀ : (b : ℝ) ≠ 0 := (zero_lt_one.trans (one_lt_realBase hb)).ne'
      have hgap : 0 < (b : ℝ) - 1 := sub_pos.mpr (one_lt_realBase hb)
      field_simp [hb₀, hgap.ne', (sub_pos.mpr hq₁).ne']

/-- The rescaled tail tends to zero when the forcing tends to zero. -/
theorem tendsto_forcingTail {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) : Tendsto (forcingTail b r) atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  have hgap : 0 < (b : ℝ) - 1 := sub_pos.mpr (one_lt_realBase hb)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hr (ε / 2 * ((b : ℝ) - 1)) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  have hfuture (j : ℕ) : |r (n + j + 1)| ≤ ε / 2 * ((b : ℝ) - 1) := by
    simpa only [Real.dist_eq, sub_zero] using (hN (n + j + 1) (by omega)).le
  rw [Real.dist_eq, sub_zero]
  have hbound := abs_forcingTail_le hb r n hfuture
  exact hbound.trans_lt ((div_lt_iff₀ hgap).2
    (mul_lt_mul_of_pos_right (half_lt_self hε) hgap))

private theorem mul_forcingTail {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (n : ℕ) :
    (b : ℝ) * forcingTail b r n = r (n + 1) + forcingTail b r (n + 1) := by
  have hsum := (summable_abs_forcingTail hb hr n).of_norm
  have hstep : forcingTail b r n =
      (b : ℝ)⁻¹ * (r (n + 1) + forcingTail b r (n + 1)) := by
    unfold forcingTail
    rw [hsum.tsum_eq_zero_add, mul_add, ← tsum_mul_left]
    congr 1
    · simp [mul_comm]
    · apply tsum_congr
      intro j
      rw [show n + (j + 1) + 1 = n + 1 + j + 1 by omega, pow_succ']
      ring
  have hb₀ : (b : ℝ) ≠ 0 := (zero_lt_one.trans (one_lt_realBase hb)).ne'
  rw [hstep, ← mul_assoc, mul_inv_cancel₀ hb₀, one_mul]

/-- Adding the exact rescaled tail to the forced orbit point recovers the
multiplication orbit at every index. -/
theorem forcedCircleOrbit_add_tail {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (x₀ : UnitAddCircle) (n : ℕ) :
    forcedCircleOrbit b r x₀ n + (forcingTail b r n : UnitAddCircle) =
      b ^ n • encodedCirclePoint b r x₀ := by
  induction n with
  | zero => simp [forcedCircleOrbit, encodedCirclePoint]
  | succ n ih =>
    rw [pow_succ, mul_nsmul, ← ih, nsmul_add, ← AddCircle.coe_nsmul,
      nsmul_eq_mul, mul_forcingTail hb hr, AddCircle.coe_add]
    simp only [forcedCircleOrbit, add_assoc]

/-- The two circle orbits are within the absolute rescaled tail. -/
theorem dist_forcedCircleOrbit_le {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (x₀ : UnitAddCircle) (n : ℕ) :
    dist (forcedCircleOrbit b r x₀ n) (b ^ n • encodedCirclePoint b r x₀) ≤
      |forcingTail b r n| := by
  rw [← forcedCircleOrbit_add_tail hb hr, dist_comm, dist_eq_norm, add_sub_cancel_left]
  exact QuotientAddGroup.norm_mk_le_norm

/-- The forced and encoded multiplication orbits become arbitrarily close. -/
theorem tendsto_dist_forcedCircleOrbit {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (x₀ : UnitAddCircle) :
    Tendsto (fun n => dist (forcedCircleOrbit b r x₀ n)
      (b ^ n • encodedCirclePoint b r x₀)) atTop (𝓝 0) := by
  refine squeeze_zero (fun _ => dist_nonneg) (dist_forcedCircleOrbit_le hb hr x₀) ?_
  simpa only [Real.norm_eq_abs, norm_zero] using (tendsto_forcingTail hb hr).norm

/-- The perturbed and encoded multiplication orbits converge weakly to the
same empirical probability measure whenever either converges. In particular,
they are equidistributed on the circle under the same conditions. -/
theorem tendsto_empirical_forcedCircleOrbit_iff {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (x₀ : UnitAddCircle) (μ : ProbabilityMeasure UnitAddCircle) :
    Tendsto (empiricalSequenceMeasure (forcedCircleOrbit b r x₀)) atTop (𝓝 μ) ↔
      Tendsto (empiricalOrbitMeasure (fun y : UnitAddCircle => b • y)
        (encodedCirclePoint b r x₀)) atTop (𝓝 μ) := by
  let : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
  have hiterate (n : ℕ) (y : UnitAddCircle) :
      ((fun z : UnitAddCircle => b • z)^[n]) y = b ^ n • y := by
    induction n with
    | zero => simp
    | succ n ih => rw [Function.iterate_succ_apply', ih, pow_succ, mul_nsmul]
  have horbit : empiricalOrbitMeasure (fun y : UnitAddCircle => b • y) (encodedCirclePoint b r x₀) =
      empiricalSequenceMeasure (fun n => b ^ n • encodedCirclePoint b r x₀) := by
    funext N
    simp only [empiricalOrbitMeasure, hiterate]
  rw [horbit]
  exact tendsto_empiricalSequenceMeasure_iff_of_tendsto_dist _ _ μ
    (tendsto_dist_forcedCircleOrbit hb hr x₀)

/-- Equidistribution is equivalent for the perturbed and encoded multiplication orbits. -/
theorem isUniformlyDistributedCircle_forcedCircleOrbit_iff {b : ℕ} (hb : 2 ≤ b) {r : ℕ → ℝ}
    (hr : Tendsto r atTop (𝓝 0)) (x₀ : UnitAddCircle) :
    isUniformlyDistributedCircle (forcedCircleOrbit b r x₀) ↔
      isUniformlyDistributedCircle (fun n => b ^ n • encodedCirclePoint b r x₀) := by
  let : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
  exact tendsto_empiricalSequenceMeasure_iff_of_tendsto_dist _ _ _
    (tendsto_dist_forcedCircleOrbit hb hr x₀)

end Normality
