module

public import Normality.Definitions

@[expose] public section

/-!
# Canonical real digits and the radix orbit
-/

namespace Normality

/-- The radix orbit, with each value represented in the half-open interval `[0, 1)`. -/
noncomputable def radixOrbit (b : ℕ) (x : ℝ) (n : ℕ) : ℝ :=
  Int.fract ((b : ℝ) ^ n * x)

/-- The canonical base-`b` digit stream of the fractional part of a real number. -/
noncomputable def radixDigits (b : ℕ) [NeZero b] (x : ℝ) : ℕ → Fin b :=
  Real.digits (Int.fract x) b

/-- Normality of a real, with the same overlapping counts as `isNormalStream`. -/
def isNormalReal (b : ℕ) (x : ℝ) : Prop :=
  if hb : b ≠ 0 then
    isNormalStream b (@radixDigits b ⟨hb⟩ x)
  else False

/-- Normality in every integer base at least two. -/
def isAbsolutelyNormal (x : ℝ) : Prop :=
  ∀ b : ℕ, 2 ≤ b → isNormalReal b x

theorem radixOrbit_mem_Ico (b : ℕ) (x : ℝ) (n : ℕ) :
    radixOrbit b x n ∈ Set.Ico 0 1 :=
  ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩

theorem radixOrbit_add (b : ℕ) (x : ℝ) (m n : ℕ) :
    radixOrbit b (radixOrbit b x m) n = radixOrbit b x (m + n) := by
  unfold radixOrbit
  rw [Int.fract_eq_fract]
  refine ⟨-((b : ℤ) ^ n * ⌊(b : ℝ) ^ m * x⌋), ?_⟩
  push_cast
  rw [Int.fract, pow_add]
  ring

theorem ofDigits_radixDigits {b : ℕ} [NeZero b] (hb : 2 ≤ b) (x : ℝ) :
    Real.ofDigits (radixDigits b x) = Int.fract x :=
  Real.ofDigits_digits hb ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩

/-- The digit at position `n`, numbered from zero, is the first digit of the shifted orbit. -/
theorem radixDigits_val_eq_floor {b : ℕ} [NeZero b] (x : ℝ) (n : ℕ) :
    (radixDigits b x n).val = ⌊(b : ℝ) * radixOrbit b x n⌋₊ := by
  let y := (b : ℝ) ^ n * Int.fract x
  have hOrbit : Int.fract y = radixOrbit b x n := by
    simpa only [radixOrbit, pow_zero, one_mul, zero_add] using radixOrbit_add b x 0 n
  have hSplit : (b : ℝ) * y =
      (b : ℝ) * Int.fract y + (↑(b * ⌊y⌋₊) : ℝ) := by
    rw [Nat.cast_mul, natCast_floor_eq_intCast_floor (by dsimp [y]; positivity),
      ← mul_add, Int.fract_add_floor]
  have hNonneg : 0 ≤ (b : ℝ) * Int.fract y := by positivity
  have hFloor : ⌊(b : ℝ) * Int.fract y⌋₊ < b := by
    rw [Nat.floor_lt hNonneg]
    exact mul_lt_of_lt_one_right (by exact_mod_cast NeZero.pos b) (Int.fract_lt_one y)
  unfold radixDigits Real.digits
  rw [Fin.val_ofNat, pow_succ]
  rw [show Int.fract x * ((b : ℝ) ^ n * b) = (b : ℝ) * y by dsimp [y]; ring]
  rw [hSplit, Nat.floor_add_natCast hNonneg, Nat.add_mod, Nat.mul_mod_right,
    add_zero, Nat.mod_mod, Nat.mod_eq_of_lt hFloor, hOrbit]

theorem radixDigits_shift {b : ℕ} [NeZero b] (x : ℝ) (m n : ℕ) :
    radixDigits b (radixOrbit b x m) n = radixDigits b x (m + n) := by
  apply Fin.ext
  rw [radixDigits_val_eq_floor, radixDigits_val_eq_floor, radixOrbit_add]

/-- The scaled value of the first `k` digits of the shifted stream is its radix floor. -/
theorem radixPrefix_eq_floor {b : ℕ} [NeZero b] (x : ℝ) (n k : ℕ) :
    (b : ℝ) ^ k *
        (∑ i ∈ Finset.range k, Real.ofDigitsTerm (fun j => radixDigits b x (n + j)) i) =
      ⌊(b : ℝ) ^ k * radixOrbit b x n⌋₊ := by
  have hShift : radixDigits b (radixOrbit b x n) = fun j => radixDigits b x (n + j) := by
    funext j
    exact radixDigits_shift x n j
  rw [← hShift]
  simpa only [radixDigits, Int.fract_eq_self.mpr (radixOrbit_mem_Ico b x n)] using
    Real.ofDigits_digits_sum_eq (b := b) (radixOrbit_mem_Ico b x n) k

/-- The radix floor is the index of a half-open radix interval. -/
theorem radixFloor_eq_iff {b : ℕ} [NeZero b] (x : ℝ) (n k a : ℕ) :
    ⌊(b : ℝ) ^ k * radixOrbit b x n⌋₊ = a ↔
      radixOrbit b x n ∈ Set.Ico ((a : ℝ) / (b : ℝ) ^ k) (((a : ℝ) + 1) / (b : ℝ) ^ k) := by
  have hb : 0 < (b : ℝ) := by exact_mod_cast NeZero.pos b
  have hPow : 0 < (b : ℝ) ^ k := pow_pos hb _
  rw [Nat.floor_eq_iff (mul_nonneg hPow.le (radixOrbit_mem_Ico b x n).1), Set.mem_Ico,
    div_le_iff₀ hPow, lt_div_iff₀ hPow, mul_comm (radixOrbit b x n)]

end Normality
