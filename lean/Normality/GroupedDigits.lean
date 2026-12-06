module

public import Normality.BasePowers
public import Normality.RadixWords
public import Normality.FinitePrefix

@[expose] public section

namespace Normality

open scoped Classical
open Filter
open scoped Topology

/-- The canonical base-`b^m` digit at index `n` encodes precisely the
length-`m` block starting at `m*n` in the canonical base-`b` stream. -/
theorem radixDigits_basePow_eq_groupedWord {b : ℕ} [NeZero b]
    (m n : ℕ) (x : ℝ) [NeZero (b^m)] :
    radixDigits (b^m) x n =
      radixWordEquiv b m (fun i => radixDigits b x (m*n + i.val)) := by
  have horbit : radixOrbit (b^m) x n = radixOrbit b x (m*n) := by
    simp only [radixOrbit, Nat.cast_pow, pow_mul]
  apply Fin.ext
  rw [radixDigits_val_eq_floor, horbit, Nat.cast_pow, ← Nat.cast_inj (R := ℝ)]
  have hword := radixWordEquiv_prefix (fun j => radixDigits b x (m*n + j)) m
  rw [radixPrefix_eq_floor] at hword
  exact hword.symm

/-- An aligned occurrence of a length-`m` word is a one-digit occurrence in the power base. -/
theorem occursAt_aligned_iff_powerDigit {b m : ℕ} [NeZero b] [NeZero (b^m)]
    (w : Fin m → Fin b) (x : ℝ) (n : ℕ) :
    occursAt (radixDigits b x) w (m*n) ↔
      radixDigits (b^m) x n = radixWordEquiv b m w := by
  rw [radixDigits_basePow_eq_groupedWord, (radixWordEquiv b m).injective.eq_iff]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

/-- At a whole-group cutoff, the full count is the sum of the counts
of the residue phases, including starts that cross a group boundary. -/
theorem occurrenceCount_grouped_phases {b k : ℕ} (s : ℕ → Fin b) (w : Fin k → Fin b)
    (m N : ℕ) :
    occurrenceCount s w (m * N) =
      ∑ r ∈ Finset.range m, ∑ n ∈ Finset.range N,
        (if occursAt s w (m * n + r) then 1 else 0) := by
  classical
  rw [occurrenceCount_eq_sum_indicator, mul_comm m N, ← Fin.sum_univ_eq_sum_range]
  symm
  simp only [← Fin.sum_univ_eq_sum_range]
  rw [Finset.sum_comm, ← Finset.sum_product' _ _
    (fun (n : Fin N) (r : Fin m) => if occursAt s w (m * n.val + r.val) then 1 else 0),
    Finset.univ_product_univ]
  refine Fintype.sum_equiv (finProdFinEquiv : Fin N × Fin m ≃ Fin (N*m)) _ _ (fun p => ?_)
  change (if occursAt s w (m * p.1.val + p.2.val) then 1 else 0) =
    (if occursAt s w (p.2.val + m * p.1.val) then 1 else 0)
  rw [add_comm]

/-- One-digit frequencies for the canonical expansion. -/
def isSimplyNormalReal (b : ℕ) (x : ℝ) : Prop :=
  2 ≤ b ∧ ∀ hb : NeZero b, ∀ digit : Fin b,
    Tendsto (fun N : ℕ => (occurrenceCount (@radixDigits b hb x) (fun _ : Fin 1 => digit) N : ℝ) /
      (N : ℝ)) atTop (𝓝 (1 / (b : ℝ)))

/-- A normal real has uniform one-digit frequencies in every positive
power of its base. -/
theorem IsNormalReal.simplyNormal_basePow {b m : ℕ} {x : ℝ}
    (h : isNormalReal b x) (hm : 0 < m) : isSimplyNormalReal (b^m) x := by
  have hb0 : b ≠ 0 := by
    intro he
    subst b
    simp [isNormalReal] at h
  have hb : 2 ≤ b := by
    have hn : isNormalStream b (@radixDigits b ⟨hb0⟩ x) := by
      simpa only [isNormalReal, dite_eq_left hb0] using h
    exact hn.1
  have hd : 2 ≤ b^m := one_lt_pow₀ (show 1 < b by omega) hm.ne'
  have hn := (isNormalReal_basePow_iff hb hm x).2 h
  refine ⟨hd, fun hd0 digit => ?_⟩
  have hall : isNormalStream (b^m) (@radixDigits (b^m) hd0 x) := by
    simpa only [isNormalReal, dite_eq_left hd0.out] using hn
  simpa only [pow_one] using hall.2 1 Nat.one_pos (fun _ : Fin 1 => digit)

end Normality
