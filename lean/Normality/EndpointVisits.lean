module

public import Normality.CircleIntervals
public import Normality.BBPResidues

@[expose] public section

namespace Normality

open Set Metric

private theorem isPreconnected_circle_closedBall (x : UnitAddCircle) (δ : ℝ) :
    IsPreconnected (closedBall x δ) := by
  induction x using QuotientAddGroup.induction_on with
  | H a =>
    let q : ℝ → UnitAddCircle := (↑)
    have heq : closedBall (q a) δ = q '' closedBall a δ := by
      ext z
      induction z using QuotientAddGroup.induction_on with
      | H t =>
        change t ∈ q ⁻¹' closedBall (q a) δ ↔ q t ∈ q '' closedBall a δ
        rw [AddCircle.coe_real_preimage_closedBall_eq_iUnion]
        constructor
        · intro ht
          obtain ⟨j, hj⟩ := mem_iUnion.mp ht
          have hj' : dist t (a + (j : ℝ)) ≤ δ := by
            simpa only [mem_closedBall, zsmul_eq_mul, mul_one] using hj
          have hzero : ((j : ℝ) : UnitAddCircle) = 0 :=
            (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨j, by simp⟩
          refine ⟨t - (j : ℝ), ?_, ?_⟩
          · rw [mem_closedBall, Real.dist_eq,
              show t - (j : ℝ) - a = t - (a + j) by ring, ← Real.dist_eq]
            exact hj'
          · change ((t - (j : ℝ) : ℝ) : UnitAddCircle) = (t : UnitAddCircle)
            rw [AddCircle.coe_sub, hzero, sub_zero]
        · rintro ⟨r, hr, hrq⟩
          have hr' : q r ∈ closedBall (q a) δ := by
            change r ∈ q ⁻¹' closedBall (q a) δ
            rw [AddCircle.coe_real_preimage_closedBall_eq_iUnion]
            exact mem_iUnion.mpr ⟨0, by simpa using hr⟩
          have ht' : t ∈ q ⁻¹' closedBall (q a) δ := by
            change q t ∈ closedBall (q a) δ
            rw [← hrq]
            exact hr'
          rw [AddCircle.coe_real_preimage_closedBall_eq_iUnion] at ht'
          exact ht'
    rw [heq, Real.closedBall_eq_Icc]
    exact isPreconnected_Icc.image q (AddCircle.continuous_mk' 1).continuousOn

/-- Two points in a closed circle ball with different membership of a set
force a frontier point in that same ball. -/
private theorem exists_mem_frontier_of_mem_of_not_mem
    {A : Set UnitAddCircle} {x y z : UnitAddCircle} {δ : ℝ}
    (hy : y ∈ closedBall x δ) (hz : z ∈ closedBall x δ)
    (hyA : y ∈ A) (hzA : z ∉ A) :
    ∃ a ∈ frontier A, a ∈ closedBall x δ := by
  by_contra! h
  have hcover : closedBall x δ ⊆ interior A ∪ interior Aᶜ := by
    rw [← compl_frontier_eq_union_interior]
    exact fun w hw hwF => h w hwF hw
  have hyInt : y ∈ interior A := by
    rcases hcover hy with h' | h'
    · exact h'
    · exact (interior_subset h' hyA).elim
  have hd : Disjoint (interior A) (interior Aᶜ) :=
    disjoint_compl_right.mono interior_subset interior_subset
  have hall := (isPreconnected_circle_closedBall x δ).subset_left_of_subset_union
    isOpen_interior isOpen_interior hd hcover ⟨y, hy, hyInt⟩
  exact hzA (interior_subset (hall hz))

/-- If two points at distance at most `δ` differ on membership of a half-open arc,
the first point is within `δ` of an endpoint, with distances taken on the circle. -/
theorem dist_endpoint_le_of_arc_disagreement {u v δ : ℝ} {x y : UnitAddCircle}
    (hd : dist x y ≤ δ)
    (h : ¬ (x ∈ ((↑) : ℝ → UnitAddCircle) '' Ico u v ↔
      y ∈ ((↑) : ℝ → UnitAddCircle) '' Ico u v)) :
    dist x (u : UnitAddCircle) ≤ δ ∨ dist x (v : UnitAddCircle) ≤ δ := by
  let A := ((↑) : ℝ → UnitAddCircle) '' Ico u v
  have hx : x ∈ closedBall x δ := mem_closedBall_self (dist_nonneg.trans hd)
  have hy : y ∈ closedBall x δ := mem_closedBall.mpr (by simpa only [dist_comm] using hd)
  have hboundary : ∃ a ∈ frontier A, a ∈ closedBall x δ := by
    by_cases hxA : x ∈ A
    · refine exists_mem_frontier_of_mem_of_not_mem hx hy hxA ?_
      exact fun hyA => h ⟨fun _ => hyA, fun _ => hxA⟩
    · refine exists_mem_frontier_of_mem_of_not_mem hy hx ?_ hxA
      by_contra hyA
      exact h ⟨fun h' => (hxA h').elim, fun h' => (hyA h').elim⟩
  obtain ⟨a, ha, hnear⟩ := hboundary
  rcases mem_insert_iff.mp (frontier_arc_subset ha) with h' | h'
  · left
    simpa only [mem_closedBall, dist_comm, h'] using hnear
  · right
    have hav := mem_singleton_iff.mp h'
    simpa only [mem_closedBall, dist_comm, hav] using hnear

/-- The unsigned visit count of a finite collection of labelled circle points. -/
noncomputable def circleVisitCount {ι : Type*} (starts : Finset ι)
    (x : ι → UnitAddCircle) (A : Set UnitAddCircle) : ℕ := by
  classical
  exact (starts.filter fun i => x i ∈ A).card

/-- Counts candidate points lying within their permitted errors of an endpoint. -/
noncomputable def endpointVisitCount {ι : Type*} (starts : Finset ι)
    (x : ι → UnitAddCircle) (δ : ι → ℝ) (u v : ℝ) : ℕ := by
  classical
  exact (starts.filter fun i =>
    dist (x i) (u : UnitAddCircle) ≤ δ i ∨ dist (x i) (v : UnitAddCircle) ≤ δ i).card

/-- The absolute error of an arc count is at most the number of candidate
points in the union of the two endpoint neighborhoods. Radii may vary by start. -/
theorem abs_circleVisitCount_sub_le_endpointVisitCount {ι : Type*} (starts : Finset ι)
    (x y : ι → UnitAddCircle) (δ : ι → ℝ) (u v : ℝ)
    (hd : ∀ i ∈ starts, dist (x i) (y i) ≤ δ i) :
    |(circleVisitCount starts x (((↑) : ℝ → UnitAddCircle) '' Ico u v) : ℝ) -
        circleVisitCount starts y (((↑) : ℝ → UnitAddCircle) '' Ico u v)| ≤
      endpointVisitCount starts x δ u v := by
  classical
  let A := ((↑) : ℝ → UnitAddCircle) '' Ico u v
  let p (i : ι) : Prop :=
    dist (x i) (u : UnitAddCircle) ≤ δ i ∨ dist (x i) (v : UnitAddCircle) ≤ δ i
  change |((starts.filter fun i => x i ∈ A).card : ℝ) -
      (starts.filter fun i => y i ∈ A).card| ≤ (starts.filter p).card
  simp only [Finset.natCast_card_filter, ← Finset.sum_sub_distrib]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  refine Finset.sum_le_sum fun i hi => ?_
  by_cases hx : x i ∈ A <;> by_cases hy : y i ∈ A
  · simp [hx, hy]
    positivity
  · have hp : p i := dist_endpoint_le_of_arc_disagreement (hd i hi)
      (fun h => hy (h.mp hx))
    simp [hx, hy, hp]
  · have hp : p i := dist_endpoint_le_of_arc_disagreement (hd i hi)
      (fun h => hx (h.mpr hy))
    simp [hx, hy, hp]
  · simp [hx, hy]
    positivity

/-- The BBP residue phase has a certified circle error for every start. -/
theorem dist_bbpResidue_pow_mul_pi_le (n : ℕ) :
    dist (bbpResidue n : UnitAddCircle) (((16 : ℝ)^n * Real.pi : ℝ) : UnitAddCircle)
      ≤ 1 / (15 * ((n : ℝ) + 1)^2) := by
  have h := congrArg (fun x : ℝ => (x : UnitAddCircle)) (fract_pow_mul_pi_eq_bbpResidue_add_tail n)
  simp only [AddCircle.coe_fract, AddCircle.coe_add] at h
  rw [h, dist_comm, dist_eq_norm, add_sub_cancel_left]
  exact QuotientAddGroup.norm_mk_le_norm.trans (by
    rw [Real.norm_eq_abs]
    exact abs_bbpScaledTail_le n)

/-- The interval-count error for the BBP candidate phases is controlled by
their visits to the two endpoints at the certified per-start tail radius. -/
theorem abs_circleVisitCount_bbpResidue_sub_le (starts : Finset ℕ) (u v : ℝ) :
    |(circleVisitCount starts (fun n => (bbpResidue n : UnitAddCircle))
        (((↑) : ℝ → UnitAddCircle) '' Ico u v) : ℝ) -
      circleVisitCount starts (fun n => (((16 : ℝ)^n * Real.pi : ℝ) : UnitAddCircle))
        (((↑) : ℝ → UnitAddCircle) '' Ico u v)| ≤
      endpointVisitCount starts (fun n => (bbpResidue n : UnitAddCircle))
        (fun n => 1 / (15 * ((n : ℝ) + 1)^2)) u v :=
  abs_circleVisitCount_sub_le_endpointVisitCount _ _ _ _ _ _
    (fun n _ => dist_bbpResidue_pow_mul_pi_le n)

end Normality
