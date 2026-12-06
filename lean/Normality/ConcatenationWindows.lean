module

public import Normality.Concatenation
public import Normality.FinitePrefix

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

/-- The cutoff at the end of the first `N` terms. -/
def concatenationCutoff (length : ℕ → ℕ) (N : ℕ) : ℕ :=
  ∑ i ∈ Finset.range N, length i

theorem strictMono_concatenationCutoff (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i) :
    StrictMono (concatenationCutoff length) := by
  apply strictMono_nat_of_lt_succ
  intro N
  unfold concatenationCutoff
  rw [Finset.sum_range_succ]
  exact Nat.lt_add_of_pos_right (hlen N)

theorem exists_concatenationCutoff_gt (length : ℕ → ℕ)
    (hlen : ∀ i, 0 < length i) (n : ℕ) :
    ∃ i, n < concatenationCutoff length (i+1) :=
  ⟨n, (Nat.lt_succ_self n).trans_le ((strictMono_concatenationCutoff length hlen).id_le _)⟩

/-- The index of the term that contains the given digit position. -/
noncomputable def concatenationTermIndex (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (n : ℕ) : ℕ :=
  Nat.find (exists_concatenationCutoff_gt length hlen n)

theorem concatenationTermIndex_spec (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (n : ℕ) :
    let j := concatenationTermIndex length hlen n
    concatenationCutoff length j ≤ n ∧ n < concatenationCutoff length (j+1) := by
  let h := exists_concatenationCutoff_gt length hlen n
  change concatenationCutoff length (Nat.find h) ≤ n ∧ n < concatenationCutoff length (Nat.find h+1)
  refine ⟨?_, Nat.find_spec h⟩
  cases hj : Nat.find h with
  | zero => simp [concatenationCutoff]
  | succ j =>
    exact le_of_not_gt (Nat.find_min h (by omega : j < Nat.find h))

/-- Infinite concatenation of finite nonempty words. -/
noncomputable def concatenateWords {b : ℕ} (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (word : ∀ i, Fin (length i) → Fin b) (n : ℕ) : Fin b :=
  let i := concatenationTermIndex length hlen n
  word i ⟨n - concatenationCutoff length i, by
    obtain ⟨hlo, hhi⟩ := concatenationTermIndex_spec length hlen n
    change concatenationCutoff length i ≤ n at hlo
    change n < concatenationCutoff length (i+1) at hhi
    have he : concatenationCutoff length (i+1) = concatenationCutoff length i + length i :=
      Finset.sum_range_succ _ _
    omega⟩

theorem concatenateWords_apply {b : ℕ} (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (word : ∀ i, Fin (length i) → Fin b) (i : ℕ) (j : Fin (length i)) :
    concatenateWords length hlen word (concatenationCutoff length i + j.val) = word i j := by
  have hi : concatenationTermIndex length hlen (concatenationCutoff length i + j.val) = i := by
    unfold concatenationTermIndex
    apply (Nat.find_eq_iff _).2
    refine ⟨?_, fun t ht => ?_⟩
    · unfold concatenationCutoff
      rw [Finset.sum_range_succ]
      exact Nat.add_lt_add_left j.isLt _
    · apply not_lt_of_ge
      exact ((strictMono_concatenationCutoff length hlen).monotone ht).trans (Nat.le_add_right _ _)
  unfold concatenateWords
  dsimp only
  generalize_proofs h
  revert h
  rw [hi]
  intro h
  exact congrArg (word i) (Fin.ext (Nat.add_sub_cancel_left _ _))

/-- Occurrences entirely inside one term of the concatenation. -/
noncomputable def internalOccurrenceCount {b k : ℕ} (s : ℕ → Fin b) (w : Fin k → Fin b)
    (length : ℕ → ℕ) (i : ℕ) : ℕ :=
  occurrenceCount (fun j => s (concatenationCutoff length i + j)) w (length i + 1 - k)

/-- Overlapping occurrences wholly inside a finite word. -/
noncomputable def finiteWordOccurrenceCount {b k ell : ℕ} (v : Fin ell → Fin b)
    (w : Fin k → Fin b) : ℕ :=
  ((Finset.range (ell+1-k)).filter (fun n =>
    ∀ j : Fin k, ∃ h : n+j.val < ell, v ⟨n+j.val, h⟩ = w j)).card

theorem internalOccurrenceCount_concatenateWords {b k : ℕ}
    (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (word : ∀ i, Fin (length i) → Fin b) (w : Fin k → Fin b) (i : ℕ) :
    internalOccurrenceCount (concatenateWords length hlen word) w length i =
      finiteWordOccurrenceCount (word i) w := by
  unfold internalOccurrenceCount occurrenceCount finiteWordOccurrenceCount
  apply congrArg Finset.card
  apply Finset.filter_congr
  intro n hn
  have hlt (j : Fin k) : n+j.val < length i := by
    have hn' := Finset.mem_range.1 hn
    have hj := j.isLt
    omega
  have he (j : Fin k) :
      concatenateWords length hlen word (concatenationCutoff length i + (n + j.val)) =
      word i ⟨n+j.val, hlt j⟩ := by
    exact concatenateWords_apply length hlen word i ⟨n+j.val, hlt j⟩
  constructor
  · intro h j
    exact ⟨hlt j, (he j).symm.trans (h j)⟩
  · intro h j
    obtain ⟨_, hj⟩ := h j
    exact (he j).trans hj

/-- Each term has at most `k-1` starts whose window leaves that term.
The count at a cutoff includes windows that may extend past the cutoff. -/
theorem occurrenceCount_cutoff_le_sum_internal_add {b k : ℕ} (hk : 0 < k)
    (s : ℕ → Fin b) (w : Fin k → Fin b) (length : ℕ → ℕ) (N : ℕ) :
    let inside := ∑ i ∈ Finset.range N, internalOccurrenceCount s w length i
    inside ≤ occurrenceCount s w (concatenationCutoff length N) ∧
      occurrenceCount s w (concatenationCutoff length N) ≤ inside + (k-1)*N := by
  induction N with
  | zero =>
    simp [concatenationCutoff, occurrenceCount]
  | succ N ih =>
    have hcut : concatenationCutoff length (N+1) = concatenationCutoff length N + length N := by
      exact Finset.sum_range_succ _ _
    let shift (j : ℕ) := s (concatenationCutoff length N + j)
    let u := length N + 1 - k
    have hu : u ≤ length N := by dsimp [u]; omega
    have hdiff : length N - u ≤ k-1 := by dsimp [u]; omega
    have hi : occurrenceCount shift w u ≤ occurrenceCount shift w (length N) :=
      occurrenceCount_mono shift w hu
    have ho : occurrenceCount shift w (length N) ≤ occurrenceCount shift w u + (k-1) := by
      have he : length N = u + (length N-u) := by omega
      conv_lhs => rw [he]
      rw [occurrenceCount_add_prefix]
      exact Nat.add_le_add_left ((occurrenceCount_le_starts _ _ _).trans hdiff) _
    rw [hcut, occurrenceCount_add_prefix, Finset.sum_range_succ]
    have hi' : internalOccurrenceCount s w length N ≤ occurrenceCount shift w (length N) := hi
    have ho' : occurrenceCount shift w (length N) ≤ internalOccurrenceCount s w length N + (k-1) := ho
    dsimp only [shift] at ho'
    exact ⟨Nat.add_le_add ih.1 hi', by rw [Nat.mul_succ]; omega⟩

/-- Negligible exceptional term mass, boundary mass and relative last-term
length imply normality of the concatenated digit stream. -/
theorem isNormalStream_of_exceptionalTermMass {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (hbound : Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ))
      atTop (𝓝 0))
    (hlast : Tendsto (fun N : ℕ => (length N : ℝ) / (concatenationCutoff length N : ℝ))
      atTop (𝓝 0))
    (hmass : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      Tendsto (fun N : ℕ =>
        (∑ i ∈ (Finset.range N).filter (fun i =>
          ε * (length i : ℝ) < |(internalOccurrenceCount s w length i : ℝ) -
            (1 / (b : ℝ)^k) * (length i : ℝ)|), (length i : ℝ)) /
          (concatenationCutoff length N : ℝ)) atTop (𝓝 0)) :
    isNormalStream b s := by
  let D := concatenationCutoff length
  have hstep (N) : D (N+1) = D N + length N := Finset.sum_range_succ _ _
  have hD : StrictMono D := strictMono_concatenationCutoff length hlen
  have hpos : ∀ᶠ N : ℕ in atTop, 0 < (D N : ℝ) := by
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    exact Nat.cast_pos.mpr (hN.trans_le (hD.id_le N))
  have hratio : Tendsto (fun N : ℕ => (D (N+1) : ℝ) / (D N : ℝ)) atTop (𝓝 1) := by
    have h := hlast.const_add (1 : ℝ)
    simp only [add_zero] at h
    apply h.congr'
    filter_upwards [hpos] with N hN
    rw [hstep, Nat.cast_add, add_div, div_self hN.ne']
  refine ⟨hb, fun k hk w => ?_⟩
  let q := 1 / (b : ℝ)^k
  have hq : q ∈ Set.Icc 0 1 := by
    refine ⟨by dsimp [q]; positivity, div_le_one_of_le₀ ?_ (by positivity)⟩
    exact one_le_pow₀ (by exact_mod_cast (show 1 ≤ b by omega))
  let I := internalOccurrenceCount s w length
  have hI (i) : (I i : ℝ) ∈ Set.Icc 0 (length i : ℝ) := by
    refine ⟨Nat.cast_nonneg _, ?_⟩
    exact_mod_cast (occurrenceCount_le_starts _ _ _).trans (show length i + 1 - k ≤ length i by omega)
  have hdigit (N) : (∑ i ∈ Finset.range N, (length i : ℝ)) = (D N : ℝ) := by
    simp only [D, concatenationCutoff, Nat.cast_sum]
  have hlimit : Tendsto (fun N : ℕ => (∑ i ∈ Finset.range N, (I i : ℝ)) / (D N : ℝ))
      atTop (𝓝 q) := by
    simpa only [hdigit] using tendsto_weightedCount_of_exceptionalMass
      (fun i => (length i : ℝ)) (fun i => (I i : ℝ)) hq hI
      (by simpa only [hdigit] using hpos)
      (by simpa only [hdigit] using hmass k hk w)
  have herr : Tendsto (fun N : ℕ => ((k-1 : ℕ) : ℝ) * ((N : ℝ) / (D N : ℝ)))
      atTop (𝓝 0) := by
    simpa only [mul_zero] using hbound.const_mul ((k-1 : ℕ) : ℝ)
  have hsum := hlimit.add herr
  simp only [add_zero] at hsum
  have hsample : Tendsto (fun N : ℕ => (occurrenceCount s w (D N) : ℝ) / (D N : ℝ))
      atTop (𝓝 q) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le hlimit hsum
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
    (fun _ => Nat.cast_nonneg _) D hD q hratio hsample

end Normality
