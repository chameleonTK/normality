module

public import Normality.RadixWords

@[expose] public section

/-! # Wall's equivalence between normality and equidistribution -/

namespace Normality

open Filter
open scoped Topology

/-- Prefix count strictly below a threshold. For a sequence in `[0,1)`
this is the visit count to `[0,t)`. -/
noncomputable def belowCount (s : ℕ → ℝ) (t : ℝ) (N : ℕ) : ℕ := by
  classical
  exact ((Finset.range N).filter fun n => s n < t).card

private theorem belowCount_mono (s : ℕ → ℝ) {u v : ℝ} (h : u ≤ v) (N : ℕ) :
    belowCount s u N ≤ belowCount s v N := by
  classical
  unfold belowCount
  apply Finset.card_le_card
  intro n hn
  obtain ⟨hnN, hnu⟩ := Finset.mem_filter.mp hn
  exact Finset.mem_filter.mpr ⟨hnN, hnu.trans_le h⟩

/-- Grid intervals beginning at zero are the disjoint union of their cells.
The cutoff can be zero or the total number of cells. -/
theorem belowCount_radixOrbit_eq_sum {b : ℕ} [NeZero b] (x : ℝ) (k a N : ℕ) :
    belowCount (radixOrbit b x) ((a : ℝ) / (b : ℝ) ^ k) N =
      ∑ j ∈ (Finset.univ.filter fun j : Fin (b ^ k) => j.val < a),
        radixIntervalVisitCount b k x j N := by
  classical
  have hb : 0 < (b : ℝ) := by exact_mod_cast NeZero.pos b
  have hpow : 0 < (b : ℝ) ^ k := pow_pos hb _
  let cell (n : ℕ) : Fin (b ^ k) := ⟨⌊(b : ℝ) ^ k * radixOrbit b x n⌋₊, by
    apply (Nat.floor_lt (mul_nonneg hpow.le (radixOrbit_mem_Ico b x n).1)).2
    rw [Nat.cast_pow]
    exact mul_lt_of_lt_one_right hpow (radixOrbit_mem_Ico b x n).2⟩
  have hfiber (j : Fin (b ^ k)) :
      ((Finset.range N).filter fun n => cell n = j).card = radixIntervalVisitCount b k x j N := by
    unfold radixIntervalVisitCount
    apply congrArg Finset.card
    apply Finset.filter_congr
    intro n _
    rw [← Fin.val_inj]
    exact radixFloor_eq_iff x n k j.val
  simp_rw [← hfiber]
  rw [Finset.sum_card_fiberwise_eq_card_filter]
  unfold belowCount
  apply congrArg Finset.card
  ext n
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, cell]
  rw [lt_div_iff₀ hpow, Nat.floor_lt (mul_nonneg hpow.le (radixOrbit_mem_Ico b x n).1),
    mul_comm (radixOrbit b x n)]

private theorem card_gridIndices {d a : ℕ} (ha : a ≤ d) :
    (Finset.univ.filter fun j : Fin d => j.val < a).card = a := by
  rcases ha.eq_or_lt with rfl | h
  · simp
  · have hset : (Finset.univ.filter fun j : Fin d => j.val < a) = Finset.Iio (⟨a, h⟩ : Fin d) := by
      ext j
      simp [Fin.lt_def]
    rw [hset, Fin.card_Iio]

/-- The fixed-grid normality limit for visits below a grid endpoint. -/
theorem tendsto_belowFrequency_radixGrid {b : ℕ} (hb : 2 ≤ b) {x : ℝ}
    (hx : isNormalReal b x) {k a : ℕ} (hk : 0 < k) (ha : a ≤ b ^ k) :
    Tendsto (fun N : ℕ =>
      (belowCount (radixOrbit b x) ((a : ℝ) / (b : ℝ) ^ k) N : ℝ) / N)
      atTop (𝓝 ((a : ℝ) / (b : ℝ) ^ k)) := by
  let : NeZero b := ⟨by omega⟩
  let cells := Finset.univ.filter fun j : Fin (b ^ k) => j.val < a
  have h := tendsto_finsetSum cells fun j _ =>
    (isNormalReal_iff_radixIntervalVisitFrequency hb x).1 hx k hk j
  have hconstant : (∑ _ ∈ cells, (1 : ℝ) / (b : ℝ) ^ k) = (a : ℝ) / (b : ℝ) ^ k := by
    simp [cells, card_gridIndices ha, div_eq_mul_inv, nsmul_eq_mul]
  rw [hconstant] at h
  simpa only [belowCount_radixOrbit_eq_sum, Nat.cast_sum, Finset.sum_div, cells] using h

/-- Approximation by a fixed sufficiently fine grid proves the initial
interval limit at each real threshold in `[0,1]`. -/
theorem tendsto_belowFrequency_radixOrbit {b : ℕ} (hb : 2 ≤ b) {x : ℝ}
    (hx : isNormalReal b x) {t : ℝ} (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    Tendsto (fun N : ℕ => (belowCount (radixOrbit b x) t N : ℝ) / N) atTop (𝓝 t) := by
  rcases ht₁.eq_or_lt with rfl | ht₁
  · simpa [pow_one, show (b : ℝ) ≠ 0 by exact_mod_cast (show b ≠ 0 by omega)] using
      tendsto_belowFrequency_radixGrid hb hx (k := 1) (a := b) (by decide) (by simp)
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hb₁ : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hmesh : Tendsto (fun k : ℕ => 1 / (b : ℝ) ^ k) atTop (𝓝 0) := by
    simpa only [one_div, inv_pow] using
      tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity : 0 ≤ (b : ℝ)⁻¹)
        (inv_lt_one_of_one_lt₀ hb₁)
  obtain ⟨k, hkall⟩ := eventually_atTop.1
    ((eventually_ge_atTop (1 : ℕ)).and (hmesh.eventually_lt_const (half_pos hε)))
  obtain ⟨hk, hfine⟩ := hkall k le_rfl
  let d : ℝ := (b : ℝ) ^ k
  have hd : 0 < d := pow_pos (zero_lt_one.trans hb₁) _
  let a : ℕ := ⌊t * d⌋₊
  have ha : a < b ^ k := by
    apply (Nat.floor_lt (mul_nonneg ht₀ hd.le)).2
    rw [Nat.cast_pow]
    exact mul_lt_of_lt_one_left hd ht₁
  have hlo : (a : ℝ) / d ≤ t := (div_le_iff₀ hd).2 (Nat.floor_le (mul_nonneg ht₀ hd.le))
  have hhi : t < ((a : ℝ) + 1) / d := (lt_div_iff₀ hd).2 (Nat.lt_floor_add_one _)
  have hgap : ((a : ℝ) + 1) / d - (a : ℝ) / d < ε / 2 := by
    rw [← sub_div, add_sub_cancel_left]
    exact hfine
  have hleft := Metric.tendsto_nhds.mp
    (tendsto_belowFrequency_radixGrid hb hx (k := k) (a := a) hk ha.le) (ε / 2) (half_pos hε)
  have hright := Metric.tendsto_nhds.mp
    (tendsto_belowFrequency_radixGrid hb hx (k := k) (a := a + 1) hk (Nat.succ_le_of_lt ha))
      (ε / 2) (half_pos hε)
  filter_upwards [hleft, hright] with N hL hR
  simp only [Real.dist_eq, Nat.cast_add, Nat.cast_one] at hL hR ⊢
  have hlowN := div_le_div_of_nonneg_right
    (Nat.cast_le.mpr (belowCount_mono (radixOrbit b x) hlo N)) (Nat.cast_nonneg N : (0 : ℝ) ≤ N)
  have hhighN := div_le_div_of_nonneg_right
    (Nat.cast_le.mpr (belowCount_mono (radixOrbit b x) hhi.le N))
    (Nat.cast_nonneg N : (0 : ℝ) ≤ N)
  change |(belowCount (radixOrbit b x) ((a : ℝ) / d) N : ℝ) / N - (a : ℝ) / d| < ε / 2 at hL
  change |(belowCount (radixOrbit b x) (((a : ℝ) + 1) / d) N : ℝ) / N -
    ((a : ℝ) + 1) / d| < ε / 2 at hR
  exact abs_lt.mpr ⟨by linarith [(abs_lt.mp hL).1], by linarith [(abs_lt.mp hR).2]⟩

private theorem intervalFrequency_eq_sub_below (s : ℕ → ℝ) {u v : ℝ}
    (huv : u ≤ v) (N : ℕ) :
    (belowCount s v N : ℝ) / N - (belowCount s u N : ℝ) / N =
      (((Finset.range N).filter fun n => u ≤ s n ∧ s n < v).card : ℝ) / N := by
  classical
  have hpart : belowCount s u N + ((Finset.range N).filter fun n => u ≤ s n ∧ s n < v).card =
      belowCount s v N := by
    let belowV := (Finset.range N).filter fun n => s n < v
    have hlower : belowV.filter (fun n => s n < u) = (Finset.range N).filter (fun n => s n < u) := by
      ext n
      simp only [belowV, Finset.mem_filter]
      exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, h.2.trans_le huv⟩, h.2⟩⟩
    have hmiddle : belowV.filter (fun n => ¬ s n < u) =
        (Finset.range N).filter (fun n => u ≤ s n ∧ s n < v) := by
      ext n
      simp only [belowV, Finset.mem_filter, not_lt]
      exact ⟨fun h => ⟨h.1.1, h.2, h.1.2⟩, fun h => ⟨⟨h.1, h.2.2⟩, h.2.1⟩⟩
    unfold belowCount
    rw [← hlower, ← hmiddle]
    exact belowV.card_filter_add_card_filter_not (fun n => s n < u)
  have hcast := congrArg (fun n : ℕ => (n : ℝ)) hpart
  rw [Nat.cast_add] at hcast
  rw [← sub_div]
  congr 1
  linarith

/-- Wall's theorem for canonical fractional digits and half-open intervals. -/
theorem isNormalReal_iff_isUniformlyDistributed_radixOrbit {b : ℕ} (hb : 2 ≤ b) (x : ℝ) :
    isNormalReal b x ↔ isUniformlyDistributed (radixOrbit b x) := by
  constructor
  · intro hx
    refine ⟨radixOrbit_mem_Ico b x, ?_⟩
    intro u v hu huv hv
    have h := (tendsto_belowFrequency_radixOrbit hb hx (hu.trans huv.le) hv).sub
      (tendsto_belowFrequency_radixOrbit hb hx hu (huv.le.trans hv))
    simpa only [intervalFrequency_eq_sub_below _ huv.le] using h
  · intro hx
    rw [isNormalReal_iff_radixIntervalVisitFrequency hb]
    intro k _ a
    have hb₀ : 0 < (b : ℝ) := by exact_mod_cast (show 0 < b by omega)
    have hd : 0 < (b : ℝ) ^ k := pow_pos hb₀ _
    have ha : (a.val : ℝ) + 1 ≤ (b : ℝ) ^ k := by
      exact_mod_cast Nat.succ_le_of_lt a.isLt
    have h := hx.2 ((a.val : ℝ) / (b : ℝ) ^ k) (((a.val : ℝ) + 1) / (b : ℝ) ^ k)
      (by positivity) (div_lt_div_of_pos_right (lt_add_one _) hd)
      ((div_le_iff₀ hd).2 (by simpa only [one_mul] using ha))
    simpa only [radixIntervalVisitCount, radixInterval, Set.mem_Ico, ← sub_div, add_sub_cancel_left]
      using h

end Normality
