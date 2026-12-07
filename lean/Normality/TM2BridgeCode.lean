module

public import Mathlib.Computability.TuringMachine.ToPartrec
public import Mathlib.Computability.PartrecBasis

@[expose] public section

/-!
# Codes for the TM2 bridge

A `ToPartrec.Code` computing the length of a list of ones, and, for every computable
`g : ℕ → ℕ`, a code sending `List.replicate n 1` to `[g n]`.
-/

namespace Normality.TM2Bridge

open Turing ToPartrec

/-- Rearranges `a :: r` into `r.headI :: a :: r.tail`. -/
def wCode : Code := Code.cons (Code.comp Code.head Code.tail)
  (Code.cons Code.head (Code.comp Code.tail Code.tail))

def gCode : Code := Code.cons (Code.comp Code.succ Code.zero')
  (Code.cons (Code.comp Code.succ Code.tail) (Code.comp Code.tail Code.tail))

def lenStep : Code := Code.comp (Code.case Code.zero' gCode) wCode

def lenCode : Code := Code.comp (Code.fix lenStep) Code.zero'

theorem head_eval' : Code.head.eval = fun v => pure [v.headI] := funext Code.head_eval

theorem lenStep_eval_succ (a k : ℕ) :
    lenStep.eval (a :: List.replicate (k + 1) 1) = pure (1 :: (a + 1) :: List.replicate k 1) := by
  simp [lenStep, wCode, gCode, List.replicate_succ, head_eval']

theorem lenStep_eval_nil (a : ℕ) : lenStep.eval [a] = pure [0, a] := by
  simp [lenStep, wCode, gCode, head_eval']

theorem fix_lenStep_eval (k : ℕ) : ∀ a : ℕ,
    (Code.fix lenStep).eval (a :: List.replicate k 1) = pure [a + k] := by
  induction k with
  | zero =>
      intro a
      rw [Code.fix_eval]
      apply Part.eq_some_iff.mpr
      apply PFun.fix_stop
      simp [lenStep_eval_nil]
  | succ k ih =>
      intro a
      have h := ih (a + 1)
      rw [Code.fix_eval] at h ⊢
      apply Part.eq_some_iff.mpr
      have h' := Part.eq_some_iff.mp h
      have e : a + 1 + k = a + (k + 1) := by omega
      rw [e] at h'
      exact PFun.mem_fix_iff.mpr (Or.inr ⟨(a + 1) :: List.replicate k 1,
        by simp [lenStep_eval_succ], h'⟩)

theorem lenCode_eval (n : ℕ) : lenCode.eval (List.replicate n 1) = pure [n] := by
  simp only [lenCode, Code.comp_eval, Code.zero'_eval]
  change Part.bind (Part.some (0 :: List.replicate n 1)) (Code.eval (Code.fix lenStep)) = _
  erw [Part.bind_some, fix_lenStep_eval, zero_add]

/-- Every computable function has a code acting on unary lists of ones. -/
theorem exists_code_unary {g : ℕ → ℕ} (hg : Computable g) :
    ∃ c : Code, ∀ n, c.eval (List.replicate n 1) = pure [g n] := by
  have hp : Nat.Partrec' fun v : List.Vector ℕ 1 => (Part.some (g v.head) : Part ℕ) :=
    Nat.Partrec'.part_iff₁.mpr hg.partrec
  obtain ⟨c, hc⟩ := Code.exists_code hp
  refine ⟨Code.comp c lenCode, fun n => ?_⟩
  rw [Code.comp_eval]
  change Part.bind (lenCode.eval (List.replicate n 1)) (Code.eval c) = _
  rw [lenCode_eval]
  change Part.bind (Part.some [n]) (Code.eval c) = _
  erw [Part.bind_some]
  have := hc ⟨[n], rfl⟩
  simpa [List.Vector.head] using this

end Normality.TM2Bridge
