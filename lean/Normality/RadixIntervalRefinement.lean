module

public import Normality.EffectiveNormality

@[expose] public section

/-!
# Radix-interval refinement and digit extraction (shared by T15 and T22)

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

* `exists_radixInterval_subset`: R15 Lemma 3.4. The range `0 ≤ k < bᵐ` needed for R15
  Definition 3.5 follows when `[a, c] ⊆ [0, 1]` and is not stated here. Every interval of
  length `L ≤ 1` contains a
  `b`-adic interval `[k/bᵐ, (k+1)/bᵐ]` of length greater than `L/(2b)`. The proof takes the
  least `m` with `2b⁻ᵐ ≤ L` and `k = ⌈a bᵐ⌉`.
* `floor_pow_mul_eq_of_mem_Icc_of_irrational`: an irrational point of a closed radix interval
  `[k/bⁿ, (k+1)/bⁿ]` has `⌊bⁿx⌋ = k`. This handles the endpoint case of the closed intervals
  used by R17 §4.1: the right endpoint is excluded by irrationality.
* `radixDigits_val_eq_of_mem_Icc_of_irrational`: for such a point of `[0,1)` the first `n`
  canonical digits are the base-`b` digits of `k`, most significant first.
* `binaryNormalityPrefix_eq_of_mem_Icc_of_irrational`: the binary specialization, in the exact
  output format of `binaryNormalityPrefix` used by T15 and by T22's computability gate.
-/

namespace Normality

open Set

/-- **R15 Lemma 3.4 (variant).** An interval `[a, c]` of length at most one contains a radix
interval `[k/bᵐ, (k+1)/bᵐ]` whose length exceeds `(c - a)/(2b)`. -/
theorem exists_radixInterval_subset {b : ℕ} (hb : 2 ≤ b) {a c : ℝ} (hac : a < c)
    (hc1 : c - a ≤ 1) :
    ∃ m : ℕ, ∃ k : ℤ, a ≤ (k : ℝ) / (b : ℝ) ^ m ∧ ((k : ℝ) + 1) / (b : ℝ) ^ m ≤ c ∧
      (c - a) / (2 * b) < 1 / (b : ℝ) ^ m := by
  classical
  have hL0 : 0 < c - a := by linarith
  have hb1 : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hb0 : (0 : ℝ) < b := by linarith
  have hex : ∃ m : ℕ, 2 / (c - a) ≤ (b : ℝ) ^ m := by
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (2 / (c - a)) hb1
    exact ⟨n, hn.le⟩
  set m := Nat.find hex with hmdef
  have hm : 2 / (c - a) ≤ (b : ℝ) ^ m := Nat.find_spec hex
  have hB : (0 : ℝ) < (b : ℝ) ^ m := pow_pos hb0 m
  have hm0 : m ≠ 0 := by
    intro h0
    rw [h0, pow_zero, div_le_one hL0] at hm
    linarith
  obtain ⟨m', hm'⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
  have hmin : ¬ (2 / (c - a) ≤ (b : ℝ) ^ m') :=
    Nat.find_min hex (by rw [← hmdef]; omega)
  push_neg at hmin
  have hmin' : (b : ℝ) ^ m' * (c - a) < 2 := (lt_div_iff₀ hL0).mp hmin
  have h2 : 2 ≤ (b : ℝ) ^ m * (c - a) := (div_le_iff₀ hL0).mp hm
  refine ⟨m, ⌈a * (b : ℝ) ^ m⌉, ?_, ?_, ?_⟩
  · rw [le_div_iff₀ hB]
    exact Int.le_ceil _
  · rw [div_le_iff₀ hB]
    have hceil := Int.ceil_lt_add_one (a * (b : ℝ) ^ m)
    nlinarith
  · have hBm' : (0 : ℝ) < (b : ℝ) ^ m' := pow_pos hb0 m'
    rw [hm', pow_succ, div_lt_div_iff₀ (by linarith) (mul_pos hBm' hb0)]
    nlinarith [mul_lt_mul_of_pos_right hmin' hb0]

/-- An irrational point of the closed radix interval `[k/bⁿ, (k+1)/bⁿ]` satisfies
`⌊bⁿ x⌋ = k`; irrationality excludes the right endpoint. -/
theorem floor_pow_mul_eq_of_mem_Icc_of_irrational {b : ℕ} (hb : 0 < b) {x : ℝ}
    (hx : Irrational x) {n : ℕ} {k : ℤ}
    (h : x ∈ Icc ((k : ℝ) / (b : ℝ) ^ n) (((k : ℝ) + 1) / (b : ℝ) ^ n)) :
    ⌊(b : ℝ) ^ n * x⌋ = k := by
  have hB : (0 : ℝ) < (b : ℝ) ^ n := pow_pos (by exact_mod_cast hb) n
  obtain ⟨h1, h2⟩ := h
  rw [div_le_iff₀ hB] at h1
  rw [le_div_iff₀ hB] at h2
  have hirr : Irrational ((b : ℝ) ^ n * x) := by
    have : Irrational (((b ^ n : ℕ) : ℝ) * x) :=
      irrational_natCast_mul_iff.mpr ⟨pow_ne_zero n hb.ne', hx⟩
    simpa using this
  have hne : (b : ℝ) ^ n * x ≠ ((k + 1 : ℤ) : ℝ) := hirr.ne_int (k + 1)
  push_cast at hne
  rw [Int.floor_eq_iff]
  constructor
  · linarith
  · exact lt_of_le_of_ne (by linarith) hne

/-- For an irrational `x ∈ [0,1)` in `[k/bⁿ, (k+1)/bⁿ]`, the canonical digit at position
`i < n` is the base-`b` digit of `k` of weight `b^(n-1-i)`. -/
theorem radixDigits_val_eq_of_mem_Icc_of_irrational {b : ℕ} [NeZero b] {x : ℝ}
    (hx : Irrational x) {n k : ℕ}
    (h : x ∈ Icc ((k : ℝ) / (b : ℝ) ^ n) (((k : ℝ) + 1) / (b : ℝ) ^ n))
    (hx01 : x ∈ Ico (0 : ℝ) 1) {i : ℕ} (hi : i < n) :
    (radixDigits b x i).val = k / b ^ (n - 1 - i) % b := by
  have hb0 : 0 < b := NeZero.pos b
  have hfr : Int.fract x = x := Int.fract_eq_self.mpr hx01
  have hdig : (radixDigits b x i).val = ⌊x * (b : ℝ) ^ (i + 1)⌋₊ % b := by
    unfold radixDigits Real.digits
    rw [Fin.val_ofNat, hfr]
  have hk : ⌊(b : ℝ) ^ n * x⌋ = ((k : ℤ)) :=
    floor_pow_mul_eq_of_mem_Icc_of_irrational hb0 hx (by simpa using h)
  have hk' : ⌊(b : ℝ) ^ n * x⌋₊ = k := by
    rw [← Int.floor_toNat, hk, Int.toNat_natCast]
  have hsplit : x * (b : ℝ) ^ (i + 1) =
      (b : ℝ) ^ n * x / ((b ^ (n - (i + 1)) : ℕ) : ℝ) := by
    have hpos : (0 : ℝ) < (b : ℝ) ^ (n - (i + 1)) := pow_pos (by exact_mod_cast hb0) _
    rw [Nat.cast_pow, eq_div_iff hpos.ne', mul_assoc, ← pow_add,
      Nat.add_sub_of_le (by omega : i + 1 ≤ n)]
    ring
  rw [hdig, hsplit, Nat.floor_div_natCast, hk', show n - 1 - i = n - (i + 1) by omega]

/-- **Canonical binary output.** For an irrational `x ∈ [0,1)` in the closed dyadic interval
`[k/2ⁿ, (k+1)/2ⁿ]`, the canonical binary prefix of length `n` is the `n`-bit numeral of `k`,
most significant bit first. -/
theorem binaryNormalityPrefix_eq_of_mem_Icc_of_irrational {x : ℝ} (hx : Irrational x)
    (hx01 : x ∈ Ico (0 : ℝ) 1) {n k : ℕ}
    (h : x ∈ Icc ((k : ℝ) / 2 ^ n) (((k : ℝ) + 1) / 2 ^ n)) :
    binaryNormalityPrefix x n =
      List.ofFn (fun i : Fin n => decide (k / 2 ^ (n - 1 - i.val) % 2 = 1)) := by
  unfold binaryNormalityPrefix
  congr 1
  funext i
  rw [radixDigits_val_eq_of_mem_Icc_of_irrational (b := 2) (n := n) (k := k) hx
    (by simpa using h) hx01 i.isLt]

end Normality
