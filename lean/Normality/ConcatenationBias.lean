module

public import Normality.ConcatenationGrowth
public import Normality.NormalStreamReal

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- A constant run of length `r` supplies at least `r + 1 - k` internal
occurrences of the constant word of positive length `k`. -/
theorem constantRun_le_finiteWordOccurrenceCount {b k ell : ℕ} (_hk : 0 < k)
    (v : Fin ell → Fin b) (d : Fin b) (a r : ℕ) (hr : a + r ≤ ell)
    (hd : ∀ j : Fin ell, a ≤ j.val → j.val < a + r → v j = d) :
    r + 1 - k ≤ finiteWordOccurrenceCount v (fun _ : Fin k => d) := by
  classical
  unfold finiteWordOccurrenceCount
  let starts := Finset.Ico a (a + (r + 1 - k))
  have hcard : starts.card = r + 1 - k := by simp [starts]
  rw [← hcard]
  apply Finset.card_le_card
  intro n hn
  have hi := Finset.mem_Ico.mp hn
  refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), ?_⟩
  intro j
  have hj := j.isLt
  refine ⟨by omega, hd _ ?_ ?_⟩
  · change a ≤ n + j.val
    omega
  · change n + j.val < a + r
    omega

/-- If runs of one digit carry a positive share of the concatenation and
boundaries have density zero, some fixed constant word violates normality. -/
theorem not_isNormalStream_concatenateWords_of_constantRuns {b : ℕ} (hb : 2 ≤ b)
    (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (word : ∀ i, Fin (length i) → Fin b) (d : Fin b) (start run : ℕ → ℕ)
    (hfit : ∀ i, start i + run i ≤ length i)
    (hd : ∀ i (j : Fin (length i)), start i ≤ j.val → j.val < start i + run i →
      word i j = d)
    (hbound : Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ))
      atTop (𝓝 0))
    (hshare : ∃ δ : ℝ, 0 < δ ∧ ∃ᶠ N in atTop,
      δ ≤ (∑ i ∈ Finset.range N, (run i : ℝ)) / (concatenationCutoff length N : ℝ)) :
    ¬ isNormalStream b (concatenateWords length hlen word) := by
  intro hnormal
  obtain ⟨δ, hδ, hshare⟩ := hshare
  have hb' : (1 : ℝ) < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hpow : Tendsto (fun k : ℕ => 1 / (b : ℝ) ^ k) atTop (𝓝 0) := by
    simpa only [one_div, inv_pow] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity : 0 ≤ (b : ℝ)⁻¹)
        (inv_lt_one_of_one_lt₀ hb'))
  obtain ⟨K, hK⟩ := eventually_atTop.mp ((tendsto_order.mp hpow).2 (δ / 2) (by linarith))
  let k := K + 1
  have hk : 0 < k := by omega
  have htarget : 1 / (b : ℝ) ^ k < δ / 2 := hK k (by omega)
  let s := concatenateWords length hlen word
  let w : Fin k → Fin b := fun _ => d
  have hcut : Tendsto (concatenationCutoff length) atTop atTop :=
    (strictMono_concatenationCutoff length hlen).tendsto_atTop
  have hf := (hnormal.2 k hk w).comp hcut
  have hf' := (tendsto_order.mp hf).2 (δ / 2) htarget
  have herr := (tendsto_order.mp (hbound.const_mul (k : ℝ))).2 (δ / 2) (by linarith)
  have hpos : ∀ᶠ N : ℕ in atTop, 0 < concatenationCutoff length N := by
    exact hcut.eventually (eventually_gt_atTop 0)
  obtain ⟨N, hN, hF, hE, hD⟩ := (hshare.and_eventually (hf'.and (herr.and hpos))).exists
  have hsum : (∑ i ∈ Finset.range N, (run i : ℝ)) ≤
      (occurrenceCount s w (concatenationCutoff length N) : ℝ) + (k : ℝ) * N := by
    have hInside :
        (∑ i ∈ Finset.range N, internalOccurrenceCount s w length i) ≤
          occurrenceCount s w (concatenationCutoff length N) :=
      (occurrenceCount_cutoff_le_sum_internal_add hk s w length N).1
    calc
      (∑ i ∈ Finset.range N, (run i : ℝ)) ≤
          ∑ i ∈ Finset.range N, ((internalOccurrenceCount s w length i : ℝ) + (k : ℝ)) := by
        apply Finset.sum_le_sum
        intro i _
        have hi := constantRun_le_finiteWordOccurrenceCount hk (word i) d
          (start i) (run i) (hfit i) (hd i)
        change run i + 1 - k ≤ finiteWordOccurrenceCount (word i) w at hi
        rw [internalOccurrenceCount_concatenateWords length hlen word w i]
        exact_mod_cast (show run i ≤ finiteWordOccurrenceCount (word i) w + k by omega)
      _ ≤ _ := by
        rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul,
          mul_comm (N : ℝ), ← Nat.cast_sum]
        apply add_le_add_left
        exact_mod_cast hInside
  have hD' : (0 : ℝ) < (concatenationCutoff length N : ℝ) := by exact_mod_cast hD
  have hle := div_le_div_of_nonneg_right hsum hD'.le
  rw [add_div, mul_div_assoc] at hle
  change (occurrenceCount s w (concatenationCutoff length N) : ℝ) /
    (concatenationCutoff length N : ℝ) < δ / 2 at hF
  change (k : ℝ) * ((N : ℝ) / (concatenationCutoff length N : ℝ)) < δ / 2 at hE
  linarith

/-- The numeral of `b^j + a`, for `a < b^u` and `u ≤ j`, has
length `j + 1` and zero digits between its leading one and the last
`u` places. -/
theorem numeralWord_pow_add_zero_run {b j u a : ℕ} (hb : 2 ≤ b)
    (hu : u ≤ j) (ha : a < b ^ u) :
    (b.digits (b ^ j + a)).length = j + 1 ∧
      ∀ i : Fin (b.digits (b ^ j + a)).length, 1 ≤ i.val → i.val ≤ j - u →
        numeralWord b hb (b ^ j + a) i = ⟨0, by omega⟩ := by
  have hb' : 1 < b := by omega
  have haj : a < b ^ j := ha.trans_le (Nat.pow_le_pow_right (by omega) hu)
  have hlen₁ : j < (b.digits (b ^ j + a)).length :=
    (Nat.lt_digits_length_iff hb' _).2 (Nat.le_add_right _ _)
  have hlen₂ : (b.digits (b ^ j + a)).length ≤ j + 1 := by
    apply (Nat.digits_length_le_iff hb' _).2
    rw [pow_succ]
    calc
      b ^ j + a < b ^ j * 2 := by omega
      _ ≤ b ^ j * b := Nat.mul_le_mul_left _ hb
  have hlen : (b.digits (b ^ j + a)).length = j + 1 := by omega
  refine ⟨hlen, fun i hi₁ hi₂ => ?_⟩
  let t := j - i.val
  have ht₁ : u ≤ t := by dsimp [t]; omega
  have ht₂ : t < j := by
    have hi := i.isLt
    dsimp [t]
    omega
  have hget : t < (b.digits (b ^ j + a)).length := by omega
  have hrev : i.val < (b.digits (b ^ j + a)).reverse.length := by
    simpa only [List.length_reverse] using i.isLt
  have hindex : (b.digits (b ^ j + a)).length - 1 - i.val = t := by
    dsimp [t]
    omega
  apply Fin.ext
  change (b.digits (b ^ j + a)).reverse[i.val]'hrev = 0
  rw [List.getElem_reverse, ← List.getD_eq_getElem _ 0 (by omega)]
  rw [hindex, Nat.getD_digits _ _ hb]
  have halt : a < b ^ t := ha.trans_le (Nat.pow_le_pow_right (by omega) ht₁)
  have hbpow : 0 < b ^ t := pow_pos (by omega) _
  have hsplit : b ^ j = b ^ (j - t) * b ^ t := by
    rw [← pow_add, Nat.sub_add_cancel ht₂.le]
  have hquot : (b ^ j + a) / b ^ t = b ^ (j - t) := by
    rw [hsplit, Nat.mul_comm, Nat.add_comm, Nat.add_mul_div_left _ _ hbpow,
      Nat.div_eq_of_lt halt, zero_add]
  rw [hquot]
  exact Nat.mod_eq_zero_of_dvd ⟨b ^ (j - t - 1), by
    rw [← pow_succ']
    congr 1
    omega⟩

/-- The constant-run obstruction also applies to the encoded real when
the constant digit is nonmaximal and positive runs occur arbitrarily far
along the concatenation. -/
theorem not_isNormalReal_ofDigits_concatenateWords_of_constantRuns {b : ℕ} (hb : 2 ≤ b)
    (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (word : ∀ i, Fin (length i) → Fin b) (d : Fin b) (start run : ℕ → ℕ)
    (hfit : ∀ i, start i + run i ≤ length i)
    (hd : ∀ i (j : Fin (length i)), start i ≤ j.val → j.val < start i + run i →
      word i j = d)
    (hdsmall : d.val < b - 1) (hrun : ∃ᶠ i in atTop, 0 < run i)
    (hbound : Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ))
      atTop (𝓝 0))
    (hshare : ∃ δ : ℝ, 0 < δ ∧ ∃ᶠ N in atTop,
      δ ≤ (∑ i ∈ Finset.range N, (run i : ℝ)) / (concatenationCutoff length N : ℝ)) :
    ¬ isNormalReal b (Real.ofDigits (concatenateWords length hlen word)) := by
  have hb0 : b ≠ 0 := by omega
  let : NeZero b := ⟨hb0⟩
  let s := concatenateWords length hlen word
  have heq := radixDigits_ofDigits_of_small_digits hb s fun n => by
    have hcut := (strictMono_concatenationCutoff length hlen).tendsto_atTop
    obtain ⟨i, hi, hni⟩ := (hrun.and_eventually (hcut.eventually (eventually_ge_atTop n))).exists
    have hstart : start i < length i := by have := hfit i; omega
    let j : Fin (length i) := ⟨start i, hstart⟩
    have he : s (concatenationCutoff length i + start i) = d :=
      (concatenateWords_apply length hlen word i j).trans (hd i j le_rfl (by
        change start i < start i + run i
        omega))
    refine ⟨concatenationCutoff length i + start i - n, ?_⟩
    rw [Nat.add_sub_of_le (show n ≤ concatenationCutoff length i + start i by omega), he]
    exact hdsmall
  intro hnormal
  change isNormalReal b (Real.ofDigits s) at hnormal
  rw [isNormalReal, dite_eq_left hb0, heq] at hnormal
  exact not_isNormalStream_concatenateWords_of_constantRuns hb length hlen word d start run
    hfit hd hbound hshare hnormal

end Normality
