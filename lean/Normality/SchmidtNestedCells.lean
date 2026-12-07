module

public import Normality.SchmidtRadixStages

@[expose] public section

namespace Normality

/-- A radix grid cell of width equal to the inverse radix power at its
precision. The integer numerator is unrestricted. -/
structure SchmidtCell where
  base : RadixBase
  precision : ℕ
  numerator : ℤ

namespace SchmidtCell

instance (c : SchmidtCell) : NeZero c.base.val := ⟨by have := c.base.property; omega⟩

/-- Left grid endpoint. -/
noncomputable def left (c : SchmidtCell) : ℝ := (c.numerator : ℝ)/(c.base.val : ℝ)^c.precision

/-- Right grid endpoint. -/
noncomputable def right (c : SchmidtCell) : ℝ := ((c.numerator : ℝ)+1)/(c.base.val : ℝ)^c.precision

/-- The closed version of a grid cell. -/
noncomputable def closed (c : SchmidtCell) : Set ℝ := Set.Icc c.left c.right

/-- The half-open version of a grid cell, used for canonical digits. -/
noncomputable def interval (c : SchmidtCell) : Set ℝ := Set.Ico c.left c.right

private theorem base_pos (c : SchmidtCell) : (0 : ℝ) < c.base.val :=
  Nat.cast_pos.mpr (NeZero.pos _)

theorem right_sub_left (c : SchmidtCell) :
    c.right-c.left = 1/(c.base.val : ℝ)^c.precision := by
  rw [right, left, ← sub_div, add_sub_cancel_left]

theorem left_lt_right (c : SchmidtCell) : c.left < c.right := by
  rw [← sub_pos, right_sub_left]
  exact one_div_pos.mpr (pow_pos c.base_pos _)

/-- Appending a word gives a cell at the refined precision. -/
def child (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) : SchmidtCell where
  base := c.base
  precision := c.precision+L
  numerator := c.numerator*(c.base.val : ℤ)^L+((radixWordEquiv c.base.val L w).val : ℤ)

/-- The child starts at the parent left endpoint plus the word's value. -/
theorem child_left (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) :
    (c.child w).left = c.left + ((radixWordEquiv c.base.val L w).val : ℝ)/(c.base.val : ℝ)^(c.precision+L) := by
  simp only [child, left, Int.cast_add, Int.cast_mul, Int.cast_pow, Int.cast_natCast, add_div]
  have hp := pow_pos c.base_pos L
  rw [pow_add, mul_div_mul_right _ _ hp.ne']

/-- The child ends one refined grid step after its left endpoint. -/
theorem child_right (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) :
    (c.child w).right = c.left +
      (((radixWordEquiv c.base.val L w).val : ℝ)+1)/(c.base.val : ℝ)^(c.precision+L) := by
  have hw := (c.child w).right_sub_left
  change (c.child w).right-(c.child w).left = 1/(c.base.val : ℝ)^(c.precision+L) at hw
  rw [sub_eq_iff_eq_add, child_left] at hw
  rw [hw]
  rw [add_div]
  ring

theorem left_le_child_left (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) :
    c.left ≤ (c.child w).left := by
  rw [child_left]
  exact le_add_of_nonneg_right (div_nonneg (Nat.cast_nonneg _) (pow_pos c.base_pos _).le)

theorem child_right_le_right (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) :
    (c.child w).right ≤ c.right := by
  have hidx : ((radixWordEquiv c.base.val L w).val : ℝ)+1 ≤ (c.base.val : ℝ)^L := by
    exact_mod_cast Nat.succ_le_of_lt (radixWordEquiv c.base.val L w).isLt
  have hK := pow_pos c.base_pos c.precision
  have hL := pow_pos c.base_pos L
  have hright : c.right = c.left+1/(c.base.val : ℝ)^c.precision := by rw [right, left, add_div]
  rw [child_right, hright, pow_add,
    mul_comm ((c.base.val : ℝ)^c.precision), ← div_div]
  exact add_le_add_right (div_le_div_of_nonneg_right ((div_le_one hL).mpr hidx) hK.le) _

theorem child_right_lt_right (c : SchmidtCell) {L : ℕ} (hL : 0 < L)
    (w : Fin L → Fin c.base.val) (hw : ∀ j, (w j).val+1 < c.base.val) :
    (c.child w).right < c.right := by
  rw [child_right]
  exact schmidt_radix_child_upper_lt hL c.numerator w hw

theorem child_closed_subset (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) :
    (c.child w).closed ⊆ c.closed := by
  intro x hx
  exact ⟨(c.left_le_child_left w).trans hx.1, hx.2.trans (c.child_right_le_right w)⟩

theorem child_interval_subset (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) :
    (c.child w).interval ⊆ c.interval := by
  intro x hx
  exact ⟨(c.left_le_child_left w).trans hx.1, hx.2.trans_le (c.child_right_le_right w)⟩

/-- The appended word is part of the canonical expansion of every real
in the half-open child cell. -/
theorem child_occursAt (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val) {x : ℝ}
    (hx : x ∈ (c.child w).interval) : occursAt (radixDigits c.base.val x) w c.precision := by
  apply occursAt_of_mem_radix_extension_interval w c.precision c.numerator x
  change x ∈ Set.Ico (c.child w).left (c.child w).right at hx
  rw [child_left, child_right, left] at hx
  exact hx

/-- Omission of a digit throughout the appended word persists throughout
its corresponding position interval in the canonical expansion. -/
theorem child_omits (c : SchmidtCell) {L : ℕ} (w : Fin L → Fin c.base.val)
    (d : Fin c.base.val) (hd : ∀ j, w j ≠ d) {x : ℝ} (hx : x ∈ (c.child w).interval)
    {j : ℕ} (hj : c.precision ≤ j) (hj' : j < c.precision+L) :
    radixDigits c.base.val x j ≠ d := by
  let i : Fin L := ⟨j-c.precision, by omega⟩
  have h := c.child_occursAt w hx i
  have he : c.precision+i.val = j := Nat.add_sub_of_le hj
  rw [he] at h
  rw [h]
  exact hd i

/-- A sufficiently fine chosen radix grid has a closed cell strictly
inside the parent, even when the grid uses a different base. -/
theorem exists_strict_inside (parent : SchmidtCell) (b : RadixBase) (K : ℕ)
    (h : 2 < (parent.right-parent.left)*(b.val : ℝ)^K) :
    ∃ a : ℤ, parent.left < (SchmidtCell.mk b K a).left ∧
      (SchmidtCell.mk b K a).right < parent.right := by
  exact schmidt_exists_radix_cell b.property h

/-- Nested closed cells with strictly decreasing right endpoints have a
common point in all their half-open versions. -/
theorem exists_mem_interval_of_nested (C : ℕ → SchmidtCell)
    (hleft : ∀ n, (C n).left ≤ (C (n+1)).left)
    (hright : ∀ n, (C (n+1)).right < (C n).right) :
    ∃ x : ℝ, ∀ n, x ∈ (C n).interval := by
  let X := Set.range fun n => (C n).left
  have hmono : Monotone (fun n => (C n).left) := monotone_nat_of_le_succ hleft
  have hanti : Antitone (fun n => (C n).right) := antitone_nat_of_succ_le (fun n => (hright n).le)
  have hbound (j : ℕ) : (C j).right ∈ upperBounds X := by
    rintro _ ⟨i, rfl⟩
    rcases le_total i j with hij | hji
    · exact (hmono hij).trans (C j).left_lt_right.le
    · exact (C i).left_lt_right.le.trans (hanti hji)
  have hnonempty : X.Nonempty := Set.range_nonempty _
  refine ⟨sSup X, fun n => ⟨?_, ?_⟩⟩
  · exact le_csSup ⟨(C 0).right, hbound 0⟩ ⟨n, rfl⟩
  · exact (csSup_le hnonempty (hbound (n+1))).trans_lt (hright n)

end SchmidtCell

end Normality
