module

public import Normality.FinitePrefix
public import Normality.Radix

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

private theorem ofDigits_lt_one_of_small_digit {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) {i : ℕ} (hi : (s i).val < b - 1) :
    Real.ofDigits s < 1 := by
  let last : Fin b := ⟨b - 1, by omega⟩
  let t : ℕ → Fin b := fun _ => last
  rw [← Real.ofDigits_const_last_eq_one' (by omega : 1 < b)]
  change Real.ofDigits s < Real.ofDigits t
  unfold Real.ofDigits
  apply Summable.tsum_lt_tsum_of_nonneg (i := i)
  · exact fun _ => Real.ofDigitsTerm_nonneg
  · intro n
    have he : ((last.val : ℕ) : ℝ) = (b : ℝ) - 1 := by
      dsimp [last]
      rw [Nat.cast_sub (show 1 ≤ b by omega), Nat.cast_one]
    simpa only [t, Real.ofDigitsTerm, he] using
      (Real.ofDigitsTerm_le (digits := s) (n := n))
  · unfold Real.ofDigitsTerm
    apply mul_lt_mul_of_pos_right _ (by positivity)
    exact_mod_cast hi
  · exact Real.summable_ofDigitsTerm

private theorem exists_zero_digit_of_isNormalStream {b : ℕ} {s : ℕ → Fin b}
    (h : isNormalStream b s) : ∃ i, (s i).val = 0 := by
  let z : Fin b := ⟨0, by have := h.1; omega⟩
  let w : Fin 1 → Fin b := fun _ => z
  by_contra! hzero
  have hcount (N : ℕ) : occurrenceCount s w N = 0 := by
    unfold occurrenceCount
    rw [Finset.filter_false_of_mem]
    · simp
    · intro i _ hi
      exact hzero i (congrArg Fin.val (hi 0))
  have ht := h.2 1 Nat.one_pos w
  simp only [hcount, Nat.cast_zero, zero_div, pow_one] at ht
  have hpos : 0 < 1 / (b : ℝ) := by have := h.1; positivity
  exact hpos.ne' (tendsto_nhds_unique ht tendsto_const_nhds)

/-- A stream with a nonmaximal digit in each tail is the canonical digit
stream of its encoded real value. -/
theorem radixDigits_ofDigits_of_small_digits {b : ℕ} [NeZero b] (hb : 2 ≤ b)
    (s : ℕ → Fin b) (hsmall : ∀ n, ∃ i, (s (n + i)).val < b - 1) :
    radixDigits b (Real.ofDigits s) = s := by
  have hb0 : b ≠ 0 := by omega
  let tail (n : ℕ) : ℝ := Real.ofDigits (fun j => s (n + j))
  have hnonneg (n : ℕ) : 0 ≤ tail n := Real.ofDigits_nonneg _
  have hlt (n : ℕ) : tail n < 1 := by
    obtain ⟨i, hi⟩ := hsmall n
    exact ofDigits_lt_one_of_small_digit hb _ hi
  have htail (n : ℕ) : (b : ℝ) * tail n = ((s n).val : ℝ) + tail (n + 1) := by
    have hbR : (b : ℝ) ≠ 0 := by exact_mod_cast hb0
    unfold tail
    conv_lhs => rw [Real.ofDigits_eq_sum_add_ofDigits _ 1]
    simp only [Finset.sum_range_one, Real.ofDigitsTerm, zero_add, pow_one, Nat.add_zero,
      ← Nat.add_assoc]
    field_simp
    congr 2
    funext i
    congr 1
    omega
  have horbit (n : ℕ) : radixOrbit b (Real.ofDigits s) n = tail n := by
    induction n with
    | zero =>
      simpa only [radixOrbit, pow_zero, one_mul, tail, Nat.zero_add] using
        (Int.fract_eq_self.mpr ⟨hnonneg 0, hlt 0⟩)
    | succ n ih =>
      rw [← radixOrbit_add, ih, radixOrbit, pow_one, htail, add_comm, Int.fract_add_natCast]
      exact Int.fract_eq_self.mpr ⟨hnonneg _, hlt _⟩
  funext n
  apply Fin.ext
  rw [radixDigits_val_eq_floor, horbit, htail, add_comm,
    Nat.floor_add_natCast (hnonneg _), Nat.floor_eq_zero.mpr (hlt _), zero_add]

/-- A normal symbolic stream gives the canonical digits of its real value.
Normality provides a zero in each tail, so a maximal-digit tail cannot
introduce a carry into the prefix. -/
theorem isNormalReal_of_normalStream {b : ℕ} {s : ℕ → Fin b}
    (hs : isNormalStream b s) : isNormalReal b (Real.ofDigits s) := by
  have hb := hs.1
  have hb0 : b ≠ 0 := by omega
  let : NeZero b := ⟨hb0⟩
  have hdigit := radixDigits_ofDigits_of_small_digits hb s fun n => by
    obtain ⟨i, hi⟩ := exists_zero_digit_of_isNormalStream
      ((isNormalStream_iff_drop_prefix s n).1 hs)
    exact ⟨i, by omega⟩
  simpa only [isNormalReal, dite_eq_left hb0, hdigit] using hs

end Normality
