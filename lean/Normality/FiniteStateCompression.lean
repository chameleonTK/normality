import Normality.FiniteStateCompressionDraft
import Normality.FiniteStateSelection
import Agafonov.Becher.A2Plain

open Filter
open scoped ENNReal

namespace Normality

namespace FiniteStateCompressor

open Agafonov.Becher.A2

variable {a b q : ℕ}

def toSequentialTable (C : FiniteStateCompressor a b q) : SequentialTable a b 1 q where
  start := C.start
  step p x := (C.step p x, fun _ => C.output p x)

def ofSequentialTable (T : SequentialTable a b 1 q) : FiniteStateCompressor a b q where
  start := T.start
  step p x := (T.step p x).1
  output p x := (T.step p x).2 0

theorem toSequentialTable_ofSequentialTable (T : SequentialTable a b 1 q) :
    (ofSequentialTable T).toSequentialTable = T := by
  cases T with
  | mk start step =>
    apply congrArg (SequentialTable.mk start)
    funext p x
    apply Prod.ext
    · rfl
    · funext j
      exact congrArg (step p x).2 (Subsingleton.elim 0 j)

theorem toSequentialTable_runFrom (C : FiniteStateCompressor a b q) (p : Fin q)
    (u : List (Fin a)) :
    C.toSequentialTable.runFrom p u =
      ((C.recordFrom p u).2, fun _ => (C.recordFrom p u).1) := by
  induction u generalizing p with
  | nil => rfl
  | cons x u ih =>
    rw [SequentialTable.runFrom, recordFrom]
    change (((C.toSequentialTable.runFrom (C.step p x) u).1),
      fun i => C.output p x ++ (C.toSequentialTable.runFrom (C.step p x) u).2 i) = _
    rw [ih]

theorem lossless_iff_finiteLossless (C : FiniteStateCompressor a b q) :
    C.Lossless ↔ C.toSequentialTable.FiniteLossless := by
  constructor
  · intro h u v hrec
    apply h
    change C.toSequentialTable.runFrom C.start u = C.toSequentialTable.runFrom C.start v at hrec
    rw [toSequentialTable_runFrom, toSequentialTable_runFrom] at hrec
    exact Prod.ext (congrArg (fun z : Fin q × (Fin 1 → List (Fin b)) => z.2 0) hrec)
      (congrArg Prod.fst hrec)
  · intro h u v hrec
    apply h
    change C.toSequentialTable.runFrom C.start u = C.toSequentialTable.runFrom C.start v
    rw [toSequentialTable_runFrom, toSequentialTable_runFrom, hrec]

/-- The asymptotic output length per input symbol, in information units. -/
noncomputable def normalizedRate (C : FiniteStateCompressor a b q) (x : ℕ → Fin a) : ℝ≥0∞ :=
  liminf (fun n => if n = 0 then 0 else
    ((C.recordFrom C.start (List.ofFn (fun j : Fin n => x j.val))).1.length : ℝ≥0∞) /
      ((n : ℝ≥0∞) * ENNReal.ofReal (Real.logb (b : ℝ) (a : ℝ)))) atTop

theorem normalizedRate_eq_streamRate (C : FiniteStateCompressor a b q)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (x : ℕ → Fin a) :
    C.normalizedRate x = C.toSequentialTable.streamRate ha hb x := by
  unfold normalizedRate SequentialTable.streamRate
  congr 1
  funext n
  unfold SequentialTable.prefixRatio SequentialTable.totalLength SequentialTable.output
    SequentialTable.record informationUnit
  change _ = if n = 0 then _ else (↑(∑ i : Fin 1,
    ((C.toSequentialTable.runFrom C.start (Agafonov.prefixList x n)).2 i).length) : ℝ≥0∞) / _
  rw [toSequentialTable_runFrom, Fin.sum_univ_one]
  rfl

end FiniteStateCompressor

open Agafonov.Becher.A2 in
/-- A stream is normal exactly when no lossless finite-state compressor
can achieve a normalized rate strictly below one, for each fixed pair
of input and output alphabets of size at least two. -/
theorem isNormalStream_iff_finiteStateIncompressible {a b : ℕ}
    (ha : 2 ≤ a) (hb : 2 ≤ b) (x : ℕ → Fin a) :
    isNormalStream a x ↔ ∀ (q : ℕ) (C : FiniteStateCompressor a b q),
      C.Lossless → 1 ≤ C.normalizedRate x := by
  rw [isNormalStream_iff_agafonov_isNormal ha]
  rw [(finiteRecordCharacterizationStatement_holds a b ha hb x).1]
  constructor
  · intro hn q C hC
    rw [C.normalizedRate_eq_streamRate ha hb]
    exact le_of_not_gt (fun hlt => hn ⟨q, C.toSequentialTable,
      C.lossless_iff_finiteLossless.mp hC, hlt⟩)
  · rintro h ⟨q, T, hT, hlt⟩
    let C := FiniteStateCompressor.ofSequentialTable T
    have hCT : C.toSequentialTable = T := FiniteStateCompressor.toSequentialTable_ofSequentialTable T
    have hC : C.Lossless := C.lossless_iff_finiteLossless.mpr (hCT.symm ▸ hT)
    have hh := h q C hC
    rw [C.normalizedRate_eq_streamRate ha hb, hCT] at hh
    exact (not_lt_of_ge hh) hlt

end Normality
