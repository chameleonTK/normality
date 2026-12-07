module

public import Mathlib.Algebra.Polynomial.BigOperators
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Support
public import Mathlib.Tactic

@[expose] public section

namespace Normality

open Polynomial Finset

/-- The forward difference of a polynomial with a real lag. -/
noncomputable def polynomialDifference (P : Polynomial ℝ) (r : ℝ) : Polynomial ℝ :=
  P.comp (X+C r)-P

theorem polynomialDifference_eval (P : Polynomial ℝ) (r x : ℝ) :
    (polynomialDifference P r).eval x = P.eval (x+r)-P.eval x := by
  simp [polynomialDifference, eval_comp]

private theorem polynomialDifference_coeff (P : Polynomial ℝ) (r : ℝ) (k : ℕ) :
    (polynomialDifference P r).coeff k =
      (∑ i ∈ range (P.natDegree+1), P.coeff i*(r^(i-k)*(i.choose k : ℝ))) - P.coeff k := by
  unfold polynomialDifference
  rw [coeff_sub]
  congr 1
  conv_lhs => rw [P.as_sum_range_C_mul_X_pow]
  simp only [Polynomial.sum_comp, mul_comp, C_comp, pow_comp, X_comp, finsetSum_coeff, coeff_C_mul,
    coeff_X_add_C_pow]

/-- A nonzero lag lowers the positive degree by one and multiplies the
leading coefficient by the old degree and the lag. -/
theorem polynomialDifference_degree_coeff (P : Polynomial ℝ) (r : ℝ)
    (hd : 0 < P.natDegree) (hr : r ≠ 0) :
    (polynomialDifference P r).natDegree = P.natDegree-1 ∧
      (polynomialDifference P r).leadingCoeff = (P.natDegree : ℝ)*r*P.leadingCoeff := by
  let d := P.natDegree
  have hdeg : (polynomialDifference P r).natDegree ≤ d-1 := by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro j hj
    have hdj : d ≤ j := by omega
    rw [polynomialDifference_coeff]
    by_cases he : j=d
    · subst j
      rw [sum_eq_single d]
      · simp
      · intro i hi hne
        have hlt : i < d := by have := mem_range.mp hi; omega
        simp [Nat.choose_eq_zero_of_lt hlt]
      · simp [d]
    · have hlt : d < j := lt_of_le_of_ne hdj (Ne.symm he)
      rw [coeff_eq_zero_of_natDegree_lt hlt, sub_zero]
      apply sum_eq_zero
      intro i hi
      have hij : i < j := by have := mem_range.mp hi; omega
      simp [Nat.choose_eq_zero_of_lt hij]
  have htop : (polynomialDifference P r).coeff (d-1) = (d : ℝ)*r*P.leadingCoeff := by
    rw [polynomialDifference_coeff, show P.natDegree+1 = d+1 from rfl, sum_range_succ]
    have hs : (∑ i ∈ range d, P.coeff i*(r^(i-(d-1))*(i.choose (d-1) : ℝ))) =
        P.coeff (d-1) := by
      rw [sum_eq_single (d-1)]
      · simp
      · intro i hi hne
        have hlt : i < d-1 := by have := mem_range.mp hi; omega
        simp [Nat.choose_eq_zero_of_lt hlt]
      · intro h
        exact (h (mem_range.mpr (by omega))).elim
    rw [hs, show d-(d-1)=1 by omega,
      show d.choose (d-1) = d by
        have he : d-1+1=d := by omega
        conv_lhs => rw (occs := .pos [1]) [← he]
        exact (Nat.choose_succ_self_right (d-1)).trans he,
      pow_one]
    change _ + P.leadingCoeff * (r * (d : ℝ)) - _ = _
    ring
  have hp : P ≠ 0 := by intro h; simp [h] at hd
  have hn : (polynomialDifference P r).coeff (d-1) ≠ 0 := by
    rw [htop]
    exact mul_ne_zero (mul_ne_zero (by exact_mod_cast hd.ne') hr) (leadingCoeff_ne_zero.mpr hp)
  have he := natDegree_eq_of_le_of_coeff_ne_zero hdeg hn
  exact ⟨he, by rw [leadingCoeff, he, htop]⟩

end Normality
