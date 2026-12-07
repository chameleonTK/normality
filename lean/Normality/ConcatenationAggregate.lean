module

public import Normality.ClassicalConcatenation

@[expose] public section

namespace Normality

open Filter

open scoped Topology

/-- Aggregate internal counts suffice for normality when boundary density
and the current piece's relative length tend to zero. -/
theorem isNormalStream_of_aggregateInternalFrequency {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (hbound : Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ))
      atTop (𝓝 0))
    (hlast : Tendsto (fun N : ℕ => (length N : ℝ) / (concatenationCutoff length N : ℝ))
      atTop (𝓝 0))
    (hfreq : ∀ k > 0, ∀ w : Fin k → Fin b,
      Tendsto (fun N : ℕ =>
        (∑ i ∈ Finset.range N, (internalOccurrenceCount s w length i : ℝ)) /
          (concatenationCutoff length N : ℝ)) atTop (𝓝 (1 / (b : ℝ)^k))) :
    isNormalStream b s := by
  let D := concatenationCutoff length
  have hD : StrictMono D := strictMono_concatenationCutoff length hlen
  have hratio : Tendsto (fun N : ℕ => (D (N+1) : ℝ) / (D N : ℝ)) atTop (𝓝 1) := by
    have ht := hlast.const_add (1 : ℝ)
    simp only [add_zero] at ht
    apply ht.congr'
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    have hpos : 0 < (D N : ℝ) := Nat.cast_pos.mpr (hN.trans_le (hD.id_le N))
    have hstep : D (N+1) = D N + length N := Finset.sum_range_succ _ _
    rw [hstep, Nat.cast_add, add_div, div_self hpos.ne']
  refine ⟨hb, fun k hk w => ?_⟩
  have hlimit := hfreq k hk w
  have herr : Tendsto (fun N : ℕ => ((k-1 : ℕ) : ℝ) * ((N : ℝ) / (D N : ℝ)))
      atTop (𝓝 0) := by
    simpa only [mul_zero] using hbound.const_mul ((k-1 : ℕ) : ℝ)
  have hupper := hlimit.add herr
  simp only [add_zero] at hupper
  have hsample : Tendsto (fun N : ℕ => (occurrenceCount s w (D N) : ℝ) / (D N : ℝ))
      atTop (𝓝 (1 / (b : ℝ)^k)) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le hlimit hupper
    · intro N
      apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
      exact_mod_cast (occurrenceCount_cutoff_le_sum_internal_add hk s w length N).1
    · intro N
      dsimp only
      rw [← mul_div_assoc, ← add_div]
      apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
      exact_mod_cast (occurrenceCount_cutoff_le_sum_internal_add hk s w length N).2
  exact tendsto_count_div_of_sampled_prefixes (fun N => (occurrenceCount s w N : ℝ))
    (fun _ _ h => by dsimp only; exact_mod_cast occurrenceCount_mono s w h)
    (fun _ => Nat.cast_nonneg _) D hD _ hratio hsample

/-- Monotonicity and comparison with the term halfway to the cutoff give
the two vanishing ratios used to control arbitrary prefixes. -/
theorem concatenation_ratios_of_halfLength (length : ℕ → ℕ)
    (hlen : ∀ i, 0 < length i) (hmono : Monotone length)
    (hgrow : Tendsto length atTop atTop) (K : ℕ)
    (hcomp : ∀ᶠ N in atTop, length N ≤ K * length (N/2)) :
    Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ)) atTop (𝓝 0) ∧
      Tendsto (fun N : ℕ => (length N : ℝ) / (concatenationCutoff length N : ℝ))
        atTop (𝓝 0) := by
  let D := concatenationCutoff length
  have hD := strictMono_concatenationCutoff length hlen
  have hmid (N : ℕ) : (N : ℝ) * (length (N/2) : ℝ) ≤ 2 * (D N : ℝ) := by
    exact_mod_cast mul_halfLength_le_twice_concatenationCutoff length hmono N
  have hh : Tendsto (fun N : ℕ => (length (N/2) : ℝ)) atTop atTop := by
    apply tendsto_natCast_atTop_atTop.comp (hgrow.comp ?_)
    apply tendsto_atTop.2
    intro j
    filter_upwards [eventually_ge_atTop (j*2)] with N hN
    exact (Nat.le_div_iff_mul_le (by decide)).2 hN
  constructor
  · refine squeeze_zero' (Eventually.of_forall fun _ => by positivity) ?_
      ((tendsto_const_nhds (x := (2 : ℝ))).div_atTop hh)
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    exact (div_le_div_iff₀ (Nat.cast_pos.mpr (hN.trans_le (hD.id_le N)))
      (Nat.cast_pos.mpr (hlen _))).2 (hmid N)
  · refine squeeze_zero' (Eventually.of_forall fun _ => by positivity) ?_
      ((tendsto_const_nhds (x := (2 * (K : ℝ)))).div_atTop tendsto_natCast_atTop_atTop)
    filter_upwards [eventually_gt_atTop (0 : ℕ), hcomp] with N hN hcompare
    apply (div_le_div_iff₀ (Nat.cast_pos.mpr (hN.trans_le (hD.id_le N)))
      (Nat.cast_pos.mpr hN)).2
    have hK : (length N : ℝ) ≤ (K : ℝ) * (length (N/2) : ℝ) := by exact_mod_cast hcompare
    calc
      _ ≤ ((K : ℝ) * (length (N/2) : ℝ)) * (N : ℝ) :=
        mul_le_mul_of_nonneg_right hK (Nat.cast_nonneg _)
      _ = (K : ℝ) * ((N : ℝ) * (length (N/2) : ℝ)) := by ring
      _ ≤ (K : ℝ) * (2 * (D N : ℝ)) := mul_le_mul_of_nonneg_left (hmid N) (Nat.cast_nonneg _)
      _ = _ := by ring

/-- Polynomial growth bounds the final numeral length by a fixed
multiple of the length halfway to the cutoff. -/
theorem numeralLength_eventually_le_half_of_polynomialGrowth {b : ℕ} (hb : 2 ≤ b)
    (a : ℕ → ℕ) (hstrict : StrictMono a) (ha : ∀ i, 0 < a i)
    (C : ℝ) (hpoly : ∀ᶠ n in atTop, (a n : ℝ) ≤ (n+1 : ℝ)^C) :
    ∃ K : ℕ, ∀ᶠ N : ℕ in atTop, (b.digits (a N)).length ≤ K*(b.digits (a (N/2))).length := by
  let length (i : ℕ) := (b.digits (a i)).length
  have hb' : 1 < b := by omega
  have hlower (i : ℕ) : i+1 ≤ a i := by
    induction i with
    | zero => exact ha 0
    | succ i ih => exact Nat.succ_le_of_lt (ih.trans_lt (hstrict (Nat.lt_succ_self i)))
  let p := ⌈C⌉₊ + 1
  refine ⟨2*p, ?_⟩
  filter_upwards [hpoly, eventually_ge_atTop (2 : ℕ)] with n hn h₂
  let j := n/2
  have hCp : C ≤ (p : ℝ) := (Nat.le_ceil C).trans (by dsimp [p]; push_cast; linarith)
  have hpow := Real.rpow_le_rpow_of_exponent_le
    (le_add_of_nonneg_left (Nat.cast_nonneg n) : (1 : ℝ) ≤ (n : ℝ)+1) hCp
  rw [Real.rpow_natCast] at hpow
  have ha' : a n ≤ (n+1)^p := by exact_mod_cast hn.trans hpow
  have hle : n+1 ≤ (a j)^2 := calc
    n+1 ≤ 2*(j+1) := by dsimp [j]; omega
    _ ≤ (j+1)^2 := by
      rw [pow_two]
      exact Nat.mul_le_mul_right _ (by dsimp [j]; omega)
    _ ≤ (a j)^2 := Nat.pow_le_pow_left (hlower j) _
  have hd : a j < b^(length j) := (Nat.digits_length_le_iff hb' _).1 le_rfl
  refine (Nat.digits_length_le_iff hb' _).2 (ha'.trans_lt ?_)
  calc
    (n+1)^p ≤ ((a j)^2)^p := Nat.pow_le_pow_left hle _
    _ = (a j)^(2*p) := (pow_mul _ _ _).symm
    _ < (b^(length j))^(2*p) := Nat.pow_lt_pow_left hd (by dsimp [p]; omega)
    _ = b^((2*p)*length j) := by rw [← pow_mul, mul_comm (length j)]

/-- Increasing positive numerals with an eventual polynomial upper bound
have negligible boundary density and relative final term length. -/
theorem numeralConcatenation_ratios_of_polynomialGrowth {b : ℕ} (hb : 2 ≤ b)
    (a : ℕ → ℕ) (hstrict : StrictMono a) (ha : ∀ i, 0 < a i)
    (C : ℝ) (hpoly : ∀ᶠ n in atTop, (a n : ℝ) ≤ (n+1 : ℝ)^C) :
    let length := fun n => (b.digits (a n)).length
    Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ)) atTop (𝓝 0) ∧
      Tendsto (fun N : ℕ => (length N : ℝ) / (concatenationCutoff length N : ℝ))
        atTop (𝓝 0) := by
  let length (i : ℕ) := (b.digits (a i)).length
  have hb' : 1 < b := by omega
  have hlen (i : ℕ) : 0 < length i := numeralLength_pos b hb (ha i)
  have hlower (i : ℕ) : i+1 ≤ a i := by
    induction i with
    | zero => exact ha 0
    | succ i ih => exact Nat.succ_le_of_lt (ih.trans_lt (hstrict (Nat.lt_succ_self i)))
  have hmono : Monotone length := fun _ _ h => Nat.le_length_digits_le b _ _ (hstrict.monotone h)
  have hgrow : Tendsto length atTop atTop := by
    apply tendsto_atTop.2
    intro l
    filter_upwards [eventually_ge_atTop (b^l)] with n hn
    exact ((Nat.lt_digits_length_iff hb' _).2 ((hn.trans (Nat.le_succ n)).trans (hlower n))).le
  obtain ⟨K, hK⟩ := numeralLength_eventually_le_half_of_polynomialGrowth hb a hstrict ha C hpoly
  exact concatenation_ratios_of_halfLength length hlen hmono hgrow K hK

/-- Polynomial growth converts convergence of the aggregate internal word
frequencies into normality of the concatenated numeral stream. -/
theorem isNormalStream_concatenateNumerals_of_aggregateFrequency {b : ℕ}
    (hb : 2 ≤ b) (a : ℕ → ℕ) (hstrict : StrictMono a) (ha : ∀ i, 0 < a i)
    (C : ℝ) (hpoly : ∀ᶠ n in atTop, (a n : ℝ) ≤ (n+1 : ℝ)^C)
    (hfreq : ∀ k > 0, ∀ w : Fin k → Fin b,
      Tendsto (fun N : ℕ =>
        (∑ i ∈ Finset.range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)) /
          (concatenationCutoff (fun i => (b.digits (a i)).length) N : ℝ))
        atTop (𝓝 (1 / (b : ℝ)^k))) :
    isNormalStream b (concatenateWords (fun i => (b.digits (a i)).length)
      (fun i => numeralLength_pos b hb (ha i)) (fun i => numeralWord b hb (a i))) := by
  have ⟨hbound, hlast⟩ := numeralConcatenation_ratios_of_polynomialGrowth hb a hstrict ha C hpoly
  apply isNormalStream_of_aggregateInternalFrequency hb _ _
    (fun i => numeralLength_pos b hb (ha i)) hbound hlast
  intro k hk w
  simpa only [internalOccurrenceCount_concatenateWords] using hfreq k hk w

/-- The real encoded by the same concatenation has the canonical normal
expansion supplied by the aggregate criterion. -/
theorem isNormalReal_concatenateNumerals_of_aggregateFrequency {b : ℕ}
    (hb : 2 ≤ b) (a : ℕ → ℕ) (hstrict : StrictMono a) (ha : ∀ i, 0 < a i)
    (C : ℝ) (hpoly : ∀ᶠ n in atTop, (a n : ℝ) ≤ (n+1 : ℝ)^C)
    (hfreq : ∀ k > 0, ∀ w : Fin k → Fin b,
      Tendsto (fun N : ℕ =>
        (∑ i ∈ Finset.range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)) /
          (concatenationCutoff (fun i => (b.digits (a i)).length) N : ℝ))
        atTop (𝓝 (1 / (b : ℝ)^k))) :
    isNormalReal b (numeralConcatenationReal b hb a ha) :=
  isNormalReal_of_normalStream
    (isNormalStream_concatenateNumerals_of_aggregateFrequency hb a hstrict ha C hpoly hfreq)

end Normality
