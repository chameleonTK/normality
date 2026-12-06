module

public import Normality.Radix

@[expose] public section

/-!
# Exact correspondence between words and radix intervals
-/

namespace Normality

open Filter
open scoped Topology

/-- The integer represented by a length-`k` base-`b` word, with the
most significant digit first. All indices below `b ^ k` occur. -/
def radixWordEquiv (b k : ℕ) : (Fin k → Fin b) ≃ Fin (b ^ k) :=
  (Equiv.arrowCongr Fin.revPerm (Equiv.refl (Fin b))).trans finFunctionFinEquiv

theorem radixWordEquiv_val {b k : ℕ} (w : Fin k → Fin b) :
    (radixWordEquiv b k w).val = ∑ i : Fin k, (w i).val * b ^ (k - (i.val + 1)) := by
  calc
    (radixWordEquiv b k w).val = ∑ i : Fin k, (w i.rev).val * b ^ i.val := by
      simp only [radixWordEquiv, Equiv.trans_apply, finFunctionFinEquiv_apply,
        Equiv.arrowCongr_apply, Function.comp_apply, Fin.revPerm_symm, Fin.revPerm_apply,
        Equiv.refl_apply]
    _ = ∑ i : Fin k, (w i).val * b ^ (k - (i.val + 1)) := by
      simpa only [Fin.revPerm_apply, Fin.rev_rev, Fin.val_rev] using
        (Equiv.sum_comp Fin.revPerm (fun i : Fin k => (w i.rev).val * b ^ i.val)).symm

/-- The half-open interval associated to the index of a radix word. -/
def radixInterval (b k : ℕ) (a : Fin (b ^ k)) : Set ℝ :=
  Set.Ico ((a.val : ℝ) / (b : ℝ) ^ k) (((a.val : ℝ) + 1) / (b : ℝ) ^ k)

theorem radixWordEquiv_prefix {b : ℕ} [NeZero b] (s : ℕ → Fin b) (k : ℕ) :
    ((radixWordEquiv b k (fun i => s i.val)).val : ℝ) =
      (b : ℝ) ^ k * ∑ i ∈ Finset.range k, Real.ofDigitsTerm s i := by
  rw [radixWordEquiv_val, Nat.cast_sum, Finset.mul_sum, ← Fin.sum_univ_eq_sum_range]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Nat.cast_mul, Nat.cast_pow, Real.ofDigitsTerm]
  have hpow : (b : ℝ) ^ k = (b : ℝ) ^ (k - (i.val + 1)) * (b : ℝ) ^ (i.val + 1) := by
    rw [← pow_add, Nat.sub_add_cancel (Nat.succ_le_of_lt i.isLt)]
  have hb : (b : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne b
  rw [hpow]
  field_simp

/-- A word occurs precisely when the shifted orbit lies in its radix interval. -/
theorem occursAt_radixDigits_iff {b k : ℕ} [NeZero b] (x : ℝ) (w : Fin k → Fin b) (n : ℕ) :
    occursAt (radixDigits b x) w n ↔ radixOrbit b x n ∈ radixInterval b k (radixWordEquiv b k w) := by
  let wordAt : Fin k → Fin b := fun i => radixDigits b x (n + i.val)
  have hfloor : (radixWordEquiv b k wordAt).val = ⌊(b : ℝ) ^ k * radixOrbit b x n⌋₊ := by
    exact_mod_cast (radixWordEquiv_prefix (fun i => radixDigits b x (n + i)) k).trans
      (radixPrefix_eq_floor x n k)
  rw [radixInterval, ← radixFloor_eq_iff, ← hfloor, Fin.val_inj,
    (radixWordEquiv b k).injective.eq_iff]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

/-- The number of visits to a radix interval among the first `N` orbit points. -/
noncomputable def radixIntervalVisitCount (b k : ℕ) (x : ℝ)
    (a : Fin (b ^ k)) (N : ℕ) : ℕ := by
  classical
  exact ((Finset.range N).filter fun n => radixOrbit b x n ∈ radixInterval b k a).card

/-- For every prefix length, the symbolic count is exactly the orbit's
visit count to the corresponding half-open interval. -/
theorem occurrenceCount_radixDigits_eq_intervalCount {b k : ℕ} [NeZero b] (x : ℝ)
    (w : Fin k → Fin b) (N : ℕ) :
    occurrenceCount (radixDigits b x) w N =
      radixIntervalVisitCount b k x (radixWordEquiv b k w) N := by
  classical
  unfold occurrenceCount radixIntervalVisitCount
  apply congrArg Finset.card
  ext n
  simp only [Finset.mem_filter, occursAt_radixDigits_iff]

/-- Normality is equivalent to the correct limiting visit frequency on
every positive-level radix interval. -/
theorem isNormalReal_iff_radixIntervalVisitFrequency {b : ℕ} (hb : 2 ≤ b) (x : ℝ) :
    isNormalReal b x ↔ ∀ k : ℕ, 0 < k → ∀ a : Fin (b ^ k),
      Tendsto (fun N : ℕ => (radixIntervalVisitCount b k x a N : ℝ) / (N : ℝ))
        atTop (𝓝 (1 / (b : ℝ) ^ k)) := by
  have hb₀ : b ≠ 0 := by omega
  simp only [isNormalReal, dite_eq_left hb₀, isNormalStream, hb, true_and]
  constructor
  · intro h k hk a
    simpa only [occurrenceCount_radixDigits_eq_intervalCount, Equiv.apply_symm_apply] using
      h k hk ((radixWordEquiv b k).symm a)
  · intro h k hk w
    simpa only [occurrenceCount_radixDigits_eq_intervalCount] using h k hk (radixWordEquiv b k w)

end Normality
