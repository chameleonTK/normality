module

public import Normality.EditDensity

@[expose] public section

namespace Normality

open Filter
open scoped Topology BigOperators Classical

/-- Agreement after a fixed prefix is a special case of zero-density substitution. -/
theorem isNormalStream_iff_of_eq_after_prefix {b d : ℕ} (x y : ℕ → Fin b)
    (h : ∀ n, d ≤ n → x n = y n) : isNormalStream b x ↔ isNormalStream b y := by
  apply isNormalStream_iff_of_densityZero_edits
  apply (hasDensityZero_iff_tendsto _).2
  have hcard (N : ℕ) : (changedPositions x y N).card ≤ d := by
    rw [← Finset.card_range d]
    apply Finset.card_le_card
    intro n hn
    simp only [changedPositions, Finset.mem_filter, Finset.mem_range] at hn ⊢
    exact Nat.lt_of_not_ge (fun hdn => hn.2 (h n hdn))
  have hlimit : Tendsto (fun N : ℕ => (d : ℝ) / N) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  refine squeeze_zero (fun N => by positivity) (fun N => ?_) hlimit
  exact div_le_div_of_nonneg_right (by exact_mod_cast hcard N) (Nat.cast_nonneg N)

theorem occurrenceCount_eq_sum_indicator {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (N : ℕ) :
    occurrenceCount x w N = ∑ n ∈ Finset.range N, (if occursAt x w n then 1 else 0) := by
  classical
  rw [← Finset.sum_filter]
  simp [occurrenceCount]

/-- Splitting the original start range at `d` gives the exact count after deletion. -/
theorem occurrenceCount_add_prefix {b k : ℕ} (x : ℕ → Fin b) (w : Fin k → Fin b)
    (d N : ℕ) :
    occurrenceCount x w (d + N) =
      occurrenceCount x w d + occurrenceCount (fun n => x (d + n)) w N := by
  classical
  simp only [occurrenceCount_eq_sum_indicator, Finset.sum_range_add]
  congr 1
  apply Finset.sum_congr rfl
  intro n _
  by_cases hocc : occursAt (fun i => x (d + i)) w n
    <;> simp only [occursAt] at hocc
    <;> simp [occursAt, Nat.add_assoc, hocc]

/-- Over the same number of starts, deletion changes each word's count by at most
the number of deleted digits. This also covers words crossing the deletion point. -/
theorem abs_occurrenceCount_sub_drop_le {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (d N : ℕ) :
    |(occurrenceCount x w N : ℝ) - occurrenceCount (fun n => x (d + n)) w N| ≤ d := by
  have hleft := occurrenceCount_mono x w (Nat.le_add_left N d)
  rw [occurrenceCount_add_prefix] at hleft
  have hright := occurrenceCount_add_prefix x w N d
  rw [Nat.add_comm N d, occurrenceCount_add_prefix] at hright
  have h1 := occurrenceCount_le_starts x w d
  have h2 := occurrenceCount_le_starts (fun n => x (N + n)) w d
  have hupper : occurrenceCount x w N ≤ occurrenceCount (fun n => x (d + n)) w N + d := by
    omega
  have hlower : occurrenceCount (fun n => x (d + n)) w N ≤ occurrenceCount x w N + d := by
    omega
  refine abs_le.mpr ⟨?_, ?_⟩
  · exact (neg_le_sub_iff_le_add).2 (by exact_mod_cast hlower)
  · exact (sub_le_iff_le_add').2 (by exact_mod_cast hupper)

/-- Deleting any fixed prefix preserves symbolic normality in both directions. -/
theorem isNormalStream_iff_drop_prefix {b : ℕ} (x : ℕ → Fin b) (d : ℕ) :
    isNormalStream b x ↔ isNormalStream b (fun n => x (d + n)) := by
  simp only [isNormalStream]
  refine and_congr_right (fun _ => forall_congr' (fun k => forall_congr' (fun _ =>
    forall_congr' (fun w => ?_))))
  apply tendsto_iff_of_dist
  have hlimit : Tendsto (fun N : ℕ => (d : ℝ) / N) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  refine squeeze_zero (fun _ => dist_nonneg) (fun N => ?_) hlimit
  rw [Real.dist_eq, ← sub_div, abs_div, abs_of_nonneg (show (0 : ℝ) ≤ N from Nat.cast_nonneg N)]
  exact div_le_div_of_nonneg_right (abs_occurrenceCount_sub_drop_le x w d N)
    (Nat.cast_nonneg N)

/-- If a stream agrees with `x` after an arbitrary prepended prefix, it is normal
exactly when `x` is normal. -/
theorem isNormalStream_iff_prepend_prefix {b : ℕ} (x y : ℕ → Fin b) (d : ℕ)
    (h : ∀ n, y (d + n) = x n) : isNormalStream b y ↔ isNormalStream b x := by
  rw [isNormalStream_iff_drop_prefix y d, funext h]

end Normality
