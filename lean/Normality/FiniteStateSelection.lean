import Normality.Definitions
import Agafonov.AgafonovTheorem
import Agafonov.RealNormality

/-!
# Agafonov's theorem for symbolic streams

The imported proof and its frequency criterion come from Xiang Huang's pinned
Apache-2.0 source. The module below identifies its words, occurrence counts,
and normality predicate with the corresponding local definitions.
-/

open Filter

namespace Normality

/-- The two definitions count the same starting positions for the same word. -/
theorem agafonov_blockCount_eq_occurrenceCount {b k : ℕ} (x : ℕ → Fin b)
    (w : Fin k → Fin b) (N : ℕ) :
    Agafonov.blockCount x (List.ofFn w) N = occurrenceCount x w N := by
  classical
  have hr : (List.range N).toFinset = Finset.range N := by
    ext i
    simp
  unfold Agafonov.blockCount occurrenceCount
  rw [← hr, List.nodup_range.card_eq_countP]
  apply congrArg (fun p : ℕ → Bool => (List.range N).countP p)
  funext i
  rw [Bool.eq_iff_iff]
  simp only [Agafonov.prefixList, List.length_ofFn, beq_iff_eq, List.ofFn_inj]
  constructor
  · intro h
    exact @decide_eq_true _ _ (fun j => congrFun h j)
  · intro h
    have h' := @of_decide_eq_true (occursAt x w i) (Classical.propDecidable _) h
    exact funext h'

/-- On a fixed alphabet with at least two symbols, the imported integer
discrepancy definition and the local real frequency definition agree. -/
theorem isNormalStream_iff_agafonov_isNormal {b : ℕ} (hb : 2 ≤ b) (x : ℕ → Fin b) :
    isNormalStream b x ↔ Agafonov.IsNormal x := by
  rw [Agafonov.isNormal_iff_blockFrequency_tendsto (by omega : 0 < b)]
  constructor
  · intro hx w
    by_cases h : w.length = 0
    · have hw : w = [] := List.length_eq_zero_iff.mp h
      subst w
      have he : (fun N : ℕ => (Agafonov.blockCount x [] N : ℝ) / (N : ℝ))
          =ᶠ[atTop] fun _ => 1 := by
        filter_upwards [eventually_ge_atTop (1 : ℕ)] with N hN
        have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
        simp [Agafonov.blockCount, hN']
      have ht : Tendsto (fun _ : ℕ => (1 : ℝ)) atTop (nhds 1) := tendsto_const_nhds
      simpa using ht.congr' he.symm
    · have hw := hx.2 w.length (Nat.pos_of_ne_zero h) w.get
      simpa [← agafonov_blockCount_eq_occurrenceCount, List.ofFn_get, one_div] using hw
  · intro hx
    refine ⟨hb, fun k _ w => ?_⟩
    simpa [agafonov_blockCount_eq_occurrenceCount, one_div] using hx (List.ofFn w)

/-- The decision about position `n` is made from the state reached after the
first `n` symbols, before the selector reads the symbol at `n`. -/
theorem finiteStateSelection_prefix_succ {b q : ℕ} (M : Agafonov.Selector (Fin b) (Fin q))
    (x : ℕ → Fin b) (n : ℕ) :
    M.select M.start (Agafonov.prefixList x (n + 1)) =
      M.select M.start (Agafonov.prefixList x n) ++
        if M.keep (M.run M.start (Agafonov.prefixList x n)) then [x n] else [] := by
  rw [Agafonov.prefix_add, M.select_append]
  have h : Agafonov.prefixList (fun i => x (n + i)) 1 = [x n] := by
    simp [Agafonov.prefixList, List.ofFn_succ]
  rw [h]
  simp [Agafonov.Selector.select]

/-- Every infinite deterministic finite-state prefix selection of a normal
stream is normal over the same alphabet. -/
theorem finiteStateSelection_preserves_normality {b q : ℕ}
    (M : Agafonov.Selector (Fin b) (Fin q)) {x y : ℕ → Fin b}
    (hx : isNormalStream b x) (hI : M.InfiniteOutput x) (hy : M.Produces x y) :
    isNormalStream b y :=
  (isNormalStream_iff_agafonov_isNormal hx.1 y).mpr
    (Agafonov.agafonov b hx.1 q M x y
      ((isNormalStream_iff_agafonov_isNormal hx.1 x).mp hx) hI hy)

/-- Infinite prefix selections have a unique output stream, which is normal
when the input is normal. -/
theorem finiteStateSelection_existsUnique_normal_output {b q : ℕ}
    (M : Agafonov.Selector (Fin b) (Fin q)) {x : ℕ → Fin b}
    (hx : isNormalStream b x) (hI : M.InfiniteOutput x) :
    ∃! y : ℕ → Fin b, M.Produces x y ∧ isNormalStream b y := by
  simpa only [isNormalStream_iff_agafonov_isNormal hx.1] using
    Agafonov.existsUnique_normal_output hx.1 M
      ((isNormalStream_iff_agafonov_isNormal hx.1 x).mp hx) hI

end Normality
