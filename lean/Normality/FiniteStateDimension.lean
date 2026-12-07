import Normality.FiniteStateSelection
import Agafonov.Becher.A2Plain
import Agafonov.FSD.CompressionCharacterization

/-!
# Binary finite-record compression and dimension

The single-output finite-record model and the DLLM binary compressor have the
same losslessness test and the same prefix rates after relabeling their alphabets.
-/

namespace Normality

open Filter
open scoped ENNReal

open Agafonov.Becher.A2
open Agafonov.FSD (Compressor Sequence encodeBit)

private def binaryAlphabet : Bool ≃ Fin 2 where
  toFun := encodeBit
  invFun a := decide (a = 1)
  left_inv a := by cases a <;> decide
  right_inv a := by fin_cases a <;> decide

private theorem encodeBit_decode (a : Fin 2) :
    encodeBit (binaryAlphabet.symm a) = a := binaryAlphabet.apply_symm_apply a

private theorem decode_encodeBit (a : Bool) :
    binaryAlphabet.symm (encodeBit a) = a := binaryAlphabet.symm_apply_apply a

private theorem encodeBit_map_decode_map (u : List (Fin 2)) :
    (u.map binaryAlphabet.symm).map encodeBit = u := by
  induction u <;> simp_all only [List.map_nil, List.map_cons, encodeBit_decode]

private theorem decode_map_encodeBit_map (u : List Bool) :
    (u.map encodeBit).map binaryAlphabet.symm = u := by
  induction u <;> simp_all only [List.map_nil, List.map_cons, decode_encodeBit]

private def tableOfBinary (C : Compressor) : SequentialTable 2 2 1 C.states where
  start := C.start
  step q a := (C.step q (binaryAlphabet.symm a),
    fun _ => (C.out q (binaryAlphabet.symm a)).map encodeBit)

private def binaryOfTable {q : ℕ} (C : SequentialTable 2 2 1 q) : Compressor where
  states := q
  start := C.start
  step p a := (C.step p (encodeBit a)).1
  out p a := ((C.step p (encodeBit a)).2 0).map binaryAlphabet.symm

private theorem tableOfBinary_binaryOfTable {q : ℕ} (C : SequentialTable 2 2 1 q) :
    tableOfBinary (binaryOfTable C) = C := by
  cases C with
  | mk start step =>
    apply congrArg (SequentialTable.mk start)
    funext p a
    change ((step p (encodeBit (binaryAlphabet.symm a))).1,
      fun _ => (((step p (encodeBit (binaryAlphabet.symm a))).2 0).map
        binaryAlphabet.symm).map encodeBit) = step p a
    rw [encodeBit_decode, encodeBit_map_decode_map]
    apply Prod.ext
    · rfl
    · funext i
      exact congrArg (step p a).2 (Subsingleton.elim 0 i)

private theorem tableOfBinary_run (C : Compressor) (p : Fin C.states) (u : List Bool) :
    (tableOfBinary C).runFrom p (u.map encodeBit) =
      ((C.runFrom p u).2, fun _ => (C.runFrom p u).1.map encodeBit) := by
  induction u generalizing p with
  | nil => rfl
  | cons a u ih =>
    have hstep : (tableOfBinary C).step p (encodeBit a) =
        (C.step p a, fun _ => (C.out p a).map encodeBit) := by
      simp only [tableOfBinary, decode_encodeBit]
    simp only [List.map_cons, SequentialTable.runFrom, Compressor.runFrom, hstep,
      ih, List.map_append]

private theorem tableOfBinary_lossless (C : Compressor) :
    (tableOfBinary C).FiniteLossless ↔ C.IL := by
  constructor
  · intro h u v huv
    have he : (tableOfBinary C).record (u.map encodeBit) =
        (tableOfBinary C).record (v.map encodeBit) := by
      change (tableOfBinary C).runFrom C.start (u.map encodeBit) =
        (tableOfBinary C).runFrom C.start (v.map encodeBit)
      rw [tableOfBinary_run, tableOfBinary_run, huv]
    have hmap := congrArg (List.map binaryAlphabet.symm) (h he)
    simpa only [decode_map_encodeBit_map] using hmap
  · intro h u v huv
    let u' := u.map binaryAlphabet.symm
    let v' := v.map binaryAlphabet.symm
    have hu : u'.map encodeBit = u := encodeBit_map_decode_map u
    have hv : v'.map encodeBit = v := encodeBit_map_decode_map v
    have he : (tableOfBinary C).record (u'.map encodeBit) =
        (tableOfBinary C).record (v'.map encodeBit) := by rw [hu, hv, huv]
    change (tableOfBinary C).runFrom C.start (u'.map encodeBit) =
      (tableOfBinary C).runFrom C.start (v'.map encodeBit) at he
    rw [tableOfBinary_run, tableOfBinary_run] at he
    have hrec : C.runFrom C.start u' = C.runFrom C.start v' := by
      apply Prod.ext
      · have hmap := congrArg (fun z : Fin C.states × (Fin 1 → List (Fin 2)) =>
          (z.2 0).map binaryAlphabet.symm) he
        simpa only [decode_map_encodeBit_map] using hmap
      · exact congrArg Prod.fst he
    exact hu.symm.trans ((congrArg (List.map encodeBit) (h hrec)).trans hv)

private theorem tableOfBinary_totalLength (C : Compressor) (u : List Bool) :
    (tableOfBinary C).totalLength (u.map encodeBit) = (C.encode u).length := by
  simp only [SequentialTable.totalLength, Fin.sum_univ_one,
    SequentialTable.output, SequentialTable.record]
  change (((tableOfBinary C).runFrom C.start (u.map encodeBit)).2 0).length = _
  rw [tableOfBinary_run, List.length_map]
  rfl

private theorem tableOfBinary_prefixRatio (C : Compressor) (S : Sequence) (n : ℕ) :
    (tableOfBinary C).prefixRatio (by decide) (by decide) (encodeBit ∘ S) n =
      ENNReal.ofReal (C.prefixRatio S n) := by
  by_cases hn : n = 0
  · subst n
    simp [Compressor.prefixRatio, SequentialTable.prefixRatio]
  have hu : informationUnit 2 2 = 1 := by
    unfold informationUnit
    exact Real.logb_self_eq_one (by norm_num)
  have hmap : Agafonov.prefixList (encodeBit ∘ S) n = (Agafonov.FSD.pref S n).map encodeBit :=
    List.map_ofFn.symm
  rw [SequentialTable.prefixRatio, ite_eq_right hn, hu, ENNReal.ofReal_one, mul_one, hmap,
    tableOfBinary_totalLength, Compressor.prefixRatio,
    ENNReal.ofReal_div_of_pos (by exact_mod_cast Nat.pos_of_ne_zero hn)]
  simp

private theorem tableOfBinary_streamRate (C : Compressor) (S : Sequence) :
    let rate := (tableOfBinary C).streamRate (by decide) (by decide) (encodeBit ∘ S)
    rate ≠ ⊤ ∧ rate.toReal = C.ratio S := by
  let u (n : ℕ) := (tableOfBinary C).prefixRatio (by decide) (by decide) (encodeBit ∘ S) n
  have hbound (n : ℕ) : u n ≤ C.maxOutputLength := by
    rw [show u n = ENNReal.ofReal (C.prefixRatio S n) from tableOfBinary_prefixRatio C S n]
    exact (ENNReal.ofReal_le_ofReal (C.prefixRatio_bounds S n).2).trans_eq (by simp)
  have hfin : Filter.liminf u atTop ≤ C.maxOutputLength :=
    liminf_le_of_frequently_le' (Eventually.of_forall hbound).frequently
  have hreal (n : ℕ) : (u n).toReal = C.prefixRatio S n := by
    rw [show u n = ENNReal.ofReal (C.prefixRatio S n) from tableOfBinary_prefixRatio C S n]
    exact ENNReal.toReal_ofReal (C.prefixRatio_bounds S n).1
  change Filter.liminf u atTop ≠ ⊤ ∧ (Filter.liminf u atTop).toReal = _
  refine ⟨ne_top_of_le_ne_top (ENNReal.natCast_ne_top _) hfin, ?_⟩
  simpa only [hreal, Compressor.ratio] using
    (ENNReal.liminf_toReal_eq (ENNReal.natCast_ne_top _) (Eventually.of_forall hbound)).symm

private theorem binary_incompressible (S : Sequence) :
    Incompressible 2 (by decide) (by decide) (encodeBit ∘ S) ↔
      ∀ C : Compressor, C.IL → 1 ≤ C.ratio S := by
  constructor
  · intro h C hC
    have hle : 1 ≤ (tableOfBinary C).streamRate (by decide) (by decide) (encodeBit ∘ S) := by
      by_contra! hlt
      exact h ⟨_, tableOfBinary C, (tableOfBinary_lossless C).2 hC, hlt⟩
    obtain ⟨hne, hr⟩ := tableOfBinary_streamRate C S
    have he := (ENNReal.toReal_le_toReal ENNReal.one_ne_top hne).2 hle
    simpa only [ENNReal.toReal_one, hr] using he
  · rintro h ⟨q, C, hC, hlt⟩
    let D := binaryOfTable C
    have he : tableOfBinary D = C := tableOfBinary_binaryOfTable C
    have hD : D.IL := (tableOfBinary_lossless D).1 (he.symm ▸ hC)
    obtain ⟨hne, hr⟩ := tableOfBinary_streamRate D S
    rw [he] at hne hr
    have hs := (ENNReal.toReal_lt_toReal hne ENNReal.one_ne_top).2 hlt
    exact (not_lt_of_ge (h D hD)) (by simpa only [ENNReal.toReal_one, hr] using hs)

/-- DLLM binary finite-state dimension equals one exactly on the normal streams. -/
theorem isNormalStream_binary_iff_finiteStateDimension (S : Sequence) :
    isNormalStream 2 (encodeBit ∘ S) ↔ Agafonov.FSD.paperDim {S} = 1 := by
  rw [Agafonov.FSD.compressionCharacterization_holds S,
    isNormalStream_iff_agafonov_isNormal (by decide),
    (finiteRecordCharacterizationStatement_holds 2 2 (by decide) (by decide) (encodeBit ∘ S)).1,
    binary_incompressible]
  constructor
  · intro h
    refine (Agafonov.FSD.fsCompressionRatio_le_one S).antisymm ?_
    by_contra! hlt
    obtain ⟨C, hC, hlt⟩ := Agafonov.FSD.exists_ratio_lt S hlt
    exact (not_lt_of_ge (h C hC)) hlt
  · intro h C hC
    rw [← h]
    exact Agafonov.FSD.fsCompressionRatio_le S C hC

end Normality
