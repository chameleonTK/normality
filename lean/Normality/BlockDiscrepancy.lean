module

public import Mathlib

@[expose] public section

/-!
# Simple discrepancy of finite digit blocks (shared by T15 and T22)

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

R15 (Becher–Heiber–Slaman 2013) controls simple normality through the simple discrepancy
`D(u, b) = maxₐ |occ(u, d)/|u| - 1/b|` of finite blocks (Definition 2.3). This file uses the
multiplied-out, non-strict form `|occ(u, d) - |u|/b| ≤ ε |u|`, which is meaningful for the
empty block. It proves:

* `SmallDiscrepancy.append`: concatenation preserves a discrepancy bound (the observation
  before R15 Corollary 3.2; a digit-count analogue of R17 Lemma 13, which concerns interval
  discrepancy of real sequences);
* `SmallDiscrepancy.append_take`: R15 Lemma 3.1, every intermediate prefix of `x ++ u` has
  bound `2ε` when `|u| ≤ ε |x|`;
* `SmallDiscrepancy.prepend`: R15 Lemma 3.3;
* `SmallDiscrepancy.flatten_take`: R15 Corollary 3.2 for any finite list of appended blocks.
-/

namespace Normality

/-- `u` has simple discrepancy at most `ε` in base `b` (multiplied-out, non-strict form). -/
def SmallDiscrepancy {b : ℕ} (ε : ℝ) (u : List (Fin b)) : Prop :=
  ∀ d : Fin b, |(u.count d : ℝ) - (u.length : ℝ) / b| ≤ ε * u.length

theorem SmallDiscrepancy.mono {b : ℕ} {ε ε' : ℝ} {u : List (Fin b)}
    (hu : SmallDiscrepancy ε u) (h : ε ≤ ε') : SmallDiscrepancy ε' u :=
  fun d => (hu d).trans (mul_le_mul_of_nonneg_right h (Nat.cast_nonneg _))

/-- Every digit count deviates from `|u|/b` by at most `|u|`. -/
theorem abs_count_sub_length_div_le {b : ℕ} (u : List (Fin b)) (d : Fin b) :
    |(u.count d : ℝ) - (u.length : ℝ) / b| ≤ u.length := by
  have hc : (u.count d : ℝ) ≤ u.length := by exact_mod_cast List.count_le_length (a := d) (l := u)
  have hc0 : (0 : ℝ) ≤ u.count d := Nat.cast_nonneg _
  have hq0 : (0 : ℝ) ≤ (u.length : ℝ) / b := by positivity
  have hq : (u.length : ℝ) / b ≤ u.length := by
    rcases Nat.eq_zero_or_pos b with hb | hb
    · subst hb
      simp
    · exact div_le_self (Nat.cast_nonneg _) (Nat.one_le_cast.mpr hb)
  rw [abs_le]
  constructor <;> linarith

private theorem count_sub_append {b : ℕ} (u v : List (Fin b)) (d : Fin b) :
    ((u ++ v).count d : ℝ) - ((u ++ v).length : ℝ) / b =
      ((u.count d : ℝ) - (u.length : ℝ) / b) + ((v.count d : ℝ) - (v.length : ℝ) / b) := by
  rw [List.count_append, List.length_append]
  push_cast
  ring

/-- Concatenating two blocks with discrepancy at most `ε` keeps discrepancy at most `ε`. -/
theorem SmallDiscrepancy.append {b : ℕ} {ε : ℝ} {u v : List (Fin b)}
    (hu : SmallDiscrepancy ε u) (hv : SmallDiscrepancy ε v) :
    SmallDiscrepancy ε (u ++ v) := by
  intro d
  rw [count_sub_append, List.length_append, Nat.cast_add, mul_add]
  exact (abs_add_le _ _).trans (add_le_add (hu d) (hv d))

/-- **R15 Lemma 3.1.** If `x` has discrepancy at most `ε` and `|u| ≤ ε |x|`, then every
prefix `x ++ u.take ℓ` has discrepancy at most `2ε`. -/
theorem SmallDiscrepancy.append_take {b : ℕ} {ε : ℝ} (hε : 0 ≤ ε) {x u : List (Fin b)}
    (hx : SmallDiscrepancy ε x) (hu : (u.length : ℝ) ≤ ε * x.length) {ℓ : ℕ}
    (hℓ : ℓ ≤ u.length) :
    SmallDiscrepancy (2 * ε) (x ++ u.take ℓ) := by
  intro d
  have hvlen : (u.take ℓ).length = ℓ := by
    rw [List.length_take]
    exact Nat.min_eq_left hℓ
  have hvle : ((u.take ℓ).length : ℝ) ≤ ε * x.length := by
    rw [hvlen]
    exact le_trans (by exact_mod_cast hℓ) hu
  rw [count_sub_append, List.length_append, Nat.cast_add]
  have h1 := hx d
  have h2 := (abs_count_sub_length_div_le (u.take ℓ) d).trans hvle
  have hv0 : (0 : ℝ) ≤ (u.take ℓ).length := Nat.cast_nonneg _
  calc _ ≤ ε * x.length + ε * x.length := (abs_add_le _ _).trans (add_le_add h1 h2)
    _ ≤ 2 * ε * ((x.length : ℝ) + (u.take ℓ).length) := by
      nlinarith [mul_nonneg hε hv0]

/-- **R15 Lemma 3.3.** If `u` has discrepancy at most `ε` and `|x| ≤ ε |u|`, then `x ++ u`
has discrepancy at most `2ε`. -/
theorem SmallDiscrepancy.prepend {b : ℕ} {ε : ℝ} (hε : 0 ≤ ε) {x u : List (Fin b)}
    (hu : SmallDiscrepancy ε u) (hx : (x.length : ℝ) ≤ ε * u.length) :
    SmallDiscrepancy (2 * ε) (x ++ u) := by
  intro d
  rw [count_sub_append, List.length_append, Nat.cast_add]
  have h1 := (abs_count_sub_length_div_le x d).trans hx
  have h2 := hu d
  have hx0 : (0 : ℝ) ≤ x.length := Nat.cast_nonneg _
  calc _ ≤ ε * u.length + ε * u.length := (abs_add_le _ _).trans (add_le_add h1 h2)
    _ ≤ 2 * ε * ((x.length : ℝ) + u.length) := by
      nlinarith [mul_nonneg hε hx0]

/-- Blocks appended to `x`, each with discrepancy at most `ε` and each no longer than `ε`
times everything before it (the hypotheses of R15 Corollary 3.2). -/
def GoodExtension {b : ℕ} (ε : ℝ) : List (Fin b) → List (List (Fin b)) → Prop
  | _, [] => True
  | x, u :: rest =>
      SmallDiscrepancy ε u ∧ (u.length : ℝ) ≤ ε * x.length ∧ GoodExtension ε (x ++ u) rest

/-- **R15 Corollary 3.2.** Under `GoodExtension`, every prefix of `x ++ blocks.flatten`
extending `x` has discrepancy at most `2ε`. -/
theorem SmallDiscrepancy.flatten_take {b : ℕ} {ε : ℝ} (hε : 0 ≤ ε) :
    ∀ (blocks : List (List (Fin b))) (x : List (Fin b)), SmallDiscrepancy ε x →
      GoodExtension ε x blocks → ∀ ℓ ≤ blocks.flatten.length,
        SmallDiscrepancy (2 * ε) (x ++ blocks.flatten.take ℓ)
  | [], x, hx, _, ℓ, hℓ => by
      simp only [List.flatten_nil, List.length_nil, Nat.le_zero] at hℓ
      subst hℓ
      simp only [List.flatten_nil, List.take_nil, List.append_nil]
      exact hx.mono (by linarith)
  | u :: rest, x, hx, hgood, ℓ, hℓ => by
      simp only [GoodExtension] at hgood
      obtain ⟨hu, hlen, hrest⟩ := hgood
      rw [List.flatten_cons, List.take_append]
      by_cases h : ℓ ≤ u.length
      · rw [Nat.sub_eq_zero_of_le h, List.take_zero, List.append_nil]
        exact SmallDiscrepancy.append_take hε hx hlen h
      · push_neg at h
        rw [List.take_of_length_le h.le, ← List.append_assoc]
        refine SmallDiscrepancy.flatten_take hε rest (x ++ u) (hx.append hu) hrest _ ?_
        rw [List.flatten_cons, List.length_append] at hℓ
        omega

end Normality
