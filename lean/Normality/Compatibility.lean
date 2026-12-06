module

public import Normality.Radix
public import Normality.External.NormalNumber

@[expose] public section

/-!
# Compatibility with the pinned Formal Conjectures definition

`Normality.External.NormalNumber` is an unmodified source copy at revision
9097e2f90e66d2f6244209cb1c07f7120d17ec53. The bridge uses an explicit base
restriction, includes the upstream empty-word case, and identifies the exact
all-starts counts. It imports no conjecture about π.
-/

namespace Normality

open Filter
open scoped Topology

/-- The two canonical digit definitions agree, including radix endpoints. -/
theorem radixDigits_val_eq_digitSeq {b : ℕ} [NeZero b] (x : ℝ) (n : ℕ) :
    (radixDigits b x n).val = NormalNumber.digitSeq b x n := by
  simp only [radixDigits, Real.digits, Fin.val_ofNat, NormalNumber.digitSeq,
    mul_comm (Int.fract x)]

/-- A bounded natural-valued word has the same finite count as its `Fin b` lift. -/
theorem occurrenceCount_eq_upstream {b k : ℕ} [NeZero b] (x : ℝ)
    (w : Fin k → ℕ) (hw : ∀ j, w j < b) (N : ℕ) :
    occurrenceCount (radixDigits b x) (fun j => ⟨w j, hw j⟩) N =
      ((Finset.range N).filter fun i =>
        ∀ j : Fin k, NormalNumber.digitSeq b x (i + j) = w j).card := by
  classical
  unfold occurrenceCount
  congr 1
  ext i
  simp only [Finset.mem_filter, occursAt, ← Fin.val_inj, radixDigits_val_eq_digitSeq]

/-- The empty word is counted once at each starting position. -/
theorem occurrenceCount_empty {b : ℕ} (x : ℕ → Fin b) (w : Fin 0 → Fin b) (N : ℕ) :
    occurrenceCount x w N = N := by
  classical
  simp [occurrenceCount, occursAt]

/-- Local positive-length normality equals the pinned upstream all-length predicate. -/
theorem isNormalReal_iff_upstream {b : ℕ} (hb : 2 ≤ b) (x : ℝ) :
    isNormalReal b x ↔ NormalNumber.IsNormalInBase b x := by
  have hb₀ : b ≠ 0 := by omega
  let : NeZero b := ⟨hb₀⟩
  simp only [isNormalReal, dite_eq_left hb₀, isNormalStream, hb, true_and]
  constructor
  · intro h k w hw
    rw [← show (fun N : ℕ =>
        (occurrenceCount (radixDigits b x) (fun j => ⟨w j, hw j⟩) N : ℝ) / N) =
        (fun N : ℕ =>
          (((Finset.range N).filter fun i =>
            ∀ j : Fin k, NormalNumber.digitSeq b x (i + j) = w j).card : ℝ) / N) from
        funext fun N => by rw [occurrenceCount_eq_upstream]]
    by_cases hk : k = 0
    · subst k
      simp only [occurrenceCount_empty, pow_zero, div_one]
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
      exact (div_self (by exact_mod_cast Nat.ne_of_gt hN)).symm
    · exact h k (Nat.pos_of_ne_zero hk) _
  · intro h k _ w
    have hw := h k (fun j => (w j).val) (fun j => (w j).isLt)
    simpa only [← occurrenceCount_eq_upstream x (fun j => (w j).val)
      (fun j => (w j).isLt)] using hw

/-- Compatibility also holds for the universally quantified absolute predicate. -/
theorem isAbsolutelyNormal_iff_upstream (x : ℝ) :
    isAbsolutelyNormal x ↔ NormalNumber.IsAbsolutelyNormal x := by
  unfold isAbsolutelyNormal NormalNumber.IsAbsolutelyNormal
  exact forall_congr' fun b => forall_congr' fun hb => isNormalReal_iff_upstream hb x

end Normality
