module

public import Normality.Definitions

@[expose] public section

/-! # Normality from a cofinal collection of word lengths -/

namespace Normality

open Filter
open scoped Topology

/-- Occurrences of a word partition by their suffix of a fixed length,
with every prefix and extended-word count using the same starts. -/
theorem occurrenceCount_eq_sum_extensions {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (m N : ℕ) :
    occurrenceCount x w N = ∑ v : Fin m → Fin b, occurrenceCount x (Fin.append w v) N := by
  classical
  let S := (Finset.range N).filter (fun n => occursAt x w n)
  let suffix (n : ℕ) (i : Fin m) := x (n + (i.natAdd k).val)
  have h := Finset.card_eq_sum_card_fiberwise (f := suffix) (s := S) (t := Finset.univ)
    (by simp)
  change S.card = _
  rw [h]
  apply Finset.sum_congr rfl
  intro v _
  unfold occurrenceCount
  apply congrArg Finset.card
  ext n
  have hmem : n ∈ S ↔ n ∈ Finset.range N ∧ occursAt x w n := Finset.mem_filter
  simp only [Finset.mem_filter, hmem, occursAt, Fin.forall_fin_add, Fin.append_left, Fin.append_right,
    Fin.val_castAdd, suffix, funext_iff]
  exact and_assoc

/-- It suffices to verify the ordinary all-starts word frequencies at
all lengths in a cofinal collection. Each use of a longer length is fixed
before the prefix limit. -/
theorem isNormalStream_iff_cofinal_wordLengths {b : ℕ} (hb : 2 ≤ b) (x : ℕ → Fin b)
    (L : Set ℕ) (hL : ∀ k : ℕ, ∃ ell ∈ L, k ≤ ell) :
    isNormalStream b x ↔ ∀ ell ∈ L, 0 < ell → ∀ w : Fin ell → Fin b,
      Tendsto (fun N : ℕ => (occurrenceCount x w N : ℝ) / (N : ℝ))
        atTop (𝓝 (1 / (b : ℝ)^ell)) := by
  constructor
  · exact fun h ell _ hpos w => h.2 ell hpos w
  · intro h
    refine ⟨hb, ?_⟩
    intro k hk w
    obtain ⟨ell, hell, hkle⟩ := hL k
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hkle
    have hlim := tendsto_finsetSum (Finset.univ : Finset (Fin m → Fin b))
      (fun v _ => h (k+m) hell (by omega) (Fin.append w v))
    have hconstant : (∑ _ : Fin m → Fin b, (1 : ℝ) / (b : ℝ)^(k+m)) =
        1 / (b : ℝ)^k := by
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
        nsmul_eq_mul, Nat.cast_pow, pow_add]
      field_simp
    simpa only [hconstant, occurrenceCount_eq_sum_extensions x w m, Nat.cast_sum, Finset.sum_div]
      using hlim

end Normality
