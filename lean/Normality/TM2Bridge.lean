module

public import Normality.TM2BridgeCode
public import Mathlib.Computability.TuringMachine.Computable
public import Mathlib.Tactic.DeriveFintype
public import Mathlib.Computability.Primrec.List

@[expose] public section

/-!
# From `Computable` to `TM2Computable`

For every computable `f : ℕ → List Bool` we build a `FinTM2` computing `f` with unary input
`List.replicate n true` and Boolean output. The machine runs three phases:

1. **pre**: turn the unary input into `trList (List.replicate n 1)` on the `main` stack;
2. **core**: Mathlib's `PartrecToTM2.tr`, restricted to the finite support of a code `C`
   with `C.eval (List.replicate n 1) = [encodeBits (f n)]`;
3. **post**: decode `trNat (encodeBits (f n))` onto a Boolean output stack.
-/

namespace Normality.TM2Bridge

open Turing PartrecToTM2 ToPartrec Function

instance instFintypeK' : Fintype K' :=
  ⟨{K'.main, K'.rev, K'.aux, K'.stack}, by intro x; cases x <;> simp⟩

/-- Stacks: `none` is the input, `some none` the output, `some (some k)` the core stacks. -/
abbrev KK := Option (Option K')

abbrev GG : KK → Type
  | none => Bool
  | some none => Bool
  | some (some _) => Γ'

instance : Fintype (GG none) := inferInstanceAs (Fintype Bool)

/-- Labels: pre phase, post phase, post-phase peek, and the core labels in the support `S`. -/
inductive LL (S : Finset Λ')
  | pre
  | post
  | peek
  | core (q : {q // q ∈ S})
  deriving DecidableEq, Fintype

instance (S : Finset Λ') : Inhabited (LL S) := ⟨LL.pre⟩

abbrev St := Option Γ'

variable (S : Finset Λ')

/-- Relabelling of core labels. -/
def rl (q : Λ') : LL S := if h : q ∈ S then LL.core ⟨q, h⟩ else LL.post

/-- Transport of a core statement; `halt` becomes a jump to the post phase. -/
def mapStmt : TM2.Stmt (fun _ : K' => Γ') Λ' St → TM2.Stmt GG (LL S) St
  | TM2.Stmt.push k f q => TM2.Stmt.push (some (some k)) f (mapStmt q)
  | TM2.Stmt.peek k f q => TM2.Stmt.peek (some (some k)) f (mapStmt q)
  | TM2.Stmt.pop k f q => TM2.Stmt.pop (some (some k)) f (mapStmt q)
  | TM2.Stmt.load a q => TM2.Stmt.load a (mapStmt q)
  | TM2.Stmt.branch p q₁ q₂ => TM2.Stmt.branch p (mapStmt q₁) (mapStmt q₂)
  | TM2.Stmt.goto l => TM2.Stmt.goto fun v => rl S (l v)
  | TM2.Stmt.halt => TM2.Stmt.goto fun _ => LL.post

/-- Embedding of core stacks with given input and output stacks. -/
def emb (T : K' → List Γ') (inp out : List Bool) : (k : KK) → List (GG k)
  | none => inp
  | some none => out
  | some (some k) => T k

theorem emb_update (T : K' → List Γ') (inp out : List Bool) (k : K') (x : List Γ') :
    emb (update T k x) inp out = update (emb T inp out) (some (some k)) x := by
  funext j
  rcases j with _ | _ | j
  · rfl
  · rfl
  · by_cases h : j = k
    · subst h
      show update T j x j = update (emb T inp out) (some (some j)) x (some (some j))
      rw [update_self]
      exact (update_self (f := emb T inp out) (some (some j)) x).symm
    · show update T k x j = update (emb T inp out) (some (some k)) x (some (some j))
      rw [update_of_ne h]
      unfold Function.update
      rw [dif_neg (by simpa using h)]
      rfl

/-- Lifting of a core configuration. -/
def liftCfg (c : TM2.Cfg (fun _ : K' => Γ') Λ' St) (inp out : List Bool) : TM2.Cfg GG (LL S) St :=
  ⟨some (match c.l with | none => LL.post | some q => rl S q), c.var, emb c.stk inp out⟩

theorem stepAux_mapStmt (s : TM2.Stmt (fun _ : K' => Γ') Λ' St) (v : St)
    (T : K' → List Γ') (inp out : List Bool) :
    TM2.stepAux (mapStmt S s) v (emb T inp out) = liftCfg S (TM2.stepAux s v T) inp out := by
  induction s generalizing v T with
  | push k f q ih =>
      simp only [mapStmt, TM2.stepAux]
      rw [← ih, emb_update]; rfl
  | peek k f q ih =>
      simp only [mapStmt, TM2.stepAux]
      exact ih _ _
  | pop k f q ih =>
      simp only [mapStmt, TM2.stepAux]
      rw [← ih, emb_update]; rfl
  | load a q ih =>
      simp only [mapStmt, TM2.stepAux]
      exact ih _ _
  | branch p q₁ q₂ ih₁ ih₂ =>
      simp only [mapStmt, TM2.stepAux]
      cases p v <;> simp [ih₁, ih₂]
  | goto l => rfl
  | halt => rfl

/-! ### The machine -/

open TM2.Stmt in
/-- The program of the bridge machine for the code `C`. -/
def prog (C : Code) : LL (codeSupp C Cont'.halt) →
    TM2.Stmt GG (LL (codeSupp C Cont'.halt)) St
  | LL.pre =>
      pop none (fun _ (ob : Option Bool) => if ob = some true then some Γ'.bit1 else none) <|
        branch (fun v => v.isSome)
          (push (some (some K'.main)) (fun _ => Γ'.cons) <|
            push (some (some K'.main)) (fun _ => Γ'.bit1) <|
              load (fun _ => none) <| goto fun _ => LL.pre)
          (goto fun _ => rl _ (trNormal C Cont'.halt))
  | LL.post =>
      pop (some (some K'.main)) (fun _ (o : Option Γ') => o) <|
        branch (fun v => decide (v = some Γ'.bit0))
          (push (some none) (fun _ => false) <| goto fun _ => LL.post)
          (branch (fun v => decide (v = some Γ'.bit1)) (goto fun _ => LL.peek)
            (load (fun _ => none) halt))
  | LL.peek =>
      peek (some (some K'.main)) (fun _ (o : Option Γ') => o) <|
        branch (fun v => decide (v = some Γ'.cons))
          (pop (some (some K'.main)) (fun _ _ => none) halt)
          (push (some none) (fun _ => true) <| goto fun _ => LL.post)
  | LL.core q => mapStmt _ (tr q.1)

/-- The bridge machine. -/
abbrev machine (C : Code) : FinTM2 where
  K := KK
  k₀ := none
  k₁ := some none
  Γ := GG
  Λ := LL (codeSupp C Cont'.halt)
  main := LL.pre
  σ := St
  initialState := none
  m := prog C

/-! ### Stack bookkeeping -/

theorem emb_update_none (T : K' → List Γ') (inp out : List Bool) (x : List Bool) :
    update (emb T inp out) none x = emb T x out := by
  funext j
  rcases j with _ | _ | j
  · exact update_self (f := emb T inp out) none x
  · unfold Function.update; rw [dif_neg (by simp)]; rfl
  · unfold Function.update; rw [dif_neg (by simp)]; rfl

theorem emb_update_out (T : K' → List Γ') (inp out : List Bool) (x : List Bool) :
    update (emb T inp out) (some none) x = emb T inp x := by
  funext j
  rcases j with _ | _ | j
  · unfold Function.update; rw [dif_neg (by simp)]; rfl
  · exact update_self (f := emb T inp out) (some none) x
  · unfold Function.update; rw [dif_neg (by simp)]; rfl

theorem reaches_single {M : LL S → TM2.Stmt GG (LL S) St} {a b : TM2.Cfg GG (LL S) St}
    (h : TM2.step M a = some b) : TM2.Reaches M a b :=
  Relation.ReflTransGen.single (by rw [h]; rfl)

/-! ### Phase 1: unary input to `trList (List.replicate n 1)` -/

theorem trList_replicate_one_cons (j : ℕ) (W : List Γ') :
    trList (List.replicate j 1) ++ (Γ'.bit1 :: Γ'.cons :: W) =
      Γ'.bit1 :: Γ'.cons :: (trList (List.replicate j 1) ++ W) := by
  induction j with
  | zero => rfl
  | succ j ih =>
      have h1 : trNat 1 = [Γ'.bit1] := rfl
      simp only [List.replicate_succ, trList, h1, List.cons_append, List.nil_append] at ih ⊢
      rw [ih]

theorem pre_step (C : Code) (W : List Γ') (j : ℕ) :
    TM2.step (prog C) ⟨some LL.pre, none, emb (K'.elim W [] [] []) (List.replicate (j + 1) true) []⟩ =
      some ⟨some LL.pre, none,
        emb (K'.elim (Γ'.bit1 :: Γ'.cons :: W) [] [] []) (List.replicate j true) []⟩ := by
  simp only [TM2.step, prog, TM2.stepAux]
  rw [emb_update_none]
  have h1 : (emb (K'.elim W [] [] []) (List.replicate (j + 1) true) [] none).head? = some true := by
    simp [emb, List.replicate_succ]
  have h2 : (emb (K'.elim W [] [] []) (List.replicate (j + 1) true) [] none).tail =
      List.replicate j true := by simp [emb, List.replicate_succ]
  rw [h1, h2]
  simp only [if_true, Option.isSome_some, cond_true]
  rw [← emb_update, ← emb_update]
  congr 3
  funext k; cases k <;> rfl

theorem pre_done (C : Code) (W : List Γ') :
    TM2.step (prog C) ⟨some LL.pre, none, emb (K'.elim W [] [] []) [] []⟩ =
      some ⟨some (rl _ (trNormal C Cont'.halt)), none, emb (K'.elim W [] [] []) [] []⟩ := by
  simp only [TM2.step, prog, TM2.stepAux]
  rw [emb_update_none]
  rfl

theorem pre_reaches (C : Code) (j : ℕ) : ∀ W : List Γ',
    TM2.Reaches (prog C) ⟨some LL.pre, none, emb (K'.elim W [] [] []) (List.replicate j true) []⟩
      ⟨some (rl _ (trNormal C Cont'.halt)), none,
        emb (K'.elim (trList (List.replicate j 1) ++ W) [] [] []) [] []⟩ := by
  induction j with
  | zero => intro W; exact reaches_single _ (pre_done C W)
  | succ j ih =>
      intro W
      refine Relation.ReflTransGen.head (b := ⟨some LL.pre, none,
        emb (K'.elim (Γ'.bit1 :: Γ'.cons :: W) [] [] []) (List.replicate j true) []⟩)
        (by rw [pre_step]; rfl) ?_
      have := ih (Γ'.bit1 :: Γ'.cons :: W)
      rw [trList_replicate_one_cons] at this
      have h1 : trNat 1 = [Γ'.bit1] := rfl
      have e : trList (List.replicate (j + 1) 1) ++ W =
          Γ'.bit1 :: Γ'.cons :: (trList (List.replicate j 1) ++ W) := by
        simp [List.replicate_succ, trList, h1]
      rw [e]; exact this

/-! ### Phase 2: the core computation -/

theorem step_lift (C : Code) {q : Λ'} (hq : q ∈ codeSupp C Cont'.halt) (v : St)
    (T : K' → List Γ') (inp out : List Bool) :
    TM2.step (prog C) (liftCfg _ ⟨some q, v, T⟩ inp out) =
      some (liftCfg _ (TM2.stepAux (tr q) v T) inp out) := by
  simp only [liftCfg, rl, dif_pos hq, TM2.step, prog]
  exact congrArg some (stepAux_mapStmt _ _ _ _ _ _)

theorem reaches_lift (C : Code) (inp out : List Bool) {c₁ c₂ : TM2.Cfg (fun _ : K' => Γ') Λ' St}
    (h : StateTransition.Reaches (TM2.step tr) c₁ c₂)
    (hmem : c₁.l ∈ Finset.insertNone (codeSupp C Cont'.halt)) :
    TM2.Reaches (prog C) (liftCfg _ c₁ inp out) (liftCfg _ c₂ inp out) := by
  letI : Inhabited Λ' := ⟨trNormal C Cont'.halt⟩
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl => exact Relation.ReflTransGen.refl
  | head hstep hrest ih =>
      rename_i a c'
      have hc' := TM2.step_supports tr (tr_supports C Cont'.halt) hstep hmem
      obtain ⟨l, v, T⟩ := a
      cases l with
      | none => simp [TM2.step] at hstep
      | some q =>
          have hq : q ∈ codeSupp C Cont'.halt := Finset.some_mem_insertNone.mp hmem
          simp only [TM2.step, Option.mem_def, Option.some.injEq] at hstep
          subst hstep
          exact Relation.ReflTransGen.head (by rw [step_lift C hq]; rfl) (ih hc')

theorem core_reaches (C : Code) (v r : List ℕ) (h : C.eval v = pure r) :
    TM2.Reaches (prog C) (liftCfg _ (init C v) [] []) (liftCfg _ (halt r) [] []) := by
  letI : Inhabited Λ' := ⟨trNormal C Cont'.halt⟩
  have hev := tr_eval C v
  rw [h] at hev
  have hmem : halt r ∈ StateTransition.eval (TM2.step tr) (init C v) := by
    rw [hev]; simp; exact Part.mem_some _
  have hr := (StateTransition.mem_eval.mp hmem).1
  refine reaches_lift C [] [] hr ?_
  exact Finset.some_mem_insertNone.mpr (tr_supports C Cont'.halt).1

/-! ### Phase 3: decoding the output -/

/-- The output bits, most significant first, after a leading `1`. -/
def encodeBits (L : List Bool) : ℕ := L.foldl (fun a b => 2 * a + cond b 1 0) 1

theorem encodeBits_nil : encodeBits [] = 1 := rfl

theorem encodeBits_append (L : List Bool) (b : Bool) :
    encodeBits (L ++ [b]) = 2 * encodeBits L + cond b 1 0 := by
  simp [encodeBits, List.foldl_append]

theorem one_le_encodeBits (L : List Bool) : 1 ≤ encodeBits L := by
  induction L using List.reverseRecOn with
  | nil => simp [encodeBits]
  | append_singleton L b ih => rw [encodeBits_append]; omega

theorem exists_pos_of_one_le {a : ℕ} (ha : 1 ≤ a) : ∃ p : PosNum, (a : Num) = Num.pos p ∧ (p : ℕ) = a := by
  rcases h : (a : Num) with _ | p
  · have : ((a : Num) : ℕ) = a := Num.to_of_nat a
    rw [h] at this; simp at this; omega
  · refine ⟨p, rfl, ?_⟩
    have : ((a : Num) : ℕ) = a := Num.to_of_nat a
    rw [h] at this; simpa using this

theorem trNat_two_mul_add_one {a : ℕ} (ha : 1 ≤ a) : trNat (2 * a + 1) = Γ'.bit1 :: trNat a := by
  obtain ⟨p, hp, hpa⟩ := exists_pos_of_one_le ha
  have h1 : ((2 * a + 1 : ℕ) : Num) = Num.pos (PosNum.bit1 p) := by
    rw [← Num.of_to_nat (Num.pos (PosNum.bit1 p))]
    congr 1
    simp [Num.cast_pos, PosNum.cast_bit1, hpa]; omega
  unfold trNat; rw [h1, hp]; rfl

theorem trNat_two_mul {a : ℕ} (ha : 1 ≤ a) : trNat (2 * a) = Γ'.bit0 :: trNat a := by
  obtain ⟨p, hp, hpa⟩ := exists_pos_of_one_le ha
  have h1 : ((2 * a : ℕ) : Num) = Num.pos (PosNum.bit0 p) := by
    rw [← Num.of_to_nat (Num.pos (PosNum.bit0 p))]
    congr 1
    simp [Num.cast_pos, PosNum.cast_bit0, hpa]; omega
  unfold trNat; rw [h1, hp]; rfl

theorem trNat_head {a : ℕ} (ha : 1 ≤ a) : ∃ x xs, trNat a = x :: xs ∧ x ≠ Γ'.cons := by
  obtain ⟨p, hp, -⟩ := exists_pos_of_one_le ha
  have hne : trNat a ≠ [] := by
    unfold trNat; rw [hp]; cases p <;> simp [trNum, trPosNum]
  obtain ⟨x, xs, hx⟩ := List.exists_cons_of_ne_nil hne
  refine ⟨x, xs, hx, fun hc => ?_⟩
  have := trNat_natEnd a x (by rw [hx]; exact List.mem_cons_self)
  rw [hc] at this; simp at this

theorem post_step0 (C : Code) (v : St) (W : List Γ') (out : List Bool) :
    TM2.step (prog C) ⟨some LL.post, v, emb (K'.elim (Γ'.bit0 :: W) [] [] []) [] out⟩ =
      some ⟨some LL.post, some Γ'.bit0, emb (K'.elim W [] [] []) [] (false :: out)⟩ := by
  simp only [TM2.step, prog, TM2.stepAux]
  rw [← emb_update, K'.elim_update_main, emb_update_out]
  rfl

theorem post_step1 (C : Code) (v : St) (W : List Γ') (out : List Bool) :
    TM2.step (prog C) ⟨some LL.post, v, emb (K'.elim (Γ'.bit1 :: W) [] [] []) [] out⟩ =
      some ⟨some LL.peek, some Γ'.bit1, emb (K'.elim W [] [] []) [] out⟩ := by
  simp only [TM2.step, prog, TM2.stepAux]
  rw [← emb_update, K'.elim_update_main]
  rfl

theorem peek_cons (C : Code) (v : St) (W : List Γ') (out : List Bool) :
    TM2.step (prog C) ⟨some LL.peek, v, emb (K'.elim (Γ'.cons :: W) [] [] []) [] out⟩ =
      some ⟨none, none, emb (K'.elim W [] [] []) [] out⟩ := by
  simp only [TM2.step, prog, TM2.stepAux]
  rw [← emb_update, K'.elim_update_main]
  rfl

theorem peek_other (C : Code) (v : St) (x : Γ') (hx : x ≠ Γ'.cons) (W : List Γ') (out : List Bool) :
    TM2.step (prog C) ⟨some LL.peek, v, emb (K'.elim (x :: W) [] [] []) [] out⟩ =
      some ⟨some LL.post, some x, emb (K'.elim (x :: W) [] [] []) [] (true :: out)⟩ := by
  simp only [TM2.step, prog, TM2.stepAux]
  simp only [emb, K'.elim_main, List.head?_cons, Option.some.injEq, hx, decide_false, cond_false]
  rw [emb_update_out]

theorem post_reaches (C : Code) (L : List Bool) : ∀ (v : St) (out : List Bool),
    TM2.Reaches (prog C)
      ⟨some LL.post, v, emb (K'.elim (trNat (encodeBits L) ++ [Γ'.cons]) [] [] []) [] out⟩
      ⟨none, none, emb (K'.elim [] [] [] []) [] (L ++ out)⟩ := by
  induction L using List.reverseRecOn with
  | nil =>
      intro v out
      have h1 : trNat (encodeBits []) ++ [Γ'.cons] = Γ'.bit1 :: [Γ'.cons] := rfl
      rw [h1]
      refine Relation.ReflTransGen.head (by rw [post_step1]; rfl) ?_
      exact reaches_single _ (peek_cons C _ [] out)
  | append_singleton L b ih =>
      intro v out
      have he := one_le_encodeBits L
      rw [encodeBits_append]
      cases b with
      | false =>
          simp only [cond_false, add_zero]
          rw [trNat_two_mul he, List.cons_append]
          refine Relation.ReflTransGen.head (b := ⟨some LL.post, some Γ'.bit0,
            emb (K'.elim (trNat (encodeBits L) ++ [Γ'.cons]) [] [] []) [] (false :: out)⟩)
            (by rw [post_step0]; rfl) ?_
          rw [show L ++ [false] ++ out = L ++ false :: out by simp]
          exact ih (some Γ'.bit0) (false :: out)
      | true =>
          simp only [cond_true]
          rw [trNat_two_mul_add_one he, List.cons_append]
          obtain ⟨x, xs, hx, hxc⟩ := trNat_head he
          refine Relation.ReflTransGen.head (b := ⟨some LL.peek, some Γ'.bit1,
            emb (K'.elim (trNat (encodeBits L) ++ [Γ'.cons]) [] [] []) [] out⟩)
            (by rw [post_step1]; rfl) ?_
          have hih := ih (some x) (true :: out)
          rw [hx, List.cons_append] at hih ⊢
          refine Relation.ReflTransGen.head (b := ⟨some LL.post, some x,
            emb (K'.elim (x :: (xs ++ [Γ'.cons])) [] [] []) [] (true :: out)⟩)
            (by rw [peek_other C _ x hxc]; rfl) ?_
          rw [show L ++ [true] ++ out = L ++ true :: out by simp]
          exact hih

/-! ### Assembly -/

theorem reaches_to_evals {σ : Type*} {f : σ → Option σ} {a b : σ}
    (h : Relation.ReflTransGen (fun a b => b ∈ f a) a b) :
    ∃ n, (flip bind f)^[n] (some a) = some b := by
  induction h with
  | refl => exact ⟨0, rfl⟩
  | tail _ hstep ih =>
      obtain ⟨n, hn⟩ := ih
      refine ⟨n + 1, ?_⟩
      rw [Function.iterate_succ_apply', hn]
      exact hstep

theorem primrec_encodeBits : Primrec encodeBits := by
  have h : Primrec₂ fun (_ : List Bool) (p : ℕ × Bool) => 2 * p.1 + cond p.2 1 0 :=
    (Primrec.nat_add.comp (Primrec.nat_mul.comp (Primrec.const 2) (Primrec.fst.comp Primrec.snd))
      (Primrec.cond (Primrec.snd.comp Primrec.snd) (Primrec.const 1) (Primrec.const 0))).to₂
  exact (Primrec.list_foldl Primrec.id (Primrec.const 1) h).of_eq fun L => rfl

theorem initList_eq (C : Code) (l : List Bool) :
    initList (machine C) l = ⟨some LL.pre, none, emb (K'.elim [] [] [] []) l []⟩ := by
  unfold initList
  congr 1
  funext k
  rcases k with _ | _ | k
  · rfl
  · rfl
  · cases k <;> rfl

theorem haltList_eq (C : Code) (l : List Bool) :
    haltList (machine C) l = ⟨none, none, emb (K'.elim [] [] [] []) [] l⟩ := by
  unfold haltList
  congr 1
  funext k
  rcases k with _ | _ | k
  · rfl
  · rfl
  · cases k <;> rfl

theorem machine_reaches (C : Code) (f : ℕ → List Bool)
    (hC : ∀ n, C.eval (List.replicate n 1) = pure [encodeBits (f n)]) (n : ℕ) :
    TM2.Reaches (prog C) (initList (machine C) (List.replicate n true))
      (haltList (machine C) (f n)) := by
  rw [initList_eq, haltList_eq]
  have h1 := pre_reaches C n []
  rw [List.append_nil] at h1
  have h2 := core_reaches C (List.replicate n 1) [encodeBits (f n)] (hC n)
  have h3 := post_reaches C (f n) none []
  rw [List.append_nil] at h3
  have e1 : liftCfg (codeSupp C Cont'.halt) (init C (List.replicate n 1)) [] [] =
      ⟨some (rl _ (trNormal C Cont'.halt)), none,
        emb (K'.elim (trList (List.replicate n 1)) [] [] []) [] []⟩ := rfl
  have e2 : liftCfg (codeSupp C Cont'.halt) (halt [encodeBits (f n)]) [] [] =
      ⟨some LL.post, none,
        emb (K'.elim (trNat (encodeBits (f n)) ++ [Γ'.cons]) [] [] []) [] []⟩ := by
    simp [liftCfg, halt, trList]
  rw [e1, e2] at h2
  exact h1.trans (h2.trans h3)

/-- **The bridge.** Every computable `f : ℕ → List Bool` is `TM2Computable` with unary input and
Boolean output. -/
theorem tm2Computable_of_computable {f : ℕ → List Bool} (hf : Computable f) :
    Nonempty (Turing.TM2Computable (fun n : ℕ => List.replicate n true)
      (id : List Bool → List Bool) f) := by
  have hg : Computable fun n => encodeBits (f n) := primrec_encodeBits.to_comp.comp hf
  obtain ⟨C, hC⟩ := exists_code_unary hg
  refine ⟨⟨⟨machine C, Equiv.refl Bool, Equiv.refl Bool⟩, fun n => ?_⟩⟩
  have hmap : ∀ l : List Bool, List.map (Equiv.refl Bool).invFun l = l := fun l => by
    simp [Equiv.refl]
  have hr := machine_reaches C f hC n
  obtain ⟨k, hk⟩ := Classical.indefiniteDescription _ (reaches_to_evals hr)
  refine ⟨k, ?_⟩
  simp only [hmap, id, Option.map_some]
  exact hk

end Normality.TM2Bridge
