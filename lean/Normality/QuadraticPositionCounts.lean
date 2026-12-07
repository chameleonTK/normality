module

public import Normality.QuadraticNumeralCounts
public import Normality.QuadraticFrequencyBounds
public import Normality.QuadraticInverseCells

@[expose] public section

namespace Normality

open Finset

theorem quadratic_from_threshold_exists (δ T : ℕ) :
    ∃ n : ℕ, 1 ≤ n ∧ T ≤ n^2+δ*n := by
  refine ⟨T+1, by omega, ?_⟩
  nlinarith

/-- The first positive index whose quadratic output reaches a threshold. -/
def quadraticPositionStart (δ T : ℕ) : ℕ :=
  Nat.find (quadratic_from_threshold_exists δ T)

theorem quadraticPositionStart_spec (δ T : ℕ) :
    1 ≤ quadraticPositionStart δ T ∧
      T ≤ (quadraticPositionStart δ T)^2 + δ*quadraticPositionStart δ T :=
  Nat.find_spec (quadratic_from_threshold_exists δ T)

theorem quadraticPositionStart_le_iff (δ T n : ℕ) :
    quadraticPositionStart δ T ≤ n ↔ 1 ≤ n ∧ T ≤ n^2+δ*n := by
  constructor
  · intro h
    obtain ⟨h₁, h₂⟩ := quadraticPositionStart_spec δ T
    exact ⟨h₁.trans h, h₂.trans (Nat.add_le_add (Nat.pow_le_pow_left h 2)
      (Nat.mul_le_mul_left δ h))⟩
  · exact Nat.find_min' (quadratic_from_threshold_exists δ T)

/-- The centered count at one admissible position, with modulus
`b^(s+k)` and a threshold of `b^(s+k-1)`. -/
noncomputable def quadraticPositionDiscrepancy {b k : ℕ} (w : Fin k → Fin b)
    (δ X s : ℕ) : ℝ :=
  let A := quadraticPositionStart δ (b^(s+k-1))
  let N := X+1-A
  let L := numeralWindowValue w*b^s
  let U := (numeralWindowValue w+1)*b^s
  (∑ i ∈ range N, if ((A+i)^2+δ*(A+i)) % b^(s+k) ∈ Ico L U then (1 : ℝ) else 0) -
    (N : ℝ)*(1/(b : ℝ)^k)

private theorem residue_width_div_pow {b k s v : ℕ} (hb : 1 < b) :
    ((((v+1)*b^s-v*b^s : ℕ) : ℝ)/(b : ℝ)^(s+k)) = 1/(b : ℝ)^k := by
  rw [Nat.add_mul, Nat.one_mul, Nat.add_sub_cancel_left, Nat.cast_pow, pow_add]
  have h : (b : ℝ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  field_simp

/-- The linear bound for small radices applied to the actual quadratic
word counts and legal window starts. -/
theorem quadraticPositionDiscrepancy_sum_small_le {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (X δ : ℕ) (S : Finset ℕ),
      0 < X → (∀ s ∈ S, b^(s+k) ≤ X) →
      (∑ s ∈ S, |quadraticPositionDiscrepancy w δ X s|) ≤ C*X := by
  obtain ⟨C, hC, hbound⟩ := quadraticResidueInterval_sum_small_le b (by omega)
  refine ⟨C, hC, ?_⟩
  intro X δ S hX hS
  let e : ℕ ↪ ℕ := ⟨fun s => s+k, fun _ _ he => Nat.add_right_cancel he⟩
  let A (m : ℕ) := quadraticPositionStart δ (b^(m-1))
  let N (m : ℕ) := X+1-A m
  let L (m : ℕ) := numeralWindowValue w*b^(m-k)
  let U (m : ℕ) := (numeralWindowValue w+1)*b^(m-k)
  have hU (s : ℕ) : (numeralWindowValue w+1)*b^s ≤ b^(s+k) := by
    rw [pow_add, Nat.mul_comm (b^s)]
    exact Nat.mul_le_mul_right _ (Nat.succ_le_of_lt (numeralWindowValue_lt hb w))
  have hh : ∀ m ∈ S.map e, b^m ≤ X ∧ N m ≤ X ∧ L m ≤ U m ∧ U m ≤ b^m := by
    intro m hm
    obtain ⟨s, hs, rfl⟩ := mem_map.mp hm
    change b^(s+k) ≤ X ∧ X+1-A (s+k) ≤ X ∧
      numeralWindowValue w*b^(s+k-k) ≤ (numeralWindowValue w+1)*b^(s+k-k) ∧
        (numeralWindowValue w+1)*b^(s+k-k) ≤ b^(s+k)
    rw [Nat.add_sub_cancel]
    exact ⟨hS s hs, by have := (quadraticPositionStart_spec δ (b^(s+k-1))).1
                       dsimp [A]; omega,
      Nat.mul_le_mul_right _ (by omega), hU s⟩
  have h := hbound X δ (S.map e) A N L U hX hh
  rw [sum_map] at h
  refine le_trans (le_of_eq (sum_congr rfl ?_)) h
  intro s _
  rw [show e s = s+k from rfl]
  simp only [quadraticPositionDiscrepancy, A, N, L, U, Nat.add_sub_cancel,
    residue_width_div_pow (by omega : 1 < b)]

private theorem threshold_filter_range_eq_Ico (δ T X : ℕ) :
    (range X).filter (fun i => T ≤ (i+1)^2+δ*(i+1)) =
      Ico (quadraticPositionStart δ T-1) X := by
  ext i
  simp only [mem_filter, mem_range, mem_Ico]
  have hs := quadraticPositionStart_le_iff δ T (i+1)
  omega

private theorem sum_threshold_positions {R : Type*} [AddCommMonoid R]
    (δ T X : ℕ) (f : ℕ → R) :
    (∑ i ∈ (range X).filter (fun i => T ≤ (i+1)^2+δ*(i+1)), f (i+1)) =
      ∑ i ∈ range (X+1-quadraticPositionStart δ T), f (quadraticPositionStart δ T+i) := by
  have hA := (quadraticPositionStart_spec δ T).1
  rw [threshold_filter_range_eq_Ico, sum_Ico_eq_sum_range]
  rw [show X-(quadraticPositionStart δ T-1) = X+1-quadraticPositionStart δ T by omega]
  apply sum_congr rfl
  intro i _
  congr 1
  omega

/-- The deterministic number of legal starts is the sum of the lengths
of the admissible input intervals over the trailing-digit positions. -/
theorem quadraticWindowMass_eq_sum_positionLength {b k : ℕ} (hb : 2 ≤ b)
    (hk : 0 < k) (δ X : ℕ) :
    quadraticWindowMass b k δ X =
      ∑ s ∈ range ((b.digits (X^2+δ*X)).length+1-k),
        (X+1-quadraticPositionStart δ (b^(s+k-1))) := by
  let g (n : ℕ) := n^2+δ*n
  let M := (b.digits (g X)).length+1-k
  unfold quadraticWindowMass
  change (∑ i ∈ range X, ((b.digits (g (i+1))).length+1-k)) = _
  have he (i : ℕ) (hi : i ∈ range X) :
      (b.digits (g (i+1))).length+1-k =
        ∑ s ∈ range M, if b^(s+k-1) ≤ g (i+1) then 1 else 0 := by
    let J := (b.digits (g (i+1))).length+1-k
    have hmono : Monotone g := fun _ _ h =>
      Nat.add_le_add (Nat.pow_le_pow_left h 2) (Nat.mul_le_mul_left δ h)
    have hJM : J ≤ M := Nat.sub_le_sub_right
      (Nat.add_le_add_right (Nat.le_length_digits_le b _ _ (hmono (mem_range.mp hi))) 1) k
    have hJ (s : ℕ) : s < J ↔ b^(s+k-1) ≤ g (i+1) := by
      rw [← Nat.lt_digits_length_iff (by omega : 1 < b)]
      dsimp [J]
      omega
    calc
      J = ∑ _ ∈ range J, (1 : ℕ) := by simp
      _ = ∑ s ∈ range J, if b^(s+k-1) ≤ g (i+1) then 1 else 0 := by
        apply sum_congr rfl
        intro s hs
        simp [(hJ s).mp (mem_range.mp hs)]
      _ = _ := by
        apply sum_subset (range_mono hJM)
        intro s _ hs
        have hn : ¬ b^(s+k-1) ≤ g (i+1) := fun h => hs (mem_range.mpr ((hJ s).mpr h))
        simp only [hn, ite_false]
  rw [sum_congr rfl he, sum_comm]
  apply sum_congr rfl
  intro s _
  rw [← sum_filter]
  exact (sum_threshold_positions δ (b^(s+k-1)) X (fun _ => (1 : ℕ))).trans (by simp)

/-- The total discrepancy is exactly the sum over the legal digit
positions. This equality keeps the last partial input interval. -/
theorem quadraticNumeralCount_sub_mass_eq_sum_positions {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (δ X : ℕ) :
    (quadraticNumeralCount hb w δ X : ℝ) - (1/(b : ℝ)^k)*quadraticWindowMass b k δ X =
      ∑ s ∈ range ((b.digits (X^2+δ*X)).length+1-k), quadraticPositionDiscrepancy w δ X s := by
  rw [quadraticNumeralCount_eq_sum_residue hb w hk, quadraticWindowMass_eq_sum_positionLength hb hk]
  simp only [Nat.cast_sum, mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro s _
  let P (n : ℕ) := (n^2+δ*n)%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s)
  rw [show ((range X).filter (fun i => b^(s+k-1) ≤ (i+1)^2+δ*(i+1) ∧ P (i+1))) =
      ((range X).filter (fun i => b^(s+k-1) ≤ (i+1)^2+δ*(i+1))).filter (fun i => P (i+1)) by
        ext i
        simp [and_assoc],
    natCast_card_filter, sum_threshold_positions δ (b^(s+k-1)) X (fun n => if P n then (1 : ℝ) else 0)]
  simp only [quadraticPositionDiscrepancy, P, mul_comm]

private theorem quadraticPosition_q_le {b k s δ X : ℕ} (hb : 2 ≤ b) (hk : 0 < k)
    (hs : s < (b.digits (X^2+δ*X)).length+1-k) (hδ : δ ≤ 1) :
    b^(s+k) ≤ 2*b*X^2 := by
  have hs' : s+k-1 < (b.digits (X^2+δ*X)).length := by omega
  have hP := (Nat.lt_digits_length_iff (by omega : 1 < b) _).mp hs'
  have hp : b^(s+k) ≤ b*(X^2+δ*X) := by
    rw [show s+k = (s+k-1)+1 by omega, pow_succ']
    exact Nat.mul_le_mul_left _ hP
  refine hp.trans ?_
  rw [show 2*b*X^2 = b*(2*X^2) by ring]
  apply Nat.mul_le_mul_left
  nlinarith [Nat.mul_le_mul_right X hδ, Nat.le_mul_self X]

private theorem quadraticPositionDiscrepancy_inverse_le {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (δ X s : ℕ) (hδ : δ ≤ 1) (hX : 0 < X)
    (hs : s < (b.digits (X^2+δ*X)).length+1-k) :
    |quadraticPositionDiscrepancy w δ X s| ≤
      6*(X : ℝ)^2/(b : ℝ)^(s+k) +
        (2+3*Real.sqrt (2*(b : ℝ)))*Real.sqrt ((b : ℝ)^(s+k)) := by
  let A := quadraticPositionStart δ (b^(s+k-1))
  let B := X+1
  let q := b^(s+k)
  let L := numeralWindowValue w*b^s
  let U := (numeralWindowValue w+1)*b^s
  have hq : 0 < q := pow_pos (by omega) _
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  obtain ⟨hA₀, hA₁⟩ := quadraticPositionStart_spec δ (b^(s+k-1))
  have hA : 0 < A := hA₀
  have hA' : A ≤ X := (quadraticPositionStart_le_iff δ (b^(s+k-1)) X).2
    ⟨hX, (Nat.lt_digits_length_iff (by omega : 1 < b) _).mp (by omega)⟩
  have hAB : A < B := Nat.lt_succ_of_le hA'
  have hLU : L ≤ U := Nat.mul_le_mul_right _ (by omega)
  have hU : U ≤ q := by
    dsimp [U, q]
    rw [pow_add, Nat.mul_comm (b^s)]
    exact Nat.mul_le_mul_right _ (Nat.succ_le_of_lt (numeralWindowValue_lt hb w))
  have he := quadraticResidueInterval_inverseBound δ A B hA hAB hq hLU hU
  rw [natCast_card_filter, sum_Ico_eq_sum_range, ← Nat.cast_sub hAB.le] at he
  have hw : (((U-L : ℕ) : ℝ)/(q : ℝ)) = 1/(b : ℝ)^k := by
    simp only [U, L, q, Nat.cast_pow, residue_width_div_pow (by omega : 1 < b)]
  rw [hw, mul_comm (1/(b : ℝ)^k)] at he
  have hd : |quadraticPositionDiscrepancy w δ X s| ≤
      ((B : ℝ)^2+δ*(B : ℝ))/q+2+3*((q : ℝ)/(2*(A : ℝ)+δ)) := by
    exact he
  have hB₂ : (B : ℝ)^2+δ*(B : ℝ) ≤ 6*(X : ℝ)^2 := by
    have hx1 : (1 : ℝ) ≤ X := by exact_mod_cast hX
    have hδ1 : (δ : ℝ) ≤ 1 := by exact_mod_cast hδ
    dsimp [B]
    push_cast
    nlinarith [mul_nonneg (sub_nonneg.mpr hx1) (sub_nonneg.mpr hx1),
      mul_nonneg (sub_nonneg.mpr hx1) (show (0 : ℝ) ≤ X by positivity),
      mul_le_mul_of_nonneg_right hδ1 (show (0 : ℝ) ≤ X+1 by positivity)]
  have hqA : q ≤ 2*b*A^2 := by
    have hq₁ : q ≤ b*(A^2+δ*A) := by
      dsimp [q]
      rw [show s+k = (s+k-1)+1 by omega, pow_succ']
      exact Nat.mul_le_mul_left _ hA₁
    refine hq₁.trans ?_
    rw [show 2*b*A^2 = b*(2*A^2) by ring]
    apply Nat.mul_le_mul_left
    nlinarith [Nat.mul_le_mul_right A hδ, Nat.mul_le_mul_right A hA₀]
  have hAr : (0 : ℝ) < A := by exact_mod_cast hA
  have hsqrt : Real.sqrt (q : ℝ) ≤ Real.sqrt (2*(b : ℝ))*(A : ℝ) := by
    rw [← Real.sqrt_sq hAr.le, ← Real.sqrt_mul (by positivity : 0 ≤ 2*(b : ℝ))]
    exact Real.sqrt_le_sqrt (by exact_mod_cast hqA)
  have hqden : (0 : ℝ) < 2*(A : ℝ)+δ := by positivity
  have hslope : (q : ℝ)/(2*(A : ℝ)+δ) ≤ Real.sqrt (2*(b : ℝ))*Real.sqrt q := by
    apply (div_le_iff₀ hqden).2
    have hm := mul_le_mul_of_nonneg_right hsqrt (Real.sqrt_nonneg q)
    rw [Real.mul_self_sqrt hqR.le] at hm
    have hA2 : (A : ℝ) ≤ 2*(A : ℝ)+δ := by linarith [Nat.cast_nonneg (α := ℝ) δ]
    exact (by convert hm using 1; ring : (q : ℝ) ≤
      (Real.sqrt (2*(b : ℝ))*Real.sqrt q)*(A : ℝ)).trans
      (mul_le_mul_of_nonneg_left hA2 (by positivity))
  have hroot : (1 : ℝ) ≤ Real.sqrt q := (Real.le_sqrt (by norm_num) hqR.le).mpr (by
    exact_mod_cast hq)
  refine hd.trans ?_
  have h := div_le_div_of_nonneg_right hB₂ hqR.le
  simpa only [q, Nat.cast_pow] using (show
      ((B : ℝ)^2+δ*(B : ℝ))/q+2+3*((q : ℝ)/(2*(A : ℝ)+δ)) ≤
        6*(X : ℝ)^2/(q : ℝ)+(2+3*Real.sqrt (2*(b : ℝ)))*Real.sqrt q by
    nlinarith only [h, hslope, hroot])

/-- The summed error over large moduli is linear in the input cutoff. -/
theorem quadraticPositionDiscrepancy_sum_large_le {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (X δ : ℕ) (S : Finset ℕ),
      0 < X → δ ≤ 1 →
      (∀ s ∈ S, X < b^(s+k) ∧ s < (b.digits (X^2+δ*X)).length+1-k) →
      (∑ s ∈ S, |quadraticPositionDiscrepancy w δ X s|) ≤ C*X := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hroot : 1 < Real.sqrt (b : ℝ) :=
    (Real.lt_sqrt (by norm_num : (0 : ℝ) ≤ 1)).mpr (by simpa using hbR)
  let D := 2+3*Real.sqrt (2*(b : ℝ))
  let C₁ := (1-(b : ℝ)⁻¹)⁻¹
  let C₂ := Real.sqrt b/(Real.sqrt b-1)*Real.sqrt (2*(b : ℝ))
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hC₁ : 0 ≤ C₁ := inv_nonneg.mpr (sub_nonneg.mpr (inv_lt_one_of_one_lt₀ hbR).le)
  have hC₂ : 0 ≤ C₂ := mul_nonneg (div_nonneg (Real.sqrt_nonneg _) (sub_nonneg.mpr hroot.le))
    (Real.sqrt_nonneg _)
  refine ⟨6*C₁+D*C₂, by positivity, ?_⟩
  intro X δ S hX hδ hS
  let e : ℕ ↪ ℕ := ⟨fun s => s+k, fun _ _ he => Nat.add_right_cancel he⟩
  have htail : (∑ s ∈ S, (X : ℝ)^2/(b : ℝ)^(s+k)) ≤ (X : ℝ)*C₁ := by
    have h := sum_cutoff_sq_div_radixPowers_le (show 1 < b by omega) hX (S.map e) (by
      intro m hm
      obtain ⟨s, hs, rfl⟩ := mem_map.mp hm
      exact (hS s hs).1)
    rwa [sum_map] at h
  have hgrow : (∑ s ∈ S, Real.sqrt ((b : ℝ)^(s+k))) ≤ C₂*X := by
    let W := 2*b*X^2
    have hW : 0 < W := by dsimp [W]; positivity
    have h := sum_sqrt_radixPowers_le_cutoff (show 1 < b by omega) hW (S.map e) (by
      intro m hm
      obtain ⟨s, hs, rfl⟩ := mem_map.mp hm
      exact quadraticPosition_q_le hb hk (hS s hs).2 hδ)
    rw [sum_map] at h
    have he : Real.sqrt (W : ℝ) = Real.sqrt (2*(b : ℝ))*X := by
      simp only [W, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_pow]
      rw [Real.sqrt_mul (by positivity : 0 ≤ 2*(b : ℝ)), Real.sqrt_sq (by positivity : (0 : ℝ) ≤ X)]
    rw [he, ← mul_assoc] at h
    exact h
  calc
    _ ≤ ∑ s ∈ S, (6*(X : ℝ)^2/(b : ℝ)^(s+k) + D*Real.sqrt ((b : ℝ)^(s+k))) :=
      sum_le_sum (fun s hs => quadraticPositionDiscrepancy_inverse_le hb w hk δ X s hδ hX (hS s hs).2)
    _ = 6*(∑ s ∈ S, (X : ℝ)^2/(b : ℝ)^(s+k)) + D*(∑ s ∈ S, Real.sqrt ((b : ℝ)^(s+k))) := by
      simp only [sum_add_distrib, mul_sum, mul_div_assoc]
    _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_left htail (by norm_num : (0 : ℝ) ≤ 6),
      mul_le_mul_of_nonneg_left hgrow hD]

/-- The actual word count differs from its share of the legal window
starts by a linear error for each of the two quadratics. -/
theorem quadraticNumeralCount_discrepancy {b k δ : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (hδ : δ ≤ 1) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ X : ℕ in Filter.atTop,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        (1/(b : ℝ)^k)*quadraticWindowMass b k δ X| ≤ K*X := by
  obtain ⟨C₁, hC₁, hsmall⟩ := quadraticPositionDiscrepancy_sum_small_le hb w
  obtain ⟨C₂, hC₂, hlarge⟩ := quadraticPositionDiscrepancy_sum_large_le hb w hk
  refine ⟨C₁+C₂, add_nonneg hC₁ hC₂, ?_⟩
  filter_upwards [Filter.eventually_ge_atTop (1 : ℕ)] with X hX
  let S := range ((b.digits (X^2+δ*X)).length+1-k)
  rw [quadraticNumeralCount_sub_mass_eq_sum_positions hb w hk]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  rw [← sum_filter_add_sum_filter_not S (fun s => b^(s+k) ≤ X), add_mul]
  exact add_le_add
    (hsmall X δ _ hX (fun _ hs => (mem_filter.mp hs).2))
    (hlarge X δ _ hX hδ (fun _ hs => ⟨lt_of_not_ge (mem_filter.mp hs).2,
      mem_range.mp (mem_filter.mp hs).1⟩))

/-- T37. For a fixed word and base, the internal count along either
quadratic has the common logarithmic main term with linear error. -/
theorem quadraticNumeralCount_asymptotic {b k δ : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hδ : δ ≤ 1) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ X : ℕ in Filter.atTop,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        2*(1/(b : ℝ)^k)*X*(Real.log X/Real.log b)| ≤ K*X := by
  by_cases hk : 0 < k
  · exact quadraticNumeralCount_main_term_of_windowMass hb w hδ
      (quadraticNumeralCount_discrepancy hb w hk hδ)
  · have he : k = 0 := by omega
    subst k
    obtain ⟨K, hK, h⟩ := quadraticNumeralCount_empty_main_term hb w hδ
    exact ⟨K, hK, Filter.Eventually.of_forall (fun X => by simpa using h X)⟩

end Normality
