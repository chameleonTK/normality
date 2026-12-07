module

public import Normality.R17EffectivePrefix
public import Mathlib.Computability.Primrec.List

@[expose] public section

/-!
# Primitive recursiveness of the effective R17 construction

We show `Primrec effState`, hence `Computable effPrefix`.
-/

namespace Normality

open Primrec

/-! ### Helper lemmas -/

theorem primrec_pow : Primrec₂ (fun a b : ℕ => a ^ b) :=
  Primrec₂.unpaired'.1 Nat.Primrec.pow

theorem list_all_eq_foldr {β : Type*} (l : List β) (p : β → Bool) :
    l.all p = l.foldr (fun b s => p b && s) true := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.all_cons, ih]

theorem list_any_eq_foldr {β : Type*} (l : List β) (p : β → Bool) :
    l.any p = l.foldr (fun b s => p b || s) false := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.any_cons, ih]

theorem list_countP_eq_foldr {β : Type*} (l : List β) (p : β → Bool) :
    l.countP p = l.foldr (fun b s => cond (p b) (s + 1) s) 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => cases h : p a <;> simp [List.countP_cons, ih, h]

variable {α β : Type*} [Primcodable α] [Primcodable β]

theorem primrec_all {f : α → List β} {p : α → β → Bool} (hf : Primrec f) (hp : Primrec₂ p) :
    Primrec fun a => (f a).all (p a) :=
  (list_foldr hf (const true) (Primrec.and.comp (hp.comp fst (fst.comp snd)) (snd.comp snd)).to₂
    ).of_eq fun a => by rw [list_all_eq_foldr]

theorem primrec_any {f : α → List β} {p : α → β → Bool} (hf : Primrec f) (hp : Primrec₂ p) :
    Primrec fun a => (f a).any (p a) :=
  (list_foldr hf (const false) (Primrec.or.comp (hp.comp fst (fst.comp snd)) (snd.comp snd)).to₂
    ).of_eq fun a => by rw [list_any_eq_foldr]

theorem primrec_countP {f : α → List β} {p : α → β → Bool} (hf : Primrec f) (hp : Primrec₂ p) :
    Primrec fun a => (f a).countP (p a) :=
  (list_foldr hf (const 0) (Primrec.cond (hp.comp fst (fst.comp snd)) (succ.comp (snd.comp snd))
    (snd.comp snd)).to₂).of_eq fun a => by rw [list_countP_eq_foldr]

/-! ### `wstart` by bounded search -/

def wstartB (b m : ℕ) : ℕ := (List.range (m + 1)).findIdx (fun c => decide (2 ^ m ≤ b ^ c)) + 1

theorem wstartB_eq {b : ℕ} (hb : 2 ≤ b) (m : ℕ) : wstartB b m = wstart b m := by
  unfold wstartB wstart
  congr 1
  have hc : Nat.clog b (2 ^ m) ≤ m := Nat.clog_le_of_le_pow (Nat.pow_le_pow_left hb m)
  have hiff : ∀ c, 2 ^ m ≤ b ^ c ↔ Nat.clog b (2 ^ m) ≤ c := fun c =>
    (Nat.clog_le_iff_le_pow (by omega)).symm
  rw [List.findIdx_eq (by simp; omega)]
  simp only [List.getElem_range]
  refine ⟨decide_eq_true ((hiff _).mpr le_rfl), fun j hj => ?_⟩
  rw [decide_eq_false_iff_not, hiff]; omega

theorem primrec_wstartB : Primrec₂ wstartB := by
  have hp : Primrec₂ (fun (a : ℕ × ℕ) (c : ℕ) => decide (2 ^ a.2 ≤ a.1 ^ c)) :=
    (nat_le.decide.comp (primrec_pow.comp (const 2) (snd.comp fst))
      (primrec_pow.comp (fst.comp fst) snd)).to₂
  have h := succ.comp (list_findIdx (list_range.comp (succ.comp snd)) hp)
  exact h.to₂.of_eq fun b m => rfl

/-! ### A Boolean version of the test -/

def absd (a b : ℕ) : ℕ := (a - b) + (b - a)

theorem natAbs_eq_absd (a b : ℕ) : (((a : ℤ) - (b : ℤ)).natAbs) = absd a b := by
  unfold absd; omega

def inShB (q b d D r : ℕ) : Bool :=
  decide (4 * (q + 1) ^ 2 * d * 2 ^ D + b * 2 ^ D ≤ 4 * (q + 1) ^ 2 * b * r) &&
    decide (4 * (q + 1) ^ 2 * b * r + b * 2 ^ D < 4 * (q + 1) ^ 2 * (d + 1) * 2 ^ D)

theorem inShB_iff (q b d D r : ℕ) : inShB q b d D r = true ↔ inShrunk q b d D r := by
  simp [inShB, inShrunk]

def cntB (q b d c' D s e : ℕ) : ℕ :=
  (List.range (e - s)).countP fun i => inShB q b d D ((b ^ (s + i) * c') % 2 ^ D)

theorem countP_range_eq_card (n : ℕ) (p : ℕ → Bool) :
    (List.range n).countP p = ((Finset.range n).filter fun i => p i = true).card := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [List.range_succ, List.countP_append, ih, Finset.range_add_one, Finset.filter_insert]
      by_cases h : p n = true
      · rw [if_pos h, Finset.card_insert_of_notMem (by simp)]
        simp [h]
      · rw [if_neg h]
        simp [h]

theorem cntB_eq (q b d c' D s e : ℕ) : cntB q b d c' D s e = pieceCnt q b d c' D s e := by
  unfold cntB pieceCnt
  rw [countP_range_eq_card]
  symm
  refine Finset.card_nbij' (fun j => j - s) (fun j => s + j) ?_ ?_ ?_ ?_
  · intro j hj
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_setOf_eq, Finset.mem_range] at hj ⊢
    refine ⟨by omega, ?_⟩
    rw [show s + (j - s) = j by omega, inShB_iff]; exact hj.2
  · intro j hj
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_setOf_eq, Finset.mem_range] at hj ⊢
    refine ⟨by omega, ?_⟩
    rw [← inShB_iff]; exact hj.2
  · intro j hj
    simp only [Finset.coe_filter, Finset.mem_Ico, Set.mem_setOf_eq] at hj
    simp only; omega
  · intro j _; simp only; omega

def contB (c m c' D : ℕ) : Bool :=
  decide (m + 2 ≤ D) && decide (c * 2 ^ (D - m) ≤ c') && decide (c' + 1 ≤ (c + 1) * 2 ^ (D - m))

def growB (q m D : ℕ) : Bool := decide ((q + 6) * (2 * m + 2) ≤ D) && decide ((q + 2) ^ 10 ≤ D)

def liouB (q c' D : ℕ) : Bool :=
  (List.range (2 ^ D + 1)).any fun qq => (List.range (qq + 2)).any fun A =>
    decide (2 ≤ qq) && decide (absd (qq * c') (A * 2 ^ D) * qq ^ q < 2 ^ D) &&
      decide (absd (qq * (c' + 1)) (A * 2 ^ D) * qq ^ q < 2 ^ D)

def pieceB (q m c' D b d n : ℕ) : Bool :=
  !decide (max (n ^ 3) (wstartB b m) < min ((n + 1) ^ 3) (wstartB b D)) ||
    decide ((min ((n + 1) ^ 3) (wstartB b D) - max (n ^ 3) (wstartB b m)) * (2 * (q + 1) ^ 2 - b) ≤
      2 * b * (q + 1) ^ 2 * cntB q b d c' D (max (n ^ 3) (wstartB b m))
        (min ((n + 1) ^ 3) (wstartB b D)) + 2 * b * blen n)

def countB (q m c' D : ℕ) : Bool :=
  (List.range (q + 2)).all fun b => !decide (2 ≤ b) ||
    (List.range b).all fun d => (List.range (D + 2)).all fun n => pieceB q m c' D b d n

def testB (z : ℕ × ℕ × ℕ × ℕ × ℕ) : Bool :=
  contB z.2.1 z.2.2.1 z.2.2.2.1 z.2.2.2.2 && growB z.1 z.2.2.1 z.2.2.2.2 &&
    liouB z.1 z.2.2.2.1 z.2.2.2.2 && countB z.1 z.2.2.1 z.2.2.2.1 z.2.2.2.2

theorem contB_iff (c m c' D : ℕ) : contB c m c' D = true ↔ Tcont c m c' D := by
  simp [contB, Tcont, and_assoc]

theorem growB_iff (q m D : ℕ) : growB q m D = true ↔ Tgrow q m D := by
  simp [growB, Tgrow]

theorem liouB_iff (q c' D : ℕ) : liouB q c' D = true ↔ Tliou q c' D := by
  simp only [liouB, Tliou, List.any_eq_true, List.mem_range, Finset.mem_range, Bool.and_eq_true,
    decide_eq_true_eq, natAbs_eq_absd]
  constructor
  · rintro ⟨qq, hqq, A, hA, ⟨h1, h2⟩, h3⟩; exact ⟨qq, hqq, A, hA, h1, h2, h3⟩
  · rintro ⟨qq, hqq, A, hA, h1, h2, h3⟩; exact ⟨qq, hqq, A, hA, ⟨h1, h2⟩, h3⟩

theorem pieceB_iff {q m c' D b d n : ℕ} (hb : 2 ≤ b) :
    pieceB q m c' D b d n = true ↔ (pS b m n < pE b D n →
      (pE b D n - pS b m n) * (2 * (q + 1) ^ 2 - b) ≤
        2 * b * (q + 1) ^ 2 * pieceCnt q b d c' D (pS b m n) (pE b D n) + 2 * b * blen n) := by
  simp only [pieceB, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    decide_eq_false_iff_not, decide_eq_true_eq, wstartB_eq hb, cntB_eq]
  unfold pS pE
  constructor
  · rintro (h | h) hlt
    · exact absurd hlt h
    · exact h
  · intro h
    by_cases hlt : max (n ^ 3) (wstart b m) < min ((n + 1) ^ 3) (wstart b D)
    · exact Or.inr (h hlt)
    · exact Or.inl hlt

theorem countB_iff (q m c' D : ℕ) : countB q m c' D = true ↔ Tcount q m c' D := by
  simp only [countB, Tcount, List.all_eq_true, List.mem_range, Finset.mem_Icc, Finset.mem_range,
    Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true, decide_eq_false_iff_not]
  constructor
  · intro h b ⟨hb1, hb2⟩ d hd n hn
    rcases h b (by omega) with h' | h'
    · exact absurd hb1 h'
    · exact (pieceB_iff hb1).mp (h' d hd n hn)
  · intro h b hb
    by_cases hb1 : 2 ≤ b
    · exact Or.inr fun d hd n hn => (pieceB_iff hb1).mpr (h b ⟨hb1, by omega⟩ d hd n hn)
    · exact Or.inl hb1

theorem testB_eq (q c m c' D : ℕ) : testB (q, c, m, c', D) = decide (Test q c m c' D) := by
  have h : testB (q, c, m, c', D) =
      (contB c m c' D && growB q m D && liouB q c' D && countB q m c' D) := rfl
  rw [h]
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_iff]
  simp only [Bool.and_eq_true, contB_iff, growB_iff, liouB_iff, countB_iff]
  unfold Test
  tauto

/-! ### Primitive recursiveness of the Boolean test -/

section PR

variable {γ : Type*} [Primcodable γ]

theorem pr_le {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) :
    Primrec fun a => decide (f a ≤ g a) := nat_le.decide.comp hf hg

theorem pr_lt {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) :
    Primrec fun a => decide (f a < g a) := nat_lt.decide.comp hf hg

theorem pr_add {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => f a + g a :=
  nat_add.comp hf hg

theorem pr_sub {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => f a - g a :=
  nat_sub.comp hf hg

theorem pr_mul {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => f a * g a :=
  nat_mul.comp hf hg

theorem pr_pow {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => f a ^ g a :=
  primrec_pow.comp hf hg

theorem pr_and {f g : γ → Bool} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => f a && g a :=
  Primrec.and.comp hf hg

theorem pr_or {f g : γ → Bool} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => f a || g a :=
  Primrec.or.comp hf hg

theorem pr_not {f : γ → Bool} (hf : Primrec f) : Primrec fun a => !f a := Primrec.not.comp hf

theorem pr_absd {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) : Primrec fun a => absd (f a) (g a) :=
  pr_add (pr_sub hf hg) (pr_sub hg hf)

theorem pr_c (k : ℕ) : Primrec fun _ : γ => k := const k

theorem pr_contB {f₁ f₂ f₃ f₄ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃)
    (h₄ : Primrec f₄) : Primrec fun a => contB (f₁ a) (f₂ a) (f₃ a) (f₄ a) := by
  unfold contB
  exact pr_and (pr_and (pr_le (pr_add h₂ (pr_c 2)) h₄)
    (pr_le (pr_mul h₁ (pr_pow (pr_c 2) (pr_sub h₄ h₂))) h₃))
    (pr_le (pr_add h₃ (pr_c 1)) (pr_mul (pr_add h₁ (pr_c 1)) (pr_pow (pr_c 2) (pr_sub h₄ h₂))))

theorem pr_growB {f₁ f₂ f₃ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃) :
    Primrec fun a => growB (f₁ a) (f₂ a) (f₃ a) := by
  unfold growB
  exact pr_and (pr_le (pr_mul (pr_add h₁ (pr_c 6)) (pr_add (pr_mul (pr_c 2) h₂) (pr_c 2))) h₃)
    (pr_le (pr_pow (pr_add h₁ (pr_c 2)) (pr_c 10)) h₃)

theorem pr_liouB {f₁ f₂ f₃ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃) :
    Primrec fun a => liouB (f₁ a) (f₂ a) (f₃ a) := by
  unfold liouB
  refine primrec_any (list_range.comp (pr_add (pr_pow (pr_c 2) h₃) (pr_c 1))) ?_
  have hs2 : Primrec fun x : γ × ℕ => x.2 := snd
  refine primrec_any (f := fun x : γ × ℕ => List.range (x.2 + 2)) (list_range.comp (pr_add hs2 (pr_c 2))) ?_
  -- variables: `x : (γ × ℕ) × ℕ` with `qq = x.1.2`, `A = x.2`
  have hq : Primrec fun x : (γ × ℕ) × ℕ => f₁ x.1.1 := h₁.comp (fst.comp fst)
  have hc : Primrec fun x : (γ × ℕ) × ℕ => f₂ x.1.1 := h₂.comp (fst.comp fst)
  have hD : Primrec fun x : (γ × ℕ) × ℕ => f₃ x.1.1 := h₃.comp (fst.comp fst)
  have hqq : Primrec fun x : (γ × ℕ) × ℕ => x.1.2 := snd.comp fst
  have hA : Primrec fun x : (γ × ℕ) × ℕ => x.2 := snd
  exact pr_and (pr_and (pr_le (pr_c 2) hqq)
    (pr_lt (pr_mul (pr_absd (pr_mul hqq hc) (pr_mul hA (pr_pow (pr_c 2) hD))) (pr_pow hqq hq))
      (pr_pow (pr_c 2) hD)))
    (pr_lt (pr_mul (pr_absd (pr_mul hqq (pr_add hc (pr_c 1))) (pr_mul hA (pr_pow (pr_c 2) hD)))
      (pr_pow hqq hq)) (pr_pow (pr_c 2) hD))

theorem pr_inShB {f₁ f₂ f₃ f₄ f₅ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃)
    (h₄ : Primrec f₄) (h₅ : Primrec f₅) :
    Primrec fun a => inShB (f₁ a) (f₂ a) (f₃ a) (f₄ a) (f₅ a) := by
  unfold inShB
  have hQ := pr_mul (pr_c 4) (pr_pow (pr_add h₁ (pr_c 1)) (pr_c 2))
  have h2D := pr_pow (pr_c 2) h₄
  exact pr_and (pr_le (pr_add (pr_mul (pr_mul hQ h₃) h2D) (pr_mul h₂ h2D)) (pr_mul (pr_mul hQ h₂) h₅))
    (pr_lt (pr_add (pr_mul (pr_mul hQ h₂) h₅) (pr_mul h₂ h2D))
      (pr_mul (pr_mul hQ (pr_add h₃ (pr_c 1))) h2D))

theorem pr_cntB {f₁ f₂ f₃ f₄ f₅ f₆ f₇ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂)
    (h₃ : Primrec f₃) (h₄ : Primrec f₄) (h₅ : Primrec f₅) (h₆ : Primrec f₆) (h₇ : Primrec f₇) :
    Primrec fun a => cntB (f₁ a) (f₂ a) (f₃ a) (f₄ a) (f₅ a) (f₆ a) (f₇ a) := by
  unfold cntB
  refine primrec_countP (list_range.comp (pr_sub h₇ h₆)) ?_
  have g : ∀ {f : γ → ℕ}, Primrec f → Primrec fun x : γ × ℕ => f x.1 := fun hf => hf.comp fst
  have hs2 : Primrec fun x : γ × ℕ => x.2 := snd
  exact pr_inShB (g h₁) (g h₂) (g h₃) (g h₅)
    (nat_mod.comp (pr_mul (pr_pow (g h₂) (pr_add (g h₆) hs2)) (g h₄)) (pr_pow (pr_c 2) (g h₅)))

theorem pr_blen {f : γ → ℕ} (hf : Primrec f) : Primrec fun a => blen (f a) := by
  unfold blen
  exact pr_sub (pr_pow (pr_add hf (pr_c 1)) (pr_c 3)) (pr_pow hf (pr_c 3))

theorem pr_wstartB {f g : γ → ℕ} (hf : Primrec f) (hg : Primrec g) :
    Primrec fun a => wstartB (f a) (g a) := primrec_wstartB.comp hf hg

theorem pr_pieceB {f₁ f₂ f₃ f₄ f₅ f₆ f₇ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂)
    (h₃ : Primrec f₃) (h₄ : Primrec f₄) (h₅ : Primrec f₅) (h₆ : Primrec f₆) (h₇ : Primrec f₇) :
    Primrec fun a => pieceB (f₁ a) (f₂ a) (f₃ a) (f₄ a) (f₅ a) (f₆ a) (f₇ a) := by
  unfold pieceB
  have hs := nat_max.comp (pr_pow h₇ (pr_c 3)) (pr_wstartB h₅ h₂)
  have he := nat_min.comp (pr_pow (pr_add h₇ (pr_c 1)) (pr_c 3)) (pr_wstartB h₅ h₄)
  exact pr_or (pr_not (pr_lt hs he))
    (pr_le (pr_mul (pr_sub he hs) (pr_sub (pr_mul (pr_c 2) (pr_pow (pr_add h₁ (pr_c 1)) (pr_c 2))) h₅))
      (pr_add (pr_mul (pr_mul (pr_mul (pr_c 2) h₅) (pr_pow (pr_add h₁ (pr_c 1)) (pr_c 2)))
        (pr_cntB h₁ h₅ h₆ h₃ h₄ hs he)) (pr_mul (pr_mul (pr_c 2) h₅) (pr_blen h₇))))

theorem pr_countB {f₁ f₂ f₃ f₄ : γ → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃)
    (h₄ : Primrec f₄) : Primrec fun a => countB (f₁ a) (f₂ a) (f₃ a) (f₄ a) := by
  unfold countB
  refine primrec_all (list_range.comp (pr_add h₁ (pr_c 2))) ?_
  have hb : Primrec fun x : γ × ℕ => x.2 := snd
  refine pr_or (f := fun x : γ × ℕ => !decide (2 ≤ x.2)) (pr_not (pr_le (pr_c 2) hb)) ?_
  refine primrec_all (f := fun x : γ × ℕ => List.range x.2) (list_range.comp hb) ?_
  have hD2 : Primrec fun x : (γ × ℕ) × ℕ => f₄ x.1.1 + 2 := pr_add (h₄.comp (fst.comp fst)) (pr_c 2)
  refine primrec_all (f := fun x : (γ × ℕ) × ℕ => List.range (f₄ x.1.1 + 2)) (list_range.comp hD2) ?_
  -- variables: `x : ((γ × ℕ) × ℕ) × ℕ` with `b = x.1.1.2`, `d = x.1.2`, `n = x.2`
  have g : ∀ {f : γ → ℕ}, Primrec f → Primrec fun x : ((γ × ℕ) × ℕ) × ℕ => f x.1.1.1 :=
    fun hf => hf.comp (fst.comp (fst.comp fst))
  exact pr_pieceB (g h₁) (g h₂) (g h₃) (g h₄) (snd.comp (fst.comp fst)) (snd.comp fst) snd

theorem primrec_testB : Primrec testB := by
  have hq : Primrec fun z : ℕ × ℕ × ℕ × ℕ × ℕ => z.1 := fst
  have hc : Primrec fun z : ℕ × ℕ × ℕ × ℕ × ℕ => z.2.1 := fst.comp snd
  have hm : Primrec fun z : ℕ × ℕ × ℕ × ℕ × ℕ => z.2.2.1 := fst.comp (snd.comp snd)
  have hc' : Primrec fun z : ℕ × ℕ × ℕ × ℕ × ℕ => z.2.2.2.1 := fst.comp (snd.comp (snd.comp snd))
  have hD : Primrec fun z : ℕ × ℕ × ℕ × ℕ × ℕ => z.2.2.2.2 := snd.comp (snd.comp (snd.comp snd))
  unfold testB
  exact pr_and (pr_and (pr_and (pr_contB hc hm hc' hD) (pr_growB hq hm hD)) (pr_liouB hq hc' hD))
    (pr_countB hq hm hc' hD)

end PR

/-! ### The search and the iteration -/

theorem primrec_candList : Primrec candList := by
  unfold candList
  refine list_flatMap (list_range.comp succ) ?_
  have hD : Primrec fun x : ℕ × ℕ => x.2 := snd
  exact list_map (f := fun x : ℕ × ℕ => List.range (2 ^ x.2)) (list_range.comp (pr_pow (pr_c 2) hD))
    (pair snd (hD.comp fst)).to₂

theorem findAt_eq (q c m B : ℕ) :
    findAt q c m B = (candList B)[(candList B).findIdx fun z => testB (q, c, m, z.1, z.2)]? := by
  unfold findAt
  rw [List.find?_eq_getElem?_findIdx]
  simp only [testB_eq]

/-- `findAt` on a packed argument `((q, c), (m, B))`. -/
theorem primrec_findAt : Primrec fun a : (ℕ × ℕ) × (ℕ × ℕ) => findAt a.1.1 a.1.2 a.2.1 a.2.2 := by
  have hL : Primrec fun a : (ℕ × ℕ) × (ℕ × ℕ) => candList a.2.2 := primrec_candList.comp (snd.comp snd)
  have hp : Primrec₂ fun (a : (ℕ × ℕ) × (ℕ × ℕ)) (z : ℕ × ℕ) => testB (a.1.1, a.1.2, a.2.1, z.1, z.2) :=
    primrec_testB.comp (pair (fst.comp (fst.comp fst)) (pair (snd.comp (fst.comp fst))
      (pair (fst.comp (snd.comp fst)) (pair (fst.comp snd) (snd.comp snd)))))
  exact (list_getElem?.comp hL (list_findIdx hL hp)).of_eq fun a => (findAt_eq _ _ _ _).symm

attribute [local irreducible] testB

/-- `tryLevels` as a recursion on the level. -/
def tryLevelsR (c m B : ℕ) (q : ℕ) : Option ((ℕ × ℕ) × ℕ) :=
  Nat.rec ((findAt 0 c m B).map fun z => (z, 0))
    (fun q acc => Option.casesOn (findAt (q + 1) c m B) acc fun z => some (z, q + 1)) q

theorem tryLevels_eq (c m B q : ℕ) : tryLevels c m B q = tryLevelsR c m B q := by
  induction q with
  | zero => rfl
  | succ q ih =>
      simp only [tryLevels, tryLevelsR] at ih ⊢
      cases h : findAt (q + 1) c m B with
      | none => simp [ih]
      | some z => rfl

attribute [local irreducible] findAt

theorem primrec_tryLevels :
    Primrec fun a : (ℕ × ℕ) × (ℕ × ℕ) => tryLevels a.1.1 a.1.2 a.2.1 a.2.2 := by
  -- packed as `((c, m), (B, q))`
  have hbase : Primrec fun a : (ℕ × ℕ) × (ℕ × ℕ) =>
      (findAt 0 a.1.1 a.1.2 a.2.1).map fun z => (z, 0) :=
    option_map (primrec_findAt.comp (pair (pair (const 0) (fst.comp fst)) (pair (snd.comp fst)
      (fst.comp snd)))) (pair snd (const 0)).to₂
  have hstep : Primrec₂ fun (a : (ℕ × ℕ) × (ℕ × ℕ)) (p : ℕ × Option ((ℕ × ℕ) × ℕ)) =>
      (Option.casesOn (findAt (p.1 + 1) a.1.1 a.1.2 a.2.1) p.2 fun z => some (z, p.1 + 1) :
        Option ((ℕ × ℕ) × ℕ)) := by
    have ho : Primrec fun x : ((ℕ × ℕ) × (ℕ × ℕ)) × (ℕ × Option ((ℕ × ℕ) × ℕ)) =>
        findAt (x.2.1 + 1) x.1.1.1 x.1.1.2 x.1.2.1 :=
      primrec_findAt.comp (pair (pair (succ.comp (fst.comp snd)) (fst.comp (fst.comp fst)))
        (pair (snd.comp (fst.comp fst)) (fst.comp (snd.comp fst))))
    have hacc : Primrec fun x : ((ℕ × ℕ) × (ℕ × ℕ)) × (ℕ × Option ((ℕ × ℕ) × ℕ)) => x.2.2 :=
      snd.comp snd
    have hsome : Primrec₂ fun (x : ((ℕ × ℕ) × (ℕ × ℕ)) × (ℕ × Option ((ℕ × ℕ) × ℕ)))
        (z : ℕ × ℕ) => (some (z, x.2.1 + 1) : Option ((ℕ × ℕ) × ℕ)) :=
      (option_some.comp (pair snd (succ.comp (fst.comp (snd.comp fst))))).to₂
    exact option_casesOn ho hacc hsome
  have h := nat_rec' (snd.comp snd) hbase hstep
  exact h.of_eq fun a => (tryLevels_eq _ _ _ _).symm

theorem primrec_bnd : Primrec₂ bnd := by
  have hp : Primrec fun x : ℕ × ℕ => x.1 := fst
  have hm : Primrec fun x : ℕ × ℕ => x.2 := snd
  show Primrec fun x : ℕ × ℕ => bnd x.1 x.2
  unfold bnd
  exact pr_add (pr_add (pr_add (pr_add (pr_mul (pr_add hp (pr_c 7)) (pr_add (pr_mul (pr_c 2) hm)
    (pr_c 2))) (pr_pow (pr_add hp (pr_c 3)) (pr_c 10))) (pr_mul (pr_add (pr_add (pr_mul (pr_c 3) hm)
    (pr_pow (pr_c 2) (pr_pow hm (pr_c 2)))) (pr_c 2)) (pr_add hm (pr_c 1)))) hm) (pr_c 2051)

attribute [local irreducible] tryLevels

theorem primrec_effStep : Primrec effStep := by
  have hc : Primrec fun st : (ℕ × ℕ) × ℕ => st.1.1 := fst.comp fst
  have hm : Primrec fun st : (ℕ × ℕ) × ℕ => st.1.2 := snd.comp fst
  have hp : Primrec fun st : (ℕ × ℕ) × ℕ => st.2 := snd
  have ht : Primrec fun st : (ℕ × ℕ) × ℕ => tryLevels st.1.1 st.1.2 (bnd st.2 st.1.2) (st.2 + 1) :=
    primrec_tryLevels.comp (pair (pair hc hm) (pair (primrec_bnd.comp hp hm) (succ.comp hp)))
  have hfb : Primrec fun st : (ℕ × ℕ) × ℕ =>
      ((st.1.1 * 2 ^ (12 * st.1.2 + 2048 - st.1.2), 12 * st.1.2 + 2048), 0) :=
    pair (pair (pr_mul hc (pr_pow (pr_c 2) (pr_sub (pr_add (pr_mul (pr_c 12) hm) (pr_c 2048)) hm)))
      (pr_add (pr_mul (pr_c 12) hm) (pr_c 2048))) (pr_c 0)
  refine (option_getD.comp ht hfb).of_eq fun st => ?_
  unfold effStep; rfl

theorem effState_eq_iterate (n : ℕ) : effState n = effStep^[n] ((0, 0), 0) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ← ih]; rfl

theorem primrec_effState : Primrec effState :=
  (nat_iterate Primrec.id (const ((0, 0), 0)) (primrec_effStep.comp snd).to₂).of_eq
    fun n => (effState_eq_iterate n).symm

theorem effPrefix_eq_map (n : ℕ) : effPrefix n =
    (List.range n).map fun i => decide ((ec n / 2 ^ (em n - n)) / 2 ^ (n - 1 - i) % 2 = 1) := by
  unfold effPrefix
  apply List.ext_getElem (by simp)
  intro i h1 h2
  simp

theorem primrec_effPrefix : Primrec effPrefix := by
  have hec : Primrec ec := ((fst.comp fst).comp primrec_effState).of_eq fun n => by unfold ec; rfl
  have hem : Primrec em := ((snd.comp fst).comp primrec_effState).of_eq fun n => by unfold em; rfl
  have hk : Primrec fun n => ec n / 2 ^ (em n - n) :=
    nat_div.comp hec (pr_pow (pr_c 2) (pr_sub hem Primrec.id))
  have hbody : Primrec₂ fun (n i : ℕ) => decide ((ec n / 2 ^ (em n - n)) / 2 ^ (n - 1 - i) % 2 = 1) :=
    Primrec.to₂ (Primrec.eq.decide.comp (nat_mod.comp (nat_div.comp (hk.comp fst)
      (pr_pow (pr_c 2) (pr_sub (pr_sub fst (pr_c 1)) snd))) (pr_c 2)) (pr_c 1))
  exact (list_map list_range hbody).of_eq fun n => (effPrefix_eq_map n).symm

/-- **The binary prefixes of `effX` form a computable function.** -/
theorem computable_effPrefix : Computable effPrefix := primrec_effPrefix.to_comp

theorem computable_binaryNormalityPrefix_effX : Computable (binaryNormalityPrefix effX) := by
  have h : binaryNormalityPrefix effX = effPrefix := funext binaryNormalityPrefix_effX
  rw [h]; exact computable_effPrefix

/-- **T22 modulo the TM2 bridge.** -/
theorem t22_of_bridge
    (hbridge : ∀ f : ℕ → List Bool, Computable f →
      Nonempty (Turing.TM2Computable (fun n : ℕ => List.replicate n true)
        (id : List Bool → List Bool) f)) :
    ∃ x : ℝ, isAbsolutelyNormal x ∧ Liouville x ∧ hasComputableBinaryPrefixes x :=
  t22_of_computable_bridge hbridge computable_effPrefix

end Normality
