module

public import Normality.QuadraticPositionCounts
public import Normality.ConcatenationAggregate

@[expose] public section

namespace Normality

open Filter
open scoped Topology

private theorem quadraticNumeral_strictMono (δ : ℕ) :
    StrictMono (fun i : ℕ => (i+1)^2+δ*(i+1)) := by
  intro i j hij
  exact Nat.add_lt_add_of_lt_of_le
    (pow_lt_pow_left₀ (Nat.succ_lt_succ hij) (Nat.zero_le _) (by decide : 2 ≠ 0))
    (Nat.mul_le_mul_left δ (Nat.succ_le_succ hij.le))

/-- The numerals used in the two quadratic concatenations are positive. -/
theorem quadraticNumeral_pos (δ i : ℕ) : 0 < (i+1)^2+δ*(i+1) := by positivity

private theorem quadraticNumeral_eventually_cube (δ : ℕ) (hδ : δ ≤ 1) :
    ∀ᶠ i : ℕ in atTop, ((((i+1)^2+δ*(i+1) : ℕ)) : ℝ) ≤ ((i : ℝ)+1)^(3 : ℝ) := by
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with i hi
  rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
  simp only [Nat.cast_add, Nat.cast_pow, Nat.cast_mul, Nat.cast_one]
  have h₂ : (2 : ℝ) ≤ (i : ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hi
  have hd : (δ : ℝ) ≤ 1 := by exact_mod_cast hδ
  have h₀ : (0 : ℝ) ≤ (i : ℝ)+1 := by positivity
  nlinarith [mul_le_mul_of_nonneg_right hd h₀,
    mul_le_mul_of_nonneg_right h₂ (sq_nonneg ((i : ℝ)+1)),
    mul_le_mul_of_nonneg_right h₂ h₀]

/-- The two quadratic concatenations are normal in every construction
base. This is the quadratic specialization of the polynomial problem. -/
theorem isNormalReal_concatenate_quadraticNumerals {b : ℕ} (hb : 2 ≤ b)
    (δ : ℕ) (hδ : δ ≤ 1) :
    isNormalReal b (numeralConcatenationReal b hb (fun i => (i+1)^2+δ*(i+1))
      (quadraticNumeral_pos δ)) := by
  let a (i : ℕ) := (i+1)^2+δ*(i+1)
  let length (i : ℕ) := (b.digits (a i)).length
  let D := concatenationCutoff length
  have ha : ∀ i, 0 < a i := quadraticNumeral_pos δ
  have hlen (i : ℕ) : 0 < length i := numeralLength_pos b hb (ha i)
  have hstrict : StrictMono a := quadraticNumeral_strictMono δ
  have hpoly : ∀ᶠ i : ℕ in atTop, (a i : ℝ) ≤ ((i : ℝ)+1)^(3 : ℝ) :=
    quadraticNumeral_eventually_cube δ hδ
  have hthin : Tendsto (fun N : ℕ => (N : ℝ)/(D N : ℝ)) atTop (𝓝 0) :=
    (numeralConcatenation_ratios_of_polynomialGrowth hb a hstrict ha 3 hpoly).1
  apply isNormalReal_concatenateNumerals_of_aggregateFrequency hb a hstrict ha 3 hpoly
  intro k hk w
  let p : ℝ := 1/(b : ℝ)^k
  have hp : 0 ≤ p := by dsimp [p]; positivity
  obtain ⟨K, hK, hcount⟩ := quadraticNumeralCount_discrepancy hb w hk hδ
  have hm (N : ℕ) : quadraticWindowMass b k δ N ≤ D N ∧
      D N ≤ quadraticWindowMass b k δ N + k*N := by
    unfold quadraticWindowMass D concatenationCutoff
    change (∑ i ∈ Finset.range N, (length i+1-k)) ≤ _ ∧ _
    constructor
    · exact Finset.sum_le_sum (fun i _ => by omega)
    · rw [show k*N = ∑ _ ∈ Finset.range N, k by simp [Nat.mul_comm], ← Finset.sum_add_distrib]
      exact Finset.sum_le_sum (fun i _ => by change length i ≤ length i+1-k+k; omega)
  have hbound : ∀ᶠ N : ℕ in atTop,
      |(quadraticNumeralCount hb w δ N : ℝ)-p*(D N : ℝ)| ≤ (K+p*k)*N := by
    filter_upwards [hcount] with N hN
    have h₁ : (quadraticWindowMass b k δ N : ℝ) ≤ D N := by exact_mod_cast (hm N).1
    have h₂ : (D N : ℝ) ≤ quadraticWindowMass b k δ N + (k : ℝ)*N := by exact_mod_cast (hm N).2
    have h₃ : |p*(quadraticWindowMass b k δ N : ℝ)-p*(D N : ℝ)| ≤ (p*k)*N := by
      rw [← mul_sub, abs_mul, abs_of_nonneg hp,
        abs_of_nonpos (sub_nonpos.mpr h₁), mul_assoc]
      exact mul_le_mul_of_nonneg_left (by linarith) hp
    rw [← sub_add_sub_cancel (quadraticNumeralCount hb w δ N : ℝ)
      (p*quadraticWindowMass b k δ N), add_mul]
    exact (abs_add_le _ _).trans (add_le_add hN h₃)
  have ht : Tendsto (fun N : ℕ => (K+p*k)*((N : ℝ)/(D N : ℝ))) atTop (𝓝 0) := by
    simpa only [mul_zero] using hthin.const_mul (K+p*k)
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ ht
  filter_upwards [hbound, eventually_gt_atTop (0 : ℕ)] with N hN hpos
  have hd : (0 : ℝ) < D N := Nat.cast_pos.mpr
    (hpos.trans_le ((strictMono_concatenationCutoff length hlen).id_le N))
  rw [Real.dist_eq]
  change |(∑ i ∈ Finset.range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)) /
    (D N : ℝ) - p| ≤ _
  rw [show (∑ i ∈ Finset.range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)) =
    (quadraticNumeralCount hb w δ N : ℝ) by rw [quadraticNumeralCount, Nat.cast_sum],
    show (quadraticNumeralCount hb w δ N : ℝ)/(D N : ℝ)-p =
      ((quadraticNumeralCount hb w δ N : ℝ)-p*(D N : ℝ))/(D N : ℝ) by
        rw [sub_div, mul_div_cancel_right₀ _ hd.ne'],
    abs_div, abs_of_pos hd, ← mul_div_assoc]
  exact div_le_div_of_nonneg_right hN hd.le

end Normality
