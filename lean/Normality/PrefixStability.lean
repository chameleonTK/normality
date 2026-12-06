module

public import Normality.Definitions

@[expose] public section

/-!
# Finite-prefix stability of block counts

The first `N` starting windows of a length-`k` word depend only on the first
`N + k` stream symbols. This is a finite combinatorial lemma supporting the
zero-density edit argument in RQ-10. It does not formalize the asymptotic
zero-density hypothesis or normality preservation.
-/

namespace Normality

theorem occurrenceCount_eq_of_prefix_eq {b k : ℕ} (x y : ℕ → Fin b)
    (w : Fin k → Fin b) (N : ℕ)
    (hxy : ∀ m < N + k, x m = y m) :
    occurrenceCount x w N = occurrenceCount y w N := by
  classical
  unfold occurrenceCount
  congr 1
  ext n
  simp only [Finset.mem_filter, Finset.mem_range]
  constructor
  · rintro ⟨hn, hx⟩
    refine ⟨hn, ?_⟩
    have hx' : ∀ i : Fin k, x (n + i.val) = w i := by
      simpa [occursAt] using hx
    simp only [occursAt]
    intro i
    have hidx : n + i.val < N + k := by omega
    calc
      y (n + i.val) = x (n + i.val) := (hxy (n + i.val) hidx).symm
      _ = w i := hx' i
  · rintro ⟨hn, hy⟩
    refine ⟨hn, ?_⟩
    have hy' : ∀ i : Fin k, y (n + i.val) = w i := by
      simpa [occursAt] using hy
    simp only [occursAt]
    intro i
    have hidx : n + i.val < N + k := by omega
    calc
      x (n + i.val) = y (n + i.val) := hxy (n + i.val) hidx
      _ = w i := hy' i

end Normality
