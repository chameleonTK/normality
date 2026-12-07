module

public import Mathlib.Analysis.Polynomial.Basic
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.Analysis.Calculus.Deriv.MeanValue

@[expose] public section

namespace Normality

open Filter Polynomial
open scoped Topology Asymptotics

private theorem tendsto_natIndex_add_one :
    Tendsto (fun n : ℕ => (n : ℝ)+1) atTop atTop := by
  exact tendsto_atTop_mono (fun _ => le_add_of_nonneg_right zero_le_one)
    tendsto_natCast_atTop_atTop

/-- Positivity on positive integer inputs gives a positive leading
coefficient for every nonconstant real polynomial. -/
theorem polynomial_leadingCoeff_pos_of_natEval_pos (P : Polynomial ℝ)
    (hdeg : 0 < P.degree) (hpos : ∀ n : ℕ, 0 < P.eval ((n : ℝ)+1)) :
    0 < P.leadingCoeff := by
  by_contra! h
  have ht := (P.tendsto_atBot_of_leadingCoeff_nonpos hdeg h).comp tendsto_natIndex_add_one
  have he : ∀ᶠ n : ℕ in atTop, P.eval ((n : ℝ)+1) < 0 :=
    ht.eventually (eventually_lt_atBot (0 : ℝ))
  obtain ⟨n, hn⟩ := he.exists
  exact (not_lt_of_ge (hpos n).le) hn

/-- An eventually increasing real tail is available under the exact
positive-integer hypothesis used for polynomial concatenation. -/
theorem polynomial_strictMonoOn_tail_of_natEval_pos (P : Polynomial ℝ)
    (hdeg : 0 < P.degree) (hpos : ∀ n : ℕ, 0 < P.eval ((n : ℝ)+1)) :
    ∃ M : ℝ, StrictMonoOn P.eval (Set.Ici M) := by
  have hlc := polynomial_leadingCoeff_pos_of_natEval_pos P hdeg hpos
  have hdp : 0 < P.derivative.leadingCoeff := by
    rw [leadingCoeff_derivative]
    exact mul_pos hlc (Nat.cast_pos.mpr (natDegree_pos_iff_degree_pos.mpr hdeg))
  have hder : ∀ᶠ x : ℝ in atTop, 0 < P.derivative.eval x := by
    by_cases h : 0 < P.derivative.degree
    · exact (P.derivative.tendsto_atTop_of_leadingCoeff_nonneg h hdp.le).eventually
        (eventually_gt_atTop (0 : ℝ))
    · have hd : P.derivative.natDegree = 0 := natDegree_eq_zero_iff_degree_le_zero.mpr (le_of_not_gt h)
      have he : P.derivative = C P.derivative.leadingCoeff := by
        simpa [leadingCoeff, hd] using (eq_C_of_natDegree_eq_zero hd)
      exact Eventually.of_forall fun x => by
        rw [he, eval_C]
        exact hdp
  obtain ⟨M, hM⟩ := eventually_atTop.1 hder
  refine ⟨M, strictMonoOn_of_deriv_pos (convex_Ici M) P.differentiable.continuous.continuousOn ?_⟩
  intro x hx
  rw [Polynomial.deriv]
  exact hM x (interior_subset hx)

/-- Every polynomial is eventually bounded above by the next integer
power of its positive integer input. -/
theorem polynomial_natEval_eventually_le_pow (P : Polynomial ℝ) :
    ∀ᶠ n : ℕ in atTop, P.eval ((n : ℝ)+1) ≤ ((n : ℝ)+1)^(P.natDegree+1) := by
  let Q : Polynomial ℝ := X^(P.natDegree+1)
  have hd : P.degree < Q.degree := by
    rw [show Q.degree = (P.natDegree+1 : ℕ) by simp [Q]]
    exact (degree_le_natDegree : P.degree ≤ P.natDegree).trans_lt (by exact_mod_cast Nat.lt_succ_self P.natDegree)
  have h := (Asymptotics.isLittleO_iff.mp (P.isLittleO_atTop_of_degree_lt Q hd)) (by norm_num : (0 : ℝ) < 1)
  filter_upwards [tendsto_natIndex_add_one.eventually h] with n hn
  have hQ : 0 ≤ Q.eval ((n : ℝ)+1) := by simp only [Q, eval_pow, eval_X]; positivity
  rw [one_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg hQ] at hn
  exact (le_abs_self _).trans (by simpa only [Q, eval_pow, eval_X] using hn)

end Normality
