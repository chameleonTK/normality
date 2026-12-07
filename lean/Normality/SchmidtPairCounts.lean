module

public import Normality.SchmidtDigitAverages
public import Normality.SchmidtPrimePowers

@[expose] public section

namespace Normality

open Finset Filter

/-- The digit indices whose two-digit blocks are neither all zero nor
all maximal, in a finite string over the squared radix. -/
def schmidtGoodPairCount {q m : ℕ} (x : Fin m → Fin q) : ℕ :=
  ((univ : Finset (Fin m)).filter (fun i => (x i).val ≠ 0 ∧ (x i).val ≠ q-1)).card

private theorem schmidtPairWeight_sum {q : ℕ} (hq : 2 ≤ q) (t : ℝ) :
    (∑ j : Fin q, if j.val ≠ 0 ∧ j.val ≠ q-1 then t else 1) = 2+(q-2 : ℕ)*t := by
  let z : Fin q := ⟨0, by omega⟩
  let e : Fin q := ⟨q-1, by omega⟩
  have hze : z ≠ e := by
    intro he
    have hv := congrArg Fin.val he
    dsimp [z, e] at hv
    omega
  have h_filter : ((univ : Finset (Fin q)).filter
      (fun j => ¬(j.val ≠ 0 ∧ j.val ≠ q-1))) = {z, e} := by
    ext j
    have h₁ : j = z ↔ j.val = 0 := Fin.ext_iff
    have h₂ : j = e ↔ j.val = q-1 := Fin.ext_iff
    simp [h₁, h₂]
    tauto
  have hc : (((univ : Finset (Fin q)).filter
      (fun j => j.val ≠ 0 ∧ j.val ≠ q-1)).card) = q-2 := by
    have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin q)))
      (p := fun j => j.val ≠ 0 ∧ j.val ≠ q-1)
    rw [h_filter, card_insert_of_notMem (by simpa using hze), card_singleton, card_univ,
      Fintype.card_fin] at h
    omega
  rw [sum_ite, sum_const, sum_const, h_filter, hc, card_insert_of_notMem (by simpa using hze),
    card_singleton]
  norm_num [nsmul_eq_mul, add_comm]

/-- A generating-function bound for the number of strings with few
good disjoint pairs. Every pair occupies one digit of the squared radix. -/
theorem schmidtFewGoodPairs_card_le {q m k : ℕ} (hq : 2 ≤ q) {t : ℝ}
    (ht : 0 < t) (ht₁ : t ≤ 1) :
    (((univ : Finset (Fin m → Fin q)).filter
      (fun x => schmidtGoodPairCount x ≤ k)).card : ℝ) ≤
      (2+(q-2 : ℕ)*t)^m/t^k := by
  classical
  let G := (univ : Finset (Fin m → Fin q)).filter (fun x => schmidtGoodPairCount x ≤ k)
  have htK : 0 < t^k := pow_pos ht _
  have hprod (x : Fin m → Fin q) :
      (∏ j : Fin m, if (x j).val ≠ 0 ∧ (x j).val ≠ q-1 then t else 1) =
        t^(schmidtGoodPairCount x) := by
    unfold schmidtGoodPairCount
    rw [prod_ite, prod_const]
    simp
  apply (le_div_iff₀ htK).2
  calc
    (G.card : ℝ)*t^k = ∑ _ ∈ G, t^k := by simp [nsmul_eq_mul]
    _ ≤ ∑ x ∈ G, t^(schmidtGoodPairCount x) := by
      apply sum_le_sum
      intro x hx
      have h := (mem_filter.mp hx).2
      rw [← Nat.add_sub_of_le h, pow_add]
      exact mul_le_of_le_one_right (pow_nonneg ht.le _) (pow_le_one₀ ht.le ht₁)
    _ ≤ ∑ x : Fin m → Fin q, t^(schmidtGoodPairCount x) :=
      sum_le_sum_of_subset_of_nonneg (subset_univ _) (by intros; positivity)
    _ = _ := by
      simp_rw [← hprod]
      rw [← Fintype.prod_sum (fun (_ : Fin m) (j : Fin q) =>
        if j.val ≠ 0 ∧ j.val ≠ q-1 then t else 1)]
      simp only [schmidtPairWeight_sum hq, prod_const, card_univ, Fintype.card_fin]

private theorem eq_of_radix_columns_eq {b : ℕ} (hb : 0 < b) (m : ℕ) {n n' : ℕ}
    (hn : n < b^m) (hn' : n' < b^m)
    (h : ∀ j < m, (n/b^j)%b = (n'/b^j)%b) : n = n' := by
  induction m generalizing n n' with
  | zero => simp at hn hn'; omega
  | succ m ih =>
    have hd : n/b = n'/b := by
      apply ih
      · exact (Nat.div_lt_iff_lt_mul hb).mpr (by simpa only [pow_succ] using hn)
      · exact (Nat.div_lt_iff_lt_mul hb).mpr (by simpa only [pow_succ] using hn')
      · intro j hj
        simp only [Nat.div_div_eq_div_mul, ← pow_succ']
        exact h (j+1) (by omega)
    have hm : n%b = n'%b := by simpa using h 0 (Nat.succ_pos _)
    exact Nat.ext_div_mod hd hm

/-- The exceptional word count also bounds integers in a radix range
through their disjoint adjacent digit pairs. -/
theorem schmidtFewGoodPairs_radix_card_le {b m k : ℕ} (hb : 2 ≤ b) {t : ℝ}
    (ht : 0 < t) (ht₁ : t ≤ 1) :
    (((range (b^(2*m))).filter (fun n =>
      ((univ : Finset (Fin m)).filter (fun j =>
        (n/b^(2*j.val))%b^2 ≠ 0 ∧ (n/b^(2*j.val))%b^2 ≠ b^2-1)).card ≤ k)).card : ℝ) ≤
      (2+(b^2-2 : ℕ)*t)^m/t^k := by
  let q := b^2
  have hq : 2 ≤ q := by dsimp [q]; nlinarith
  let f (n : ℕ) (j : Fin m) : Fin q :=
    ⟨(n/q^j.val)%q, Nat.mod_lt _ (by omega)⟩
  refine le_trans ?_ (schmidtFewGoodPairs_card_le (m := m) (k := k) hq ht ht₁)
  apply Nat.cast_le.mpr
  apply card_le_card_of_injOn f
  · intro n hn
    have hn' := (mem_filter.mp hn).2
    apply mem_filter.mpr
    refine ⟨mem_univ _, ?_⟩
    simpa only [schmidtGoodPairCount, f, q, ← pow_mul] using hn'
  · intro n hn n' hn' he
    have hn₁ := mem_range.mp (mem_filter.mp hn).1
    have hn₂ := mem_range.mp (mem_filter.mp hn').1
    rw [pow_mul] at hn₁ hn₂
    apply eq_of_radix_columns_eq (b := q) (by omega) m hn₁ hn₂
    intro j hj
    exact congrArg (fun g : Fin m → Fin q => (g ⟨j, hj⟩).val) he

/-- Split a finite exponential-product sum into exceptional indices
and those with sufficiently many contracting factors. -/
theorem schmidt_sum_le_exceptional_add_decay {ι : Type*} (S : Finset ι)
    (g : ι → ℕ) (f : ι → ℝ) {ρ : ℝ} (hρ₀ : 0 < ρ) (hρ₁ : ρ < 1)
    (k : ℕ) (h₁ : ∀ i ∈ S, f i ≤ 1) (h₂ : ∀ i ∈ S, f i ≤ ρ^(g i)) :
    (∑ i ∈ S, f i) ≤ (((S.filter (fun i => g i < k)).card : ℕ) : ℝ) +
      (S.card : ℝ)*ρ^k := by
  let bad := S.filter (fun i => g i < k)
  let good := S.filter (fun i => ¬g i < k)
  have hb : (∑ i ∈ bad, f i) ≤ (bad.card : ℝ) := by
    calc
      _ ≤ ∑ _ ∈ bad, (1 : ℝ) := sum_le_sum (fun i hi => h₁ i (mem_filter.mp hi).1)
      _ = _ := by simp
  have hg : (∑ i ∈ good, f i) ≤ (S.card : ℝ)*ρ^k := by
    calc
      _ ≤ ∑ _ ∈ good, ρ^k := by
        apply sum_le_sum
        intro i hi
        exact (h₂ i (mem_filter.mp hi).1).trans
          ((pow_le_pow_iff_right_of_lt_one₀ hρ₀ hρ₁).mpr (le_of_not_gt (mem_filter.mp hi).2))
      _ = (good.card : ℝ)*ρ^k := by simp [nsmul_eq_mul]
      _ ≤ (S.card : ℝ)*ρ^k := mul_le_mul_of_nonneg_right
        (by exact_mod_cast (show good.card ≤ S.card from card_filter_le _ _)) (by positivity)
  rw [← sum_filter_add_sum_filter_not S (fun i => g i < k) f]
  exact add_le_add hb hg

/-- The radix-fiber estimate applies to every exceptional residue,
so a progression has few indices with too few good disjoint pairs. -/
theorem schmidt_progression_fewPairs_le {p a c b l m k : ℕ}
    (hp : p.Prime) (hb : 2 ≤ b) (hpb : p ∣ b) (hac : c < a)
    (hc : schmidtPrimeModulus p ∣ a-c) (ha : ¬p ∣ a) (hcv : ¬p ∣ c) (hl : l ≠ 0)
    (u : ℕ → ℕ) (S : Finset ℕ) (hS : S ⊆ range (b^(2*m)))
    (hu : ∀ i ∈ S, u i*c^i = l*a^i) {t : ℝ} (ht : 0 < t) (ht₁ : t ≤ 1) :
    let Q := b^(2*m)
    let goodPairs (n : ℕ) := ((univ : Finset (Fin m)).filter (fun j =>
        (n/b^(2*j.val))%b^2 ≠ 0 ∧ (n/b^(2*j.val))%b^2 ≠ b^2-1)).card
    (((S.filter (fun i => goodPairs (u i%Q) ≤ k)).card : ℕ) : ℝ) ≤
      (((b/p)^(2*m)*p^(padicValNat p l+padicValNat p (a-c)) : ℕ) : ℝ) *
        ((2+(b^2-2 : ℕ)*t)^m/t^k) := by
  let Q := b^(2*m)
  have hQ : 0 < Q := pow_pos (by omega) _
  let goodPairs (n : ℕ) := ((univ : Finset (Fin m)).filter (fun j =>
      (n/b^(2*j.val))%b^2 ≠ 0 ∧ (n/b^(2*j.val))%b^2 ≠ b^2-1)).card
  let U := (range Q).filter (fun n => goodPairs n ≤ k)
  let V := S.filter (fun i => goodPairs (u i%Q) ≤ k)
  let B := (b/p)^(2*m)*p^(padicValNat p l+padicValNat p (a-c))
  have hm : (V : Set ℕ).MapsTo (fun i => u i%Q) (U : Set ℕ) := by
    intro i hi
    exact mem_coe.mpr (mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ hQ),
      (mem_filter.mp (mem_coe.mp hi)).2⟩)
  have hcard : V.card ≤ U.card*B := by
    rw [card_eq_sum_card_fiberwise hm]
    calc
      _ ≤ ∑ _ ∈ U, B := by
        apply sum_le_sum
        intro z _
        apply schmidt_radix_fiber_card_le hp hpb hac hc ha hcv hl u _
        · intro i hi
          exact hS (mem_filter.mp (mem_filter.mp hi).1).1
        · intro i hi
          exact hu i (mem_filter.mp (mem_filter.mp hi).1).1
        · intro i hi j hj
          exact ((mem_filter.mp hi).2).trans (mem_filter.mp hj).2.symm
      _ = _ := by simp
  have hU : (U.card : ℝ) ≤ (2+(b^2-2 : ℕ)*t)^m/t^k := schmidtFewGoodPairs_radix_card_le hb ht ht₁
  change (V.card : ℝ) ≤ (B : ℝ)*_
  exact (show (V.card : ℝ) ≤ (B : ℝ)*U.card by
    rw [mul_comm]
    exact_mod_cast hcard).trans (mul_le_mul_of_nonneg_left hU (Nat.cast_nonneg _))

/-- A positive fraction of the pair positions can be allowed to be
good while retaining a bound with exponential base strictly below four. -/
theorem schmidtFewGoodPairs_exp_card_le {b : ℕ} (hb : 2 ≤ b) :
    ∃ J : ℕ, 0 < J ∧ ∀ m : ℕ,
      (((range (b^(2*m))).filter (fun n =>
        ((univ : Finset (Fin m)).filter (fun j =>
          (n/b^(2*j.val))%b^2 ≠ 0 ∧ (n/b^(2*j.val))%b^2 ≠ b^2-1)).card ≤ m/J)).card : ℝ) ≤
      (15/4 : ℝ)^m := by
  let q := b^2
  have hq : 2 ≤ q := by dsimp [q]; nlinarith
  have hqR : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hq₂ : (2 : ℝ) ≤ q := by exact_mod_cast hq
  obtain ⟨J₀, hJ₀⟩ := ((tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 5/4)).eventually
    (eventually_gt_atTop (q : ℝ))).exists
  let J := J₀+1
  have hJ : (q : ℝ) ≤ (5/4 : ℝ)^J :=
    hJ₀.le.trans (pow_le_pow_right₀ (by norm_num) (Nat.le_succ _))
  refine ⟨J, by dsimp [J]; omega, ?_⟩
  intro m
  have h := schmidtFewGoodPairs_radix_card_le (m := m) (k := m/J) hb
    (inv_pos.mpr hqR) (inv_le_one_of_one_le₀ (by linarith : 1 ≤ (q : ℝ)))
  refine h.trans ?_
  change (2 + (↑(q-2 : ℕ) : ℝ)*(q : ℝ)⁻¹)^m / ((q : ℝ)⁻¹)^(m/J) ≤ _
  have hbase : 2 + (↑(q-2 : ℕ) : ℝ)*(q : ℝ)⁻¹ ≤ 3 := by
    rw [Nat.cast_sub hq, Nat.cast_ofNat]
    have hh : ((q : ℝ)-2)*(q : ℝ)⁻¹ ≤ 1 := by
      rw [← div_eq_mul_inv, div_le_one hqR]
      linarith
    linarith
  have hpow : (q : ℝ)^(m/J) ≤ (5/4 : ℝ)^m := by
    calc
      _ ≤ ((5/4 : ℝ)^J)^(m/J) := pow_le_pow_left₀ hqR.le hJ _
      _ = (5/4 : ℝ)^((m/J)*J) := by rw [← pow_mul, Nat.mul_comm]
      _ ≤ _ := pow_le_pow_right₀ (by norm_num) (Nat.div_mul_le_self _ _)
  rw [inv_pow, div_inv_eq_mul, show (15/4 : ℝ) = 3*(5/4) by norm_num, mul_pow]
  exact mul_le_mul (pow_le_pow_left₀ (by positivity) hbase _) hpow (by positivity) (by positivity)

end Normality
