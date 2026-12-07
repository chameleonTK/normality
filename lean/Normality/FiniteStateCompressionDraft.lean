module

public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.List.OfFn

@[expose] public section

namespace Normality

/-- A finite-record compressor reads one input symbol per step and emits a
possibly empty output word. The input and output alphabets may differ. -/
structure FiniteStateCompressor (a b q : ℕ) where
  start : Fin q
  step : Fin q → Fin a → Fin q
  output : Fin q → Fin a → List (Fin b)

namespace FiniteStateCompressor

variable {a b q : ℕ} (C : FiniteStateCompressor a b q)

/-- The output record consists of the emitted word and the final state. -/
def recordFrom (C : FiniteStateCompressor a b q) (p : Fin q) :
    List (Fin a) → List (Fin b) × Fin q
  | [] => ([], p)
  | x :: w =>
    let result := recordFrom C (C.step p x) w
    (C.output p x ++ result.1, result.2)

def Lossless : Prop := Function.Injective (C.recordFrom C.start)

theorem recordFrom_append (p : Fin q) (u v : List (Fin a)) :
    C.recordFrom p (u ++ v) =
      ((C.recordFrom p u).1 ++ (C.recordFrom (C.recordFrom p u).2 v).1,
       (C.recordFrom (C.recordFrom p u).2 v).2) := by
  induction u generalizing p with
  | nil => simp [recordFrom]
  | cons x u ih =>
    simp [recordFrom, ih, List.append_assoc]

/-- Losslessness from the initial state also gives injectivity from each
state reachable by a finite prefix. -/
theorem injective_recordFrom_reachable (hC : C.Lossless) (u : List (Fin a)) :
    Function.Injective (C.recordFrom (C.recordFrom C.start u).2) := by
  intro v w hvw
  have h : u ++ v = u ++ w := hC (by rw [C.recordFrom_append, C.recordFrom_append, hvw])
  exact List.append_cancel_left h

/-- The finite-record count from Dai et al., Lemma 7.6, for a finite output
alphabet of size b. Each output of length l admits at most q end states. -/
theorem card_fixed_output_length_le (hC : C.Lossless) (u₀ : List (Fin a)) (k l : ℕ) :
    ((Finset.univ : Finset (Fin k → Fin a)).filter (fun w =>
      (C.recordFrom (C.recordFrom C.start u₀).2 (List.ofFn w)).1.length = l)).card ≤
      b^l * q := by
  let p := (C.recordFrom C.start u₀).2
  let S := (Finset.univ : Finset (Fin k → Fin a)).filter (fun w =>
    (C.recordFrom p (List.ofFn w)).1.length = l)
  let r (w : S) := C.recordFrom p (List.ofFn w.val)
  have hlen (w : S) : (r w).1.length = l := (Finset.mem_filter.mp w.property).2
  let f (w : S) : (Fin l → Fin b) × Fin q :=
    (fun i => (r w).1.get ⟨i.val, (hlen w).symm ▸ i.isLt⟩, (r w).2)
  have hf (w : S) : List.ofFn (f w).1 = (r w).1 := by
    have hcast {v : List (Fin b)} {m : ℕ} (hm : v.length = m) :
        List.ofFn (fun i : Fin m => v.get ⟨i.val, hm.symm ▸ i.isLt⟩) = v := by
      subst m
      exact List.ofFn_get v
    exact hcast (hlen w)
  have hi : Function.Injective f := by
    intro u v h
    apply Subtype.ext
    apply List.ofFn_injective
    apply C.injective_recordFrom_reachable hC u₀
    apply Prod.ext
    · exact (hf u).symm.trans ((congrArg (fun z => List.ofFn z.1) h).trans (hf v))
    · have hstate : (f u).2 = (f v).2 := congrArg Prod.snd h
      exact hstate
  simpa only [S, Fintype.card_coe, Fintype.card_prod, Fintype.card_fun, Fintype.card_fin]
    using Fintype.card_le_of_injective f hi

end FiniteStateCompressor

end Normality
