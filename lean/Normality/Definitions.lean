module

public import Mathlib

@[expose] public section

/-!
# Basic symbolic definitions for normality

This is a formalization scaffold for RQ-01. It encodes block occurrences and
the fixed-base/fixed-word limiting-frequency definition on an arbitrary
finite-alphabet stream. It does not yet formalize real-number radix digits or
prove any of the six target theorems.
-/

namespace Normality

open Filter

/-- A length-`k` word occurs in the stream `x` starting at position `n`. -/
def occursAt {b k : ℕ} (x : ℕ → Fin b) (w : Fin k → Fin b) (n : ℕ) : Prop :=
  ∀ i : Fin k, x (n + i.val) = w i

/-- Overlapping occurrences of `w` at starting positions below `N`. -/
noncomputable def occurrenceCount {b k : ℕ} (x : ℕ → Fin b) (w : Fin k → Fin b)
    (N : ℕ) : ℕ :=
  by
    classical
    exact ((Finset.range N).filter fun n => occursAt x w n).card

/-- A word can occur at no more starting positions than the number of starts
under consideration. This elementary bound is independent of the stream and
of the word.
-/
theorem occurrenceCount_le_starts {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (N : ℕ) : occurrenceCount x w N ≤ N := by
  classical
  unfold occurrenceCount
  exact ((Finset.range N).card_filter_le _).trans_eq (Finset.card_range N)

/-- Increasing the prefix cannot remove an occurrence whose start was
already counted. -/
theorem occurrenceCount_mono {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) {N M : ℕ} (hNM : N ≤ M) :
    occurrenceCount x w N ≤ occurrenceCount x w M := by
  classical
  unfold occurrenceCount
  apply Finset.card_mono
  intro n hn
  simp only [Finset.mem_filter, Finset.mem_range] at hn ⊢
  exact ⟨lt_of_lt_of_le hn.1 hNM, hn.2⟩

/-- The number of occurrences whose starting positions belong to a finite set. -/
noncomputable def occurrenceCountOn {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (s : Finset ℕ) : ℕ := by
  classical
  exact (s.filter fun n => occursAt x w n).card

/-- Among `d` consecutive possible starting positions, a fixed word can occur
at most `d` times. This bounds the contribution of a newly appended finite
tail without imposing any digit assumptions. -/
theorem occurrenceCount_interval_le {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (N d : ℕ) :
    occurrenceCountOn x w (Finset.Ico N (N + d)) ≤ d := by
  classical
  unfold occurrenceCountOn
  calc
    ((Finset.Ico N (N + d)).filter fun n => occursAt x w n).card
        ≤ (Finset.Ico N (N + d)).card := Finset.card_filter_le _ _
    _ = d := by simp

/-- Normality of a symbolic stream over `Fin b`, using the all-starts count.

The base `b` is fixed, as are each `k` and `w`, before `N` tends to infinity.
The denominator is the number of starting positions. Its value at `N = 0` is
irrelevant to convergence at infinity.
-/
def isNormalStream (b : ℕ) (x : ℕ → Fin b) : Prop :=
  2 ≤ b ∧
    ∀ (k : ℕ), 0 < k →
      ∀ (w : Fin k → Fin b),
        Tendsto
          (fun N : ℕ => (occurrenceCount x w N : ℝ) / (N : ℝ))
          atTop
          (nhds (1 / (b : ℝ) ^ k))

/-- A sequence is uniformly distributed when its empirical frequencies on
half-open subintervals converge to interval length. -/
def isUniformlyDistributed (x : ℕ → ℝ) : Prop :=
  (∀ n, 0 ≤ x n ∧ x n < 1) ∧
    ∀ (u v : ℝ), 0 ≤ u → u < v → v ≤ 1 →
      Tendsto
        (fun N : ℕ =>
          (((Finset.range N).filter fun n => u ≤ x n ∧ x n < v).card : ℝ) /
            (N : ℝ))
        atTop
        (nhds (v - u))

end Normality
