module

public import Normality.RationalOrbits
public import Normality.BBPOrbit
public import Normality.CircleIntervals
public import Mathlib.Analysis.Real.Pi.Irrational

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- Eventually every term is arbitrarily close to some member of a fixed finite set. -/
def ApproachesFiniteSet {X : Type*} [MetricSpace X] (u : ℕ → X) : Prop :=
  ∃ s : Set X, s.Finite ∧ ∀ ε > 0, ∀ᶠ n in atTop, ∃ y ∈ s, dist (u n) y < ε

/-- A vanishing perturbation of a sequence preserves its approach to a finite set. -/
theorem ApproachesFiniteSet.of_tendsto_dist {X : Type*} [MetricSpace X] {u v : ℕ → X}
    (hu : ApproachesFiniteSet u) (h : Tendsto (fun n => dist (u n) (v n)) atTop (𝓝 0)) :
    ApproachesFiniteSet v := by
  obtain ⟨s, hs, hu⟩ := hu
  refine ⟨s, hs, fun ε hε => ?_⟩
  filter_upwards [hu (ε / 2) (by positivity),
    (tendsto_order.1 h).2 (ε / 2) (by positivity)] with n hnear hdiff
  obtain ⟨y, hy, hd⟩ := hnear
  refine ⟨y, hy, (dist_triangle _ (u n) _).trans_lt ?_⟩
  rw [dist_comm (v n) (u n)]
  linarith

private theorem exists_pos_le_dist_of_finite {X : Type*} [MetricSpace X]
    {s : Set X} (hs : s.Finite) :
    ∃ δ > (0 : ℝ), ∀ x ∈ s, ∀ y ∈ s, x ≠ y → δ ≤ dist x y := by
  let pairs : Set (X × X) := {p | p.1 ∈ s ∧ p.2 ∈ s ∧ p.1 ≠ p.2}
  have hpairs : pairs.Finite := (hs.prod hs).subset (fun _ hp => ⟨hp.1, hp.2.1⟩)
  by_cases h : pairs.Nonempty
  · obtain ⟨p, hp, hmin⟩ := Set.exists_min_image pairs (fun p => dist p.1 p.2) hpairs h
    exact ⟨dist p.1 p.2, dist_pos.mpr hp.2.2, fun x hx y hy hxy => hmin (x, y) ⟨hx, hy, hxy⟩⟩
  · exact ⟨1, zero_lt_one, fun x hx y hy hxy => (h ⟨(x, y), hx, hy, hxy⟩).elim⟩

private theorem norm_nsmul_circle_eq_of_small (b : ℕ) (x : UnitAddCircle)
    (hsmall : (b : ℝ) * ‖x‖ ≤ 1 / 2) : ‖b • x‖ = (b : ℝ) * ‖x‖ := by
  induction x using QuotientAddGroup.induction_on with
  | H a =>
    let t : ℝ := a - (round a : ℤ)
    have hround : (((round a : ℤ) : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).mpr ⟨round a, by simp⟩
    have ht : (t : UnitAddCircle) = (a : UnitAddCircle) := by
      rw [show t = a - (round a : ℤ) by rfl, AddCircle.coe_sub, hround, sub_zero]
    have hnorm : ‖(a : UnitAddCircle)‖ = |t| := by
      rw [AddCircle.norm_eq]
      simp [t]
    change ‖b • (a : UnitAddCircle)‖ = (b : ℝ) * ‖(a : UnitAddCircle)‖
    rw [← ht, ← AddCircle.coe_nsmul, nsmul_eq_mul, ht, hnorm]
    have habs : |(b : ℝ) * t| = (b : ℝ) * |t| := by
      rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg b)]
    rw [← habs]
    apply (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2
    rw [habs, ← hnorm, abs_one]
    exact hsmall

/-- Multiplication by the base expands the circle distance exactly when the
expanded distance lies in the half-period chart. -/
theorem dist_nsmul_circle_eq_of_small (b : ℕ) (x y : UnitAddCircle)
    (hsmall : (b : ℝ) * dist x y ≤ 1 / 2) :
    dist (b • x) (b • y) = (b : ℝ) * dist x y := by
  simpa only [dist_eq_norm, nsmul_sub] using
    norm_nsmul_circle_eq_of_small b (x - y) (by simpa only [dist_eq_norm] using hsmall)

/-- An orbit that approaches a finite set must eventually lie exactly in that set. -/
theorem circleMul_eventually_mem_of_approaches_finite {b : ℕ} (hb : 2 ≤ b)
    (x : UnitAddCircle) {s : Set UnitAddCircle} (hs : s.Finite)
    (hclose : ∀ ε > 0, ∀ᶠ n in atTop, ∃ y ∈ s, dist (b ^ n • x) y < ε) :
    ∃ N : ℕ, ∀ n : ℕ, b ^ (N + n) • x ∈ s := by
  classical
  let S := s ∪ (fun y : UnitAddCircle => b • y) '' s
  have hS : S.Finite := hs.union (hs.image _)
  obtain ⟨δ, hδ, hsep⟩ := exists_pos_le_dist_of_finite hS
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  let ε : ℝ := min (δ / ((b : ℝ) + 1)) (1 / (2 * b))
  have hε : 0 < ε := lt_min (by positivity) (by positivity)
  have hsmall : (b : ℝ) * ε ≤ 1 / 2 := by
    have h := (le_div_iff₀ (show 0 < 2 * (b : ℝ) by positivity)).1 (min_le_right
      (δ / ((b : ℝ) + 1)) (1 / (2 * (b : ℝ))))
    linarith
  have hgap : (b : ℝ) * ε + ε ≤ δ := by
    have h := (le_div_iff₀ (show 0 < (b : ℝ) + 1 by positivity)).1 (min_le_left
      (δ / ((b : ℝ) + 1)) (1 / (2 * (b : ℝ))))
    linarith
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hclose ε hε)
  let orbit : ℕ → UnitAddCircle := fun n => b ^ (N + n) • x
  have horbit (n : ℕ) : orbit (n + 1) = b • orbit n := by
    simp only [orbit, ← Nat.add_assoc, pow_succ', mul_smul]
  have hex (n : ℕ) : ∃ y ∈ s, dist (orbit n) y < ε := hN _ (by omega)
  choose w hmem hw using hex
  have hexpand (n : ℕ) :
      dist (orbit (n + 1)) (b • w n) = (b : ℝ) * dist (orbit n) (w n) := by
    rw [horbit, dist_nsmul_circle_eq_of_small]
    exact (mul_le_mul_of_nonneg_left (hw n).le (Nat.cast_nonneg _)).trans hsmall
  have hstep (n : ℕ) : b • w n = w (n + 1) := by
    by_contra hne
    have hsep' := hsep (b • w n) (Or.inr ⟨w n, hmem n, rfl⟩) (w (n + 1))
      (Or.inl (hmem (n + 1))) hne
    have htriangle := dist_triangle (b • w n) (orbit (n + 1)) (w (n + 1))
    rw [dist_comm (b • w n) (orbit (n + 1)), hexpand] at htriangle
    have hbpos : (0 : ℝ) < b := by positivity
    have hbound := add_lt_add (mul_lt_mul_of_pos_left (hw n) hbpos) (hw (n + 1))
    exact (not_lt_of_ge hsep') (htriangle.trans_lt (hbound.trans_le hgap))
  have hpow (n k : ℕ) :
      dist (orbit (n + k)) (w (n + k)) = (b : ℝ) ^ k * dist (orbit n) (w n) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [← Nat.add_assoc, ← hstep (n + k), hexpand, ih, pow_succ', mul_assoc]
  refine ⟨N, fun n => ?_⟩
  have heq : orbit n = w n := by
    by_contra hne
    have hpos : 0 < dist (orbit n) (w n) := dist_pos.mpr hne
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (ε / dist (orbit n) (w n)) hbR
    have hlarge := (div_lt_iff₀ hpos).1 hk
    exact (not_lt_of_ge hlarge.le) (by simpa only [hpow] using hw (n + k))
  rw [show b ^ (N + n) • x = orbit n from rfl, heq]
  exact hmem n

private theorem exists_real_ratCast_of_nsmul_coe_eq {x : ℝ} {m : ℕ} (hm : 0 < m)
    (q : ℚ) (h : m • (x : UnitAddCircle) = ((q : ℝ) : UnitAddCircle)) :
    ∃ r : ℚ, (r : ℝ) = x := by
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, ← sub_eq_zero, ← AddCircle.coe_sub] at h
  obtain ⟨j, hj⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).mp h
  have hmR : (0 : ℝ) < m := Nat.cast_pos.mpr hm
  refine ⟨(q + j) / m, ?_⟩
  push_cast
  apply (div_eq_iff hmR.ne').2
  simp only [zsmul_eq_mul, mul_one] at hj
  linarith

/-- A finite attractor for multiplication by a fixed integer base forces
the initial circle point to have a rational representative. -/
theorem exists_ratCast_of_circleMul_approachesFiniteSet {b : ℕ} (hb : 2 ≤ b)
    (x : UnitAddCircle) (hx : ApproachesFiniteSet (fun n => b ^ n • x)) :
    ∃ q : ℚ, ((q : ℝ) : UnitAddCircle) = x := by
  obtain ⟨s, hs, hclose⟩ := hx
  obtain ⟨N, hN⟩ := circleMul_eventually_mem_of_approaches_finite hb x hs hclose
  obtain ⟨i, -, j, -, hij, heq⟩ := Set.infinite_univ.exists_lt_map_eq_of_mapsTo
    (fun n _ => hN n) hs
  have hperiodic : b ^ (j - i) • (b ^ (N + i) • x) = b ^ (N + i) • x := by
    rw [smul_smul, ← pow_add, show j - i + (N + i) = N + j by omega]
    exact heq.symm
  obtain ⟨q, hq⟩ := exists_ratCast_of_circleMul_periodic hb (by omega) _ hperiodic
  induction x using QuotientAddGroup.induction_on with
  | H y =>
    obtain ⟨r, hr⟩ := exists_real_ratCast_of_nsmul_coe_eq
      (pow_pos (show 0 < b by omega) _) q hq.symm
    exact ⟨r, congrArg (fun a : ℝ => (a : UnitAddCircle)) hr⟩

/-- A forced orbit approaching a finite set has a rational encoded circle point. -/
theorem exists_ratCast_of_forcedCircleOrbit_approachesFiniteSet {b : ℕ} (hb : 2 ≤ b)
    {r : ℕ → ℝ} (hr : Tendsto r atTop (𝓝 0)) (x₀ : UnitAddCircle)
    (h : ApproachesFiniteSet (forcedCircleOrbit b r x₀)) :
    ∃ q : ℚ, ((q : ℝ) : UnitAddCircle) = encodedCirclePoint b r x₀ :=
  exists_ratCast_of_circleMul_approachesFiniteSet hb _
    (h.of_tendsto_dist (tendsto_dist_forcedCircleOrbit hb hr x₀))

/-- The specific BBP recurrence cannot approach any finite subset of the circle. -/
theorem not_bbp_forcedCircleOrbit_approachesFiniteSet :
    ¬ ApproachesFiniteSet (forcedCircleOrbit 16 bbpForcing 0) := by
  intro h
  obtain ⟨q, hq⟩ := exists_ratCast_of_circleMul_approachesFiniteSet (b := 16) (by decide) _
    (h.of_tendsto_dist tendsto_dist_bbp_forcedCircleOrbit)
  obtain ⟨r, hr⟩ := exists_real_ratCast_of_nsmul_coe_eq (m := 1) (by decide)
    q (by simpa only [one_nsmul] using hq.symm)
  exact irrational_pi ⟨r, hr⟩

/-- If the BBP recurrence satisfies the strong finite-attractor/equidistribution
dichotomy, then π is normal in base 16. The dichotomy is a premise. -/
theorem isNormalReal_pi_base16_of_bbp_dichotomy
    (h : ApproachesFiniteSet (forcedCircleOrbit 16 bbpForcing 0) ∨
      isUniformlyDistributedCircle (forcedCircleOrbit 16 bbpForcing 0)) :
    isNormalReal 16 Real.pi :=
  (isNormalReal_iff_isUniformlyDistributedCircle_power (by decide) Real.pi).2
    (isUniformlyDistributedCircle_bbp_iff.1 (h.resolve_left
      not_bbp_forcedCircleOrbit_approachesFiniteSet))

end Normality
