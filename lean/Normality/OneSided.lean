module

public import Normality.Definitions

@[expose] public section

/-!
# One-sided frequency criteria

The finite family of all words is a partition at every starting position.
Its total mass forces convergence from eventual lower estimates alone.
-/

namespace Normality

open Filter
open scoped Topology BigOperators

/-- All length-`k` words partition the `N` starting positions, including when
`k = 0` or `N = 0`. -/
theorem sum_occurrenceCount {b : ℕ} (x : ℕ → Fin b) (k N : ℕ) :
    ∑ w : Fin k → Fin b, occurrenceCount x w N = N := by
  classical
  have h := Finset.card_eq_sum_card_fiberwise
    (f := fun n : ℕ => fun i : Fin k => x (n + i.val))
    (s := Finset.range N) (t := Finset.univ) (by simp)
  calc
    ∑ w : Fin k → Fin b, occurrenceCount x w N =
        ∑ w : Fin k → Fin b,
          ((Finset.range N).filter fun n => (fun i : Fin k => x (n + i.val)) = w).card := by
      apply Finset.sum_congr rfl
      intro w _
      unfold occurrenceCount
      apply congrArg Finset.card
      apply Finset.filter_congr
      intro n _
      exact ⟨fun h => funext h, fun h i => congrFun h i⟩
    _ = N := by simpa only [Finset.card_range] using h.symm

/-- For positive prefix lengths the normalized word frequencies sum to one.
The restriction is necessary because real division gives zero at `N = 0`. -/
theorem sum_wordFrequency {b : ℕ} (x : ℕ → Fin b) (k : ℕ) {N : ℕ}
    (hN : 0 < N) :
    ∑ w : Fin k → Fin b, (occurrenceCount x w N : ℝ) / (N : ℝ) = 1 := by
  rw [← Finset.sum_div, ← Nat.cast_sum, sum_occurrenceCount]
  exact div_self (by exact_mod_cast hN.ne')

/-- Finite total mass and eventual lower estimates force each coordinate
limit. The threshold may depend on the coordinate and the tolerance. -/
theorem tendsto_of_finite_lower_estimates {ι : Type*} [Fintype ι]
    (f : ι → ℕ → ℝ) (q : ι → ℝ)
    (hq : ∑ i, q i = 1)
    (hsum : ∀ᶠ N in atTop, ∑ i, f i N = 1)
    (hlower : ∀ i, ∀ ε : ℝ, 0 < ε → ∀ᶠ N in atTop, q i - ε ≤ f i N) :
    ∀ i, Tendsto (f i) atTop (𝓝 (q i)) := by
  classical
  intro i
  apply tendsto_order.2
  constructor
  · intro a ha
    filter_upwards [hlower i ((q i - a) / 2) (by linarith)] with N hN
    linarith
  · intro a ha
    let m : ℝ := Fintype.card ι
    let δ : ℝ := (a - q i) / (m + 1)
    have hm : 0 ≤ m := by dsimp [m]; positivity
    have hδ : 0 < δ := div_pos (sub_pos.mpr ha) (by positivity)
    have hid : (m + 1) * δ = a - q i := by
      dsimp [δ]
      field_simp
    have hall : ∀ᶠ N in atTop, ∀ j, q j - δ ≤ f j N :=
      eventually_all.2 (fun j => hlower j δ hδ)
    filter_upwards [hsum, hall] with N hsumN hlowerN
    have hnonneg : ∀ j ∈ (Finset.univ : Finset ι), 0 ≤ f j N - q j + δ := by
      intro j _
      linarith [hlowerN j]
    have hbound := Finset.single_le_sum hnonneg (Finset.mem_univ i)
    have hmass : ∑ j, (f j N - q j + δ) = m * δ := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, hsumN, hq]
      simp [m]
    rw [hmass] at hbound
    nlinarith

/-- A fixed-base stream is normal if every fixed word has the expected
frequency as an eventual lower bound, up to every positive tolerance. -/
theorem isNormalStream_of_eventually_lower {b : ℕ} (hb : 2 ≤ b) (x : ℕ → Fin b)
    (hlower : ∀ k : ℕ, 0 < k → ∀ w : Fin k → Fin b, ∀ ε : ℝ, 0 < ε →
      ∀ᶠ N in atTop, 1 / (b : ℝ) ^ k - ε ≤ (occurrenceCount x w N : ℝ) / (N : ℝ)) :
    isNormalStream b x := by
  refine ⟨hb, ?_⟩
  intro k hk
  apply tendsto_of_finite_lower_estimates
    (fun (w : Fin k → Fin b) N => (occurrenceCount x w N : ℝ) / (N : ℝ))
    (fun _ => 1 / (b : ℝ) ^ k)
  · simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fun,
      Fintype.card_fin, nsmul_eq_mul, Nat.cast_pow]
    field_simp
  · filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    exact sum_wordFrequency x k hN
  · exact hlower k hk

/-- The one-sided eventual criterion is equivalent to the usual fixed-word
limit definition. It supplies no independent estimate for any given stream. -/
theorem isNormalStream_iff_eventually_lower {b : ℕ} (hb : 2 ≤ b) (x : ℕ → Fin b) :
    isNormalStream b x ↔
      ∀ k : ℕ, 0 < k → ∀ w : Fin k → Fin b, ∀ ε : ℝ, 0 < ε →
        ∀ᶠ N in atTop, 1 / (b : ℝ) ^ k - ε ≤
          (occurrenceCount x w N : ℝ) / (N : ℝ) := by
  constructor
  · intro h k hk w ε hε
    exact ((tendsto_order.1 (h.2 k hk w)).1 _ (sub_lt_self _ hε)).mono
      (fun _ hN => hN.le)
  · exact isNormalStream_of_eventually_lower hb x

end Normality
