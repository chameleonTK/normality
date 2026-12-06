module

public import Normality.Wall
public import Normality.OrbitMeasures

@[expose] public section

/-! # Remainders and rational multiplication orbits -/

namespace Normality

open Filter
open scoped Topology

/-- The orbit of an integer divided by a natural denominator is given
by the integer remainder at each index. -/
theorem radixOrbit_intDiv (b : ℕ) (a : ℤ) (q n : ℕ) :
    radixOrbit b ((a : ℝ) / q) n = (↑((b : ℤ) ^ n * a % (q : ℤ)) : ℝ) / q := by
  unfold radixOrbit
  rw [show (b : ℝ) ^ n * ((a : ℝ) / q) = (↑((b : ℤ) ^ n * a) : ℝ) / q by
    push_cast
    ring]
  exact Int.fract_div_intCast_eq_div_intCast_mod

/-- The numerator remainder advances by multiplication by the base modulo the denominator. -/
theorem intDivResidue_succ (b : ℕ) (a : ℤ) (q n : ℕ) :
    (b : ℤ) ^ (n + 1) * a % (q : ℤ) =
      ((b : ℤ) * ((b : ℤ) ^ n * a % (q : ℤ))) % (q : ℤ) := by
  rw [pow_succ', mul_assoc, Int.mul_emod, Int.mul_emod (b : ℤ) (_ % _), Int.emod_emod]

/-- A rational orbit visits a radix interval exactly when the scaled
remainder lies between its integer cross-products. -/
theorem radixOrbit_intDiv_mem_radixInterval_iff {b q : ℕ} (hb : 0 < b) (hq : 0 < q)
    (a : ℤ) (n k : ℕ) (j : Fin (b ^ k)) :
    radixOrbit b ((a : ℝ) / q) n ∈ radixInterval b k j ↔
      (j.val : ℤ) * (q : ℤ) ≤ ((b : ℤ) ^ n * a % (q : ℤ)) * (b : ℤ) ^ k ∧
        ((b : ℤ) ^ n * a % (q : ℤ)) * (b : ℤ) ^ k < ((j.val : ℤ) + 1) * (q : ℤ) := by
  have hB : 0 < (b : ℝ) ^ k := pow_pos (Nat.cast_pos.mpr hb) _
  have hQ : 0 < (q : ℝ) := Nat.cast_pos.mpr hq
  rw [radixOrbit_intDiv, radixInterval, Set.mem_Ico, div_le_div_iff₀ hB hQ,
    div_lt_div_iff₀ hQ hB]
  norm_cast

/-- A given rational number is nonnormal in every integer base at least two. -/
theorem not_isNormalReal_ratCast {b : ℕ} (hb : 2 ≤ b) (x : ℚ) :
    ¬ isNormalReal b (x : ℝ) := by
  classical
  intro hx
  have hq : 0 < (x.den : ℝ) := Nat.cast_pos.mpr x.pos
  have hgap : (1 : ℝ) / (2 * x.den) < 1 / x.den := by
    rw [div_lt_div_iff₀ (by positivity) hq]
    linarith
  have heqd := (isNormalReal_iff_isUniformlyDistributed_radixOrbit hb _).1 hx
  have h := heqd.2 (1 / (2 * x.den)) (1 / x.den) (by positivity) hgap
    ((div_le_one hq).2 (by exact_mod_cast Nat.succ_le_of_lt x.pos))
  have hmiss (n : ℕ) : ¬ (1 / (2 * (x.den : ℝ)) ≤ radixOrbit b (x : ℝ) n ∧
      radixOrbit b (x : ℝ) n < 1 / x.den) := by
    rw [Rat.cast_def, radixOrbit_intDiv]
    intro hn
    have hp := lt_of_lt_of_le (by positivity : 0 < (1 : ℝ) / (2 * x.den)) hn.1
    have hl : (0 : ℤ) < (b : ℤ) ^ n * x.num % (x.den : ℤ) := by
      exact_mod_cast (div_pos_iff_of_pos_right hq).1 hp
    have hu : (b : ℤ) ^ n * x.num % (x.den : ℤ) < 1 := by
      exact_mod_cast (div_lt_div_iff_of_pos_right hq).1 hn.2
    omega
  have hcount (N : ℕ) : ((Finset.range N).filter fun n =>
      1 / (2 * (x.den : ℝ)) ≤ radixOrbit b (x : ℝ) n ∧
        radixOrbit b (x : ℝ) n < 1 / x.den).card = 0 := by
    apply Finset.card_eq_zero.mpr
    apply Finset.eq_empty_iff_forall_notMem.mpr
    exact fun n hn => hmiss n (Finset.mem_filter.mp hn).2
  have hzero : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop
      (𝓝 (1 / (x.den : ℝ) - 1 / (2 * x.den))) := by
    simpa only [hcount, Nat.cast_zero, zero_div] using h
  exact (sub_pos.mpr hgap).ne' (tendsto_nhds_unique hzero tendsto_const_nhds)

/-- Every periodic point of multiplication by an integer base has a rational representative. -/
theorem exists_ratCast_of_circleMul_periodic {b d : ℕ} (hb : 2 ≤ b) (hd : 0 < d)
    (x : UnitAddCircle) (hx : (b ^ d) • x = x) :
    ∃ q : ℚ, (((q : ℝ) : UnitAddCircle)) = x := by
  induction x using QuotientAddGroup.induction_on with
  | H y =>
    change (b ^ d) • (y : UnitAddCircle) = (y : UnitAddCircle) at hx
    rw [← AddCircle.coe_nsmul, ← sub_eq_zero, ← AddCircle.coe_sub] at hx
    obtain ⟨m, hm⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).1 hx
    have hb' : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
    have hnonzero : (b : ℝ) ^ d - 1 ≠ 0 := (sub_pos.mpr (one_lt_pow₀ hb' hd.ne')).ne'
    refine ⟨(m : ℚ) / ((b : ℚ) ^ d - 1), ?_⟩
    push_cast
    congr 1
    apply (div_eq_iff hnonzero).2
    simpa only [zsmul_eq_mul, Int.cast_one, mul_one, nsmul_eq_mul, Nat.cast_pow, sub_mul,
      one_mul, mul_comm y] using hm

end Normality
