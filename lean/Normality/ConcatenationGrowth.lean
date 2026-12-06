module

public import Normality.ConcatenationWindows
public import Mathlib.Data.Nat.Digits.Lemmas
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

/-- At least half the first `N` terms have length at least that of
term `N / 2`, using zero-based term indices. -/
theorem mul_halfLength_le_twice_concatenationCutoff (length : ℕ → ℕ)
    (hmono : Monotone length) (N : ℕ) :
    N * length (N/2) ≤ 2 * concatenationCutoff length N := by
  let j := N/2
  have hsplit : j + (N-j) = N := Nat.add_sub_of_le (Nat.div_le_self _ _)
  have htail : (N-j) * length j ≤ concatenationCutoff length N := by
    conv_rhs => rw [← hsplit]
    rw [concatenationCutoff, Finset.sum_range_add]
    apply le_trans _ (Nat.le_add_left _ _)
    calc
      _ = ∑ _ ∈ Finset.range (N-j), length j := by
        simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_id]
      _ ≤ _ := Finset.sum_le_sum fun i _ => hmono (Nat.le_add_right j i)
  have hhalf : N ≤ 2 * (N-j) := by dsimp [j]; omega
  calc
    N * length j ≤ (2*(N-j)) * length j := Nat.mul_le_mul_right _ hhalf
    _ = 2 * ((N-j)*length j) := Nat.mul_assoc _ _ _
    _ ≤ 2 * concatenationCutoff length N := Nat.mul_le_mul_left _ htail

/-- Density zero of exceptional indices implies negligible exceptional
digit mass when lengths grow monotonically and the last term is within
a fixed factor of the halfway term. -/
theorem isNormalStream_of_exceptionalTermDensity {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (hmono : Monotone length) (hgrow : Tendsto length atTop atTop) (K : ℕ)
    (hcomp : ∀ᶠ N in atTop, length N ≤ K * length (N/2))
    (hdensity : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      Tendsto (fun N : ℕ =>
        (((Finset.range N).filter (fun i =>
          ε * (length i : ℝ) < |(internalOccurrenceCount s w length i : ℝ) -
            (1 / (b : ℝ)^k) * (length i : ℝ)|)).card : ℝ) / (N : ℝ)) atTop (𝓝 0)) :
    isNormalStream b s := by
  let D := concatenationCutoff length
  have hD (N : ℕ) : (N : ℝ) * (length (N/2) : ℝ) ≤ 2 * (D N : ℝ) := by
    exact_mod_cast mul_halfLength_le_twice_concatenationCutoff length hmono N
  have hpos : ∀ᶠ N : ℕ in atTop, 0 < (N : ℝ) ∧ 0 < (D N : ℝ) := by
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    have hN' : 0 < (N : ℝ) := Nat.cast_pos.mpr hN
    have hp : 0 < (length (N/2) : ℝ) := Nat.cast_pos.mpr (hlen _)
    exact ⟨hN', by linarith [(mul_pos hN' hp).trans_le (hD N)]⟩
  have hmid : Tendsto (fun N : ℕ => (length (N/2) : ℝ)) atTop atTop := by
    apply tendsto_natCast_atTop_atTop.comp (hgrow.comp ?_)
    apply tendsto_atTop.2
    intro j
    filter_upwards [eventually_ge_atTop (j*2)] with N hN
    exact (Nat.le_div_iff_mul_le (by decide)).2 hN
  have hbnd : Tendsto (fun N : ℕ => (N : ℝ) / (D N : ℝ)) atTop (𝓝 0) := by
    have h := (tendsto_const_nhds (x := (2 : ℝ))).div_atTop hmid
    refine squeeze_zero' (Filter.Eventually.of_forall fun _ => by positivity) ?_ h
    filter_upwards [hpos] with N hN
    exact (div_le_div_iff₀ hN.2 (Nat.cast_pos.mpr (hlen _))).2 (hD N)
  have hratio : ∀ᶠ N : ℕ in atTop, (length N : ℝ) / (D N : ℝ) ≤ (2 * (K : ℝ)) / (N : ℝ) := by
    filter_upwards [hpos, hcomp] with N hN hKN
    apply (div_le_div_iff₀ hN.2 hN.1).2
    have hK : (length N : ℝ) ≤ (K : ℝ) * (length (N/2) : ℝ) := by exact_mod_cast hKN
    calc
      _ ≤ ((K : ℝ) * (length (N/2) : ℝ)) * (N : ℝ) :=
        mul_le_mul_of_nonneg_right hK hN.1.le
      _ = (K : ℝ) * ((N : ℝ) * (length (N/2) : ℝ)) := by ring
      _ ≤ (K : ℝ) * (2 * (D N : ℝ)) := mul_le_mul_of_nonneg_left (hD N) (Nat.cast_nonneg _)
      _ = _ := by ring
  have hlast : Tendsto (fun N : ℕ => (length N : ℝ) / (D N : ℝ)) atTop (𝓝 0) := by
    exact squeeze_zero' (Filter.Eventually.of_forall fun _ => by positivity) hratio
      (tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop)
  apply isNormalStream_of_exceptionalTermMass hb s length hlen hbnd hlast
  intro k hk w ε hε
  let bad (N : ℕ) := (Finset.range N).filter (fun i =>
    ε * (length i : ℝ) < |(internalOccurrenceCount s w length i : ℝ) -
      (1 / (b : ℝ)^k) * (length i : ℝ)|)
  have ht := (hdensity k hk w ε hε).const_mul (2*(K : ℝ))
  simp only [mul_zero] at ht
  refine squeeze_zero' (Filter.Eventually.of_forall fun _ => by positivity) ?_ ht
  filter_upwards [hratio] with N hN
  change (∑ i ∈ bad N, (length i : ℝ)) / (D N : ℝ) ≤
    (2*(K : ℝ)) * ((bad N).card / (N : ℝ))
  have hsum : (∑ i ∈ bad N, (length i : ℝ)) ≤ ((bad N).card : ℝ) * (length N : ℝ) := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi =>
      Nat.cast_le.mpr (hmono (Finset.mem_range.1 (Finset.mem_filter.1 hi).1).le)
  calc
    _ ≤ ((bad N).card : ℝ) * (length N : ℝ) / (D N : ℝ) :=
      div_le_div_of_nonneg_right hsum (Nat.cast_nonneg _)
    _ ≤ ((bad N).card : ℝ) * ((2*(K : ℝ)) / (N : ℝ)) := by
      rw [mul_div_assoc]
      exact mul_le_mul_of_nonneg_left hN (Nat.cast_nonneg _)
    _ = _ := by ring

/-- The finite radix word of an integer, in most-significant-first order. -/
def numeralWord (b : ℕ) (hb : 2 ≤ b) (a : ℕ) :
    Fin (b.digits a).length → Fin b := fun i =>
  let j : Fin (b.digits a).reverse.length := ⟨i.val, by simpa only [List.length_reverse] using i.isLt⟩
  ⟨(b.digits a).reverse[j.val], Nat.digits_lt_base (by omega)
    (List.mem_reverse.1 (List.getElem_mem j.isLt))⟩

theorem numeralLength_pos (b : ℕ) (hb : 2 ≤ b) {a : ℕ} (ha : 0 < a) :
    0 < (b.digits a).length := by
  rw [Nat.length_digits b a (by omega) ha.ne']
  omega

/-- Increasing polynomial-growth numerals with a density-zero set of
exceptional terms for every fixed word and tolerance concatenate normally. -/
theorem isNormalStream_concatenateNumerals_of_exceptionalDensity {b : ℕ}
    (hb : 2 ≤ b) (a : ℕ → ℕ) (hstrict : StrictMono a) (hapos : ∀ n, 0 < a n)
    (C : ℝ) (hpoly : ∀ᶠ n : ℕ in atTop, (a n : ℝ) ≤ (n+1 : ℝ)^C)
    (hbad : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      Tendsto (fun N : ℕ => (((Finset.range N).filter (fun i =>
        ε * ((b.digits (a i)).length : ℝ) <
          |(finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ) -
            (1 / (b : ℝ)^k) * ((b.digits (a i)).length : ℝ)|)).card : ℝ) /
              (N : ℝ)) atTop (𝓝 0)) :
    isNormalStream b (concatenateWords (fun i => (b.digits (a i)).length)
      (fun i => numeralLength_pos b hb (hapos i)) (fun i => numeralWord b hb (a i))) := by
  let len (n : ℕ) := (b.digits (a n)).length
  have hlen (n) : 0 < len n := numeralLength_pos b hb (hapos n)
  have ha (n : ℕ) : n+1 ≤ a n := by
    induction n with
    | zero => exact hapos 0
    | succ n ih => exact Nat.succ_le_of_lt (ih.trans_lt (hstrict (Nat.lt_succ_self n)))
  have hmon : Monotone len := fun _ _ h => Nat.le_length_digits_le b _ _ (hstrict.monotone h)
  have hgrow : Tendsto len atTop atTop := by
    apply tendsto_atTop.2
    intro l
    filter_upwards [eventually_ge_atTop (b^l)] with n hn
    exact ((Nat.lt_digits_length_iff (by omega : 1 < b) _).2
      (hn.trans ((Nat.le_succ n).trans (ha n)))).le
  let p := ⌈C⌉₊ + 1
  have hpoly' : ∀ᶠ n : ℕ in atTop, a n ≤ (n+1)^p := by
    filter_upwards [hpoly] with n hn
    have hCp : C ≤ (p : ℝ) := (Nat.le_ceil C).trans (by dsimp [p]; push_cast; linarith)
    have hr := Real.rpow_le_rpow_of_exponent_le
      (le_add_of_nonneg_left (Nat.cast_nonneg n) : (1 : ℝ) ≤ (n : ℝ)+1) hCp
    rw [Real.rpow_natCast] at hr
    exact_mod_cast hn.trans hr
  have hcompare : ∀ᶠ n : ℕ in atTop, len n ≤ (2*p) * len (n/2) := by
    filter_upwards [hpoly', eventually_ge_atTop (2 : ℕ)] with n hn h2
    let j := n/2
    have hle : n+1 ≤ (a j)^2 := calc
      n+1 ≤ 2*(j+1) := by dsimp [j]; omega
      _ ≤ (j+1)^2 := by
        rw [pow_two]
        exact Nat.mul_le_mul_right _ (by dsimp [j]; omega)
      _ ≤ (a j)^2 := Nat.pow_le_pow_left (ha j) _
    have hd : a j < b^(len j) := (Nat.digits_length_le_iff (by omega : 1 < b) _).1 le_rfl
    refine (Nat.digits_length_le_iff (by omega : 1 < b) _).2 (hn.trans_lt ?_)
    calc
      (n+1)^p ≤ ((a j)^2)^p := Nat.pow_le_pow_left hle _
      _ = (a j)^(2*p) := (pow_mul _ _ _).symm
      _ < (b^(len j))^(2*p) := Nat.pow_lt_pow_left hd (by dsimp [p]; omega)
      _ = b^((2*p)*len j) := by rw [← pow_mul, mul_comm (len j)]
  apply isNormalStream_of_exceptionalTermDensity hb _ len hlen hmon hgrow (2*p) hcompare
  intro k hk w ε hε
  simpa only [len, internalOccurrenceCount_concatenateWords] using hbad k hk w ε hε

end Normality
