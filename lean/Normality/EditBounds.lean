module

public import Normality.Definitions

@[expose] public section

/-!
# Finite bounds for block-count changes

This module isolates the finite combinatorial step behind sparse digit edits.
It bounds the change in a word count by the number of starting windows that
contain at least one changed symbol. It does not yet prove that a density-zero
edit set affects only a density-zero set of windows.
-/

namespace Normality

/-- Starting positions below `N` whose length-`k` window sees a symbol where
the two streams differ. -/
noncomputable def changedStarts {b k : ℕ} (x y : ℕ → Fin b) (N : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range N).filter fun n =>
    ∃ i : Fin k, x (n + i.val) ≠ y (n + i.val)

/-- Edited coordinates that can be read by a length-`k` window starting below
`N`. The cutoff `N + k` is a convenient safe bound for every such window. -/
noncomputable def changedPositions {b : ℕ} (x y : ℕ → Fin b) (N : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range N).filter fun n => x n ≠ y n

/-- The count in `x` is at most the count in `y` plus the number of starts
whose windows contain a changed symbol. -/
theorem occurrenceCount_le_add_changedStarts {b k : ℕ} (x y : ℕ → Fin b)
    (w : Fin k → Fin b) (N : ℕ) :
    occurrenceCount x w N ≤ occurrenceCount y w N + (changedStarts (k := k) x y N).card := by
  classical
  let sx : Finset ℕ := (Finset.range N).filter fun n => occursAt x w n
  let sy : Finset ℕ := (Finset.range N).filter fun n => occursAt y w n
  let sc : Finset ℕ := changedStarts (k := k) x y N
  have hdiff : sx \ sy ⊆ sc := by
    intro n hn
    have hxn : n ∈ sx := (Finset.mem_sdiff.mp hn).1
    have hyn : n ∉ sy := (Finset.mem_sdiff.mp hn).2
    have hmem : n ∈ Finset.range N := (Finset.mem_filter.mp hxn).1
    have hx : occursAt x w n := (Finset.mem_filter.mp hxn).2
    have hchange : ∃ i : Fin k, x (n + i.val) ≠ y (n + i.val) := by
      by_contra hno
      push Not at hno
      apply hyn
      apply Finset.mem_filter.mpr
      refine ⟨hmem, ?_⟩
      intro i
      have hxi : x (n + i.val) = w i := hx i
      rw [← hno i]
      exact hxi
    exact Finset.mem_filter.mpr ⟨hmem, hchange⟩
  have hcard : (sx \ sy).card ≤ sc.card := Finset.card_le_card hdiff
  have hcount : sx.card ≤ (sx \ sy).card + sy.card :=
    Finset.card_le_card_sdiff_add_card
  unfold occurrenceCount
  change sx.card ≤ sy.card + sc.card
  omega

/-- Each edited coordinate belongs to at most `k` windows of length `k`.
Consequently, the number of affected starts below `N` is at most `k` times
the number of edited coordinates below `N + k`. -/
theorem changedStarts_card_le_mul_changedPositions_card {b k : ℕ}
    (x y : ℕ → Fin b) (N : ℕ) :
    (changedStarts (k := k) x y N).card ≤
      k * (changedPositions x y (N + k)).card := by
  classical
  let S := changedStarts (k := k) x y N
  let E := changedPositions x y (N + k)
  let f : S → (E ×ˢ Finset.univ) := fun n =>
    let hnS : ∃ i : Fin k, x (n.val + i.val) ≠ y (n.val + i.val) :=
      (Finset.mem_filter.mp n.property).2
    let i : Fin k := Classical.choose hnS
    have hmem : n.val + i.val ∈ E := by
      simp only [E, changedPositions, Finset.mem_filter, Finset.mem_range]
      refine ⟨?_, Classical.choose_spec hnS⟩
      have hn : n.val < N := Finset.mem_range.mp (Finset.mem_filter.mp n.property).1
      exact by omega
    let p : ℕ × Fin k := (n.val + i.val, i)
    ⟨p, by simp [p, hmem]⟩
  have hf : Function.Injective f := by
    intro a c hac
    have haWitness : ∃ i : Fin k, x (a.val + i.val) ≠ y (a.val + i.val) :=
      (Finset.mem_filter.mp a.property).2
    have hcWitness : ∃ i : Fin k, x (c.val + i.val) ≠ y (c.val + i.val) :=
      (Finset.mem_filter.mp c.property).2
    have hval := congrArg Subtype.val hac
    have hpos := congrArg Prod.fst hval
    have hoff := congrArg Prod.snd hval
    apply Subtype.ext
    have hsum : a.val + (Classical.choose haWitness).val =
        c.val + (Classical.choose hcWitness).val := by
      exact hpos
    have hi : (Classical.choose haWitness).val =
        (Classical.choose hcWitness).val := congrArg Fin.val hoff
    omega
  have hcard := Finset.card_le_card_of_injective hf
  simpa [S, E, Finset.card_product, Finset.card_attach, Nat.mul_comm] using hcard

end Normality
