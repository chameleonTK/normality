module

public import Mathlib

@[expose] public section

namespace Normality

open Filter
open scoped Topology BigOperators

/-- A prefix of paired terms is the original prefix of twice the length. -/
theorem sum_range_adjacent_pairs (a : ℕ → ℝ) (N : ℕ) :
    (∑ j ∈ Finset.range N, (a (2 * j) + a (2 * j + 1))) =
      ∑ j ∈ Finset.range (2 * N), a j := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih, show 2 * (N + 1) = (2 * N + 1) + 1 by omega,
      Finset.sum_range_succ, Finset.sum_range_succ, add_assoc]

/-- Adjacent pairing of the alternating series replaces base `B` by `B²`.
Absolute summability suffices for the premise `HasSum`. -/
theorem hasSum_pair_alternating {B S : ℝ} (hB : 1 < B) (f : ℕ → ℝ)
    (hs : HasSum (fun n : ℕ => (-1 : ℝ) ^ n * f n / B ^ n) S) :
    HasSum (fun j : ℕ => (f (2 * j) - f (2 * j + 1) / B) / (B ^ 2) ^ j) S := by
  let a : ℕ → ℝ := fun n => (-1 : ℝ) ^ n * f n / B ^ n
  change HasSum a S at hs
  have hpair (j : ℕ) : a (2 * j) + a (2 * j + 1) =
      (f (2 * j) - f (2 * j + 1) / B) / (B ^ 2) ^ j := by
    simp only [a, pow_succ _ (2 * j), pow_mul _ 2 j, neg_one_sq, one_pow, one_mul]
    field_simp
    ring
  have heven : Summable (fun j => a (2 * j)) :=
    hs.summable.comp_injective (by intro i j hij; change 2 * i = 2 * j at hij; omega)
  have hodd : Summable (fun j => a (2 * j + 1)) :=
    hs.summable.comp_injective (by intro i j hij; change 2 * i + 1 = 2 * j + 1 at hij; omega)
  have hsum := (heven.add hodd).hasSum
  have ht : Tendsto (fun j : ℕ => 2 * j) atTop atTop :=
    tendsto_atTop_mono (fun j => by change j ≤ 2 * j; omega) tendsto_id
  have hp : Tendsto (fun j => ∑ i ∈ Finset.range j, (a (2 * i) + a (2 * i + 1)))
      atTop (𝓝 S) := by
    simpa only [Function.comp_def, sum_range_adjacent_pairs] using hs.tendsto_sum_nat.comp ht
  rw [tendsto_nhds_unique hsum.tendsto_sum_nat hp] at hsum
  exact hsum.congr_fun (fun j => (hpair j).symm)

end Normality
