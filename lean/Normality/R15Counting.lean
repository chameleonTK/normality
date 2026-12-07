module

public import Normality.SchmidtStages
public import Normality.EffectiveNormality

@[expose] public section

/-!
# Counting blocks with large simple discrepancy (R15 §2, second-moment form)

For words `w : Fin k → Fin b`, the occurrence count of a digit has mean `k/b` and the
exact second moment `∑_w (b·occ_d w - k)^2 = k (b-1) b^k`. Chebyshev's inequality then bounds
the number of words with simple discrepancy above `1/E` by `E^2 b^k / k`.
This replaces R15 Lemma 2.5 (an exponential tail bound) by a polynomial one; Lemma 2.6's role
is played by `card_bad_le`.
-/

namespace Normality.R15

open Finset

attribute [local instance] Classical.propDecidable

variable {b k : ℕ}

/-- Number of positions of `w` carrying the digit `d`. -/
def occ (d : Fin b) (w : Fin k → Fin b) : ℕ := (univ.filter fun i => w i = d).card

theorem card_fix_eq (i : Fin k) (d d' : Fin b) :
    (univ.filter fun w : Fin k → Fin b => w i = d).card =
      (univ.filter fun w : Fin k → Fin b => w i = d').card := by
  refine card_nbij' (fun w => Equiv.swap d d' ∘ w) (fun w => Equiv.swap d d' ∘ w) ?_ ?_ ?_ ?_
  · intro w hw; simp only [coe_filter, Set.mem_ofPred_eq, mem_univ, true_and] at hw ⊢
    simp [hw]
  · intro w hw; simp only [coe_filter, Set.mem_ofPred_eq, mem_univ, true_and] at hw ⊢
    simp [hw]
  · intro w _; funext j; simp
  · intro w _; funext j; simp

theorem card_fix (hb : 0 < b) (i : Fin k) (d : Fin b) :
    b * (univ.filter fun w : Fin k → Fin b => w i = d).card = b ^ k := by
  have hsum : ∑ e : Fin b, (univ.filter fun w : Fin k → Fin b => w i = e).card = b ^ k := by
    rw [← card_eq_sum_card_fiberwise (f := fun w : Fin k → Fin b => w i) (fun _ _ => mem_univ _)]
    simp [Fintype.card_fun]
  rw [← hsum, Finset.sum_congr rfl fun e _ => card_fix_eq i e d, sum_const, card_univ,
    Fintype.card_fin, smul_eq_mul]

theorem card_fix2_eq {i j : Fin k} (hij : i ≠ j) (d e e' : Fin b) :
    (univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = e).card =
      (univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = e').card := by
  let σ : (Fin k → Fin b) → (Fin k → Fin b) := fun w => Function.update w j (Equiv.swap e e' (w j))
  have hσσ : ∀ w, σ (σ w) = w := by
    intro w; funext x
    by_cases hx : x = j
    · subst hx; simp [σ]
    · simp [σ, Function.update_of_ne hx]
  have hσi : ∀ w, σ w i = w i := fun w => by simp [σ, Function.update_of_ne hij]
  have hσj : ∀ w, σ w j = Equiv.swap e e' (w j) := fun w => by simp [σ]
  refine card_nbij' σ σ ?_ ?_ (fun w _ => hσσ w) (fun w _ => hσσ w)
  · intro w hw; simp only [coe_filter, Set.mem_ofPred_eq, mem_univ, true_and] at hw ⊢
    rw [hσi, hσj, hw.2]; simp [hw.1]
  · intro w hw; simp only [coe_filter, Set.mem_ofPred_eq, mem_univ, true_and] at hw ⊢
    rw [hσi, hσj, hw.2]; simp [hw.1]

theorem card_fix2 (hb : 0 < b) {i j : Fin k} (hij : i ≠ j) (d : Fin b) :
    b * b * (univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = d).card = b ^ k := by
  have hsum : ∑ e : Fin b, (univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = e).card =
      (univ.filter fun w : Fin k → Fin b => w i = d).card := by
    rw [card_eq_sum_card_fiberwise (f := fun w : Fin k → Fin b => w j)
      (s := univ.filter fun w : Fin k → Fin b => w i = d) (t := univ) (fun _ _ => mem_univ _)]
    refine sum_congr rfl fun e _ => ?_
    congr 1; ext w; simp
  rw [Finset.sum_congr rfl fun e _ => card_fix2_eq hij d e d, sum_const, card_univ,
    Fintype.card_fin, smul_eq_mul] at hsum
  rw [mul_assoc, hsum, card_fix hb]

theorem sum_occ (hb : 0 < b) (d : Fin b) :
    (b : ℝ) * ∑ w : Fin k → Fin b, (occ d w : ℝ) = k * b ^ k := by
  have : ∑ w : Fin k → Fin b, (occ d w : ℝ) =
      ∑ i : Fin k, ((univ.filter fun w : Fin k → Fin b => w i = d).card : ℝ) := by
    simp only [occ, card_filter, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
    exact sum_comm
  rw [this, mul_sum]
  have h : ∀ i : Fin k, (b : ℝ) * ((univ.filter fun w : Fin k → Fin b => w i = d).card : ℝ) =
      (b : ℝ) ^ k := fun i => by exact_mod_cast card_fix hb i d
  rw [sum_congr rfl fun i _ => h i, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]

theorem sum_occ_sq (hb : 0 < b) (d : Fin b) :
    (b : ℝ) ^ 2 * ∑ w : Fin k → Fin b, (occ d w : ℝ) ^ 2 =
      b * k * b ^ k + k * (k - 1) * b ^ k := by
  have hexp : ∀ w : Fin k → Fin b, (occ d w : ℝ) ^ 2 =
      ∑ i : Fin k, ∑ j : Fin k, (if w i = d ∧ w j = d then (1 : ℝ) else 0) := by
    intro w
    simp only [occ, card_filter, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero, sq,
      sum_mul_sum]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    split_ifs <;> simp_all
  have hswap : ∑ w : Fin k → Fin b, (occ d w : ℝ) ^ 2 =
      ∑ i : Fin k, ∑ j : Fin k,
        ((univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = d).card : ℝ) := by
    simp only [hexp, card_filter, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_comm
  rw [hswap, mul_sum]
  have hterm : ∀ i : Fin k, (b : ℝ) ^ 2 * ∑ j : Fin k,
      ((univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = d).card : ℝ) =
      b * b ^ k + (k - 1) * b ^ k := by
    intro i
    rw [← add_sum_erase _ _ (mem_univ i), mul_add]
    have h1 : (univ.filter fun w : Fin k → Fin b => w i = d ∧ w i = d) =
        univ.filter fun w : Fin k → Fin b => w i = d := by ext w; simp
    rw [h1]
    have h2 : (b : ℝ) ^ 2 * ((univ.filter fun w : Fin k → Fin b => w i = d).card : ℝ) =
        b * b ^ k := by
      rw [sq, mul_assoc]; congr 1; exact_mod_cast card_fix hb i d
    have h3 : ∀ j ∈ univ.erase i, (b : ℝ) ^ 2 *
        ((univ.filter fun w : Fin k → Fin b => w i = d ∧ w j = d).card : ℝ) = b ^ k := by
      intro j hj
      have := card_fix2 hb (Ne.symm (ne_of_mem_erase hj)) d
      rw [sq]; exact_mod_cast this
    rw [h2, mul_sum, sum_congr rfl h3, sum_const, card_erase_of_mem (mem_univ i), card_univ,
      Fintype.card_fin, nsmul_eq_mul]
    rcases Nat.eq_zero_or_pos k with hk | hk
    · subst hk; exact (Fin.elim0 i)
    · push_cast [Nat.cast_sub hk]; ring
  rw [sum_congr rfl fun i _ => hterm i, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-- **Exact second moment.** -/
theorem sum_sq_dev (hb : 0 < b) (d : Fin b) :
    ∑ w : Fin k → Fin b, ((b : ℝ) * occ d w - k) ^ 2 = k * (b - 1) * b ^ k := by
  have h1 := sum_occ (k := k) hb d
  have h2 := sum_occ_sq (k := k) hb d
  have hw : ∀ w : Fin k → Fin b, ((b : ℝ) * occ d w - k) ^ 2 =
      (b : ℝ) ^ 2 * (occ d w : ℝ) ^ 2 - 2 * k * ((b : ℝ) * occ d w) + (k : ℝ) ^ 2 := fun w => by ring
  rw [sum_congr rfl fun w _ => hw w, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum,
    ← mul_sum, h1, h2, sum_const, card_univ, nsmul_eq_mul, Fintype.card_fun, Fintype.card_fin,
    Fintype.card_fin]
  push_cast
  ring

/-- A word is bad for tolerance `1/E` if some digit has `E·|b·occ - k| > b·k`. -/
def Bad (E : ℕ) (w : Fin k → Fin b) : Prop :=
  ∃ d : Fin b, ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|

/-- **Chebyshev count of bad words.** -/
theorem card_bad_le (hb : 0 < b) (hk : 0 < k) (E : ℕ) :
    ((univ.filter fun w : Fin k → Fin b => Bad E w).card : ℝ) ≤ (E : ℝ) ^ 2 * b ^ k / k := by
  classical
  have hbad : (univ.filter fun w : Fin k → Fin b => Bad E w) ⊆
      univ.biUnion fun d : Fin b => univ.filter fun w : Fin k → Fin b =>
        ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k| := by
    intro w hw
    obtain ⟨d, hd⟩ := (Finset.mem_filter.mp hw).2
    exact Finset.mem_biUnion.mpr ⟨d, mem_univ _, Finset.mem_filter.mpr ⟨mem_univ _, hd⟩⟩
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have hper : ∀ d : Fin b, ((univ.filter fun w : Fin k → Fin b =>
      ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|).card : ℝ) * ((b : ℝ) * k) ^ 2 ≤
      (E : ℝ) ^ 2 * (k * (b - 1) * b ^ k) := by
    intro d
    rw [← sum_sq_dev hb d, mul_sum]
    calc ((univ.filter fun w : Fin k → Fin b =>
          ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|).card : ℝ) * ((b : ℝ) * k) ^ 2
        = ∑ w ∈ univ.filter (fun w : Fin k → Fin b =>
            ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|), ((b : ℝ) * k) ^ 2 := by
          rw [sum_const, nsmul_eq_mul]
      _ ≤ ∑ w ∈ univ.filter (fun w : Fin k → Fin b =>
            ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|),
              (E : ℝ) ^ 2 * ((b : ℝ) * occ d w - k) ^ 2 := by
          refine sum_le_sum fun w hw => ?_
          simp only [mem_filter, mem_univ, true_and] at hw
          push_cast at hw
          have h0 : (0 : ℝ) ≤ (b : ℝ) * k := by positivity
          have := mul_self_le_mul_self h0 hw.le
          rw [← sq_abs ((b : ℝ) * occ d w - k)]
          nlinarith [abs_nonneg ((b : ℝ) * occ d w - k)]
      _ ≤ ∑ w : Fin k → Fin b, (E : ℝ) ^ 2 * ((b : ℝ) * occ d w - k) ^ 2 :=
          sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun _ _ _ => by positivity
  have hper' : ∀ d : Fin b, ((univ.filter fun w : Fin k → Fin b =>
      ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|).card : ℝ) ≤
      (E : ℝ) ^ 2 * b ^ k / (b * k) := by
    intro d
    have h := hper d
    have hpos : (0 : ℝ) < ((b : ℝ) * k) ^ 2 := by positivity
    rw [le_div_iff₀ (by positivity)]
    have hb1 : (b : ℝ) - 1 ≤ b := by linarith
    have h4 : (E : ℝ) ^ 2 * (k * (b - 1) * b ^ k) ≤ (E : ℝ) ^ 2 * b ^ k * (b * k) := by
      have : 0 ≤ (E : ℝ) ^ 2 * k * b ^ k := by positivity
      nlinarith
    have h5 : ((univ.filter fun w : Fin k → Fin b =>
        ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|).card : ℝ) * ((b : ℝ) * k) * ((b : ℝ) * k) ≤
        (E : ℝ) ^ 2 * b ^ k * ((b : ℝ) * k) := by nlinarith
    exact le_of_mul_le_mul_right h5 (by positivity)
  calc ((univ.filter fun w : Fin k → Fin b => Bad E w).card : ℝ)
      ≤ ((univ.biUnion fun d : Fin b => univ.filter fun w : Fin k → Fin b =>
          ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|).card : ℝ) := by
        exact_mod_cast card_le_card hbad
    _ ≤ ∑ d : Fin b, ((univ.filter fun w : Fin k → Fin b =>
          ((b * k : ℕ) : ℝ) < E * |(b : ℝ) * occ d w - k|).card : ℝ) := by
        exact_mod_cast card_biUnion_le
    _ ≤ ∑ _d : Fin b, (E : ℝ) ^ 2 * b ^ k / (b * k) := sum_le_sum fun d _ => hper' d
    _ = (E : ℝ) ^ 2 * b ^ k / k := by
        rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; field_simp

end Normality.R15
