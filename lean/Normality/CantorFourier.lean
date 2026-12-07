module

public import Normality.CantorNormality
public import Normality.SchmidtCosineDecay
public import Mathlib.MeasureTheory.Integral.Pi
public import Mathlib.MeasureTheory.Integral.DominatedConvergence

@[expose] public section

namespace Normality

open MeasureTheory ProbabilityTheory Filter Finset
open scoped Topology

private theorem cantor_phase_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    polynomialPhase (∑ i ∈ s, f i) = ∏ i ∈ s, polynomialPhase (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [polynomialPhase]
  | insert i s hi ih => rw [sum_insert hi, prod_insert hi, polynomialPhase_add, ih]

private noncomputable def bitLaw : Measure Bool :=
  bernoulliMeasure false true
    (⟨(1 : ℝ) / 2, by constructor <;> norm_num⟩ : unitInterval)

private instance : IsProbabilityMeasure bitLaw := by
  unfold bitLaw
  infer_instance

private noncomputable def digitPhase (a : ℝ) (v : Bool) : ℂ :=
  polynomialPhase (if v then a else 0)

private theorem norm_integral_digitPhase_le (a : ℝ) :
    ‖∫ v, digitPhase a v ∂bitLaw‖ ≤ |Real.cos (Real.pi*a)| := by
  have h := evenDigit_characterSum_bound 1 a
  rw [Fin.sum_univ_two] at h
  simp only [Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one, mul_zero, mul_one] at h
  have he : (∫ v, digitPhase a v ∂bitLaw) =
      (2 : ℂ)⁻¹ * (polynomialPhase 0 + polynomialPhase a) := by
    rw [bitLaw, integral_bernoulliMeasure]
    change (1 / 2 : ℝ) • polynomialPhase 0 + (1 - 1 / 2 : ℝ) • polynomialPhase a = _
    push_cast [Complex.real_smul]
    ring
  rw [he, norm_mul, norm_inv]
  norm_num at h ⊢
  linarith

private theorem phase_prefix_product (n m : ℕ) :
    ‖∫ v, polynomialPhase ((n : ℝ) * ∑ i ∈ range m,
        Real.ofDigitsTerm (fun j => cond (v j) (1 : Fin 3) 0) i) ∂fairBitStreamMeasure‖ ≤
      ∏ i ∈ range m, |Real.cos (Real.pi*((n : ℝ)/(3 : ℝ)^(i+1)))| := by
  let S := range m
  let f (i : ℕ) : Bool → ℂ := digitPhase ((n : ℝ)/(3 : ℝ)^(i+1))
  let F (x : S → Bool) : ℂ := ∏ i : S, f i (x i)
  have hf (i : ℕ) : Measurable (f i) := measurable_of_countable _
  have hF : Measurable F := by
    unfold F
    exact Finset.measurable_prod _ (fun i _ => (hf i).comp (measurable_pi_apply i))
  have he (v : ℕ → Bool) :
      polynomialPhase ((n : ℝ) * ∑ i ∈ S,
        Real.ofDigitsTerm (fun j => cond (v j) (1 : Fin 3) 0) i) =
        F (S.restrict v) := by
    rw [mul_sum, cantor_phase_sum]
    unfold F
    change _ = ∏ i : S, f i (v i)
    rw [Finset.prod_coe_sort S (fun i => f i (v i))]
    apply prod_congr rfl
    intro i _
    cases h : v i <;> simp [f, digitPhase, Real.ofDigitsTerm, h, div_eq_mul_inv]
  have hrestrict := integral_restrict_infinitePi (μ := fun _ : ℕ => bitLaw) hF.aestronglyMeasurable
  simp_rw [show range m = S from rfl, he]
  change ‖∫ v, F (S.restrict v) ∂Measure.infinitePi (fun _ : ℕ => bitLaw)‖ ≤ _
  rw [hrestrict]
  unfold F
  rw [integral_fintype_prod_eq_prod (fun i : S => f i), norm_prod,
    Finset.prod_coe_sort S (fun i => ‖∫ v, f i v ∂bitLaw‖)]
  exact Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => norm_integral_digitPhase_le _)

/-- A Fourier coefficient of the fair ternary zero-one law is bounded
by Schmidt's absolute cosine product at cutoff zero. -/
theorem norm_integral_cantorPhase_le (n : ℕ) :
    ‖∫ x, polynomialPhase ((n : ℝ)*x) ∂cantorMeasure01‖ ≤ schmidtCosineProduct 3 0 n := by
  let F (m : ℕ) (v : ℕ → Bool) := polynomialPhase ((n : ℝ) * ∑ i ∈ range m,
    Real.ofDigitsTerm (fun j => cond (v j) (1 : Fin 3) 0) i)
  have hp : Continuous polynomialPhase := by unfold polynomialPhase; fun_prop
  have hF (m : ℕ) : Measurable (F m) := by
    apply hp.measurable.comp
    apply measurable_const.mul
    apply Finset.measurable_sum
    intro i _
    let g (v : Bool) : ℝ := Real.ofDigitsTerm (fun _ => cond v (1 : Fin 3) 0) i
    have hg : Measurable g := measurable_of_countable _
    exact hg.comp (measurable_pi_apply i : Measurable (fun v : ℕ → Bool => v i))
  have hlim : Tendsto (fun m => ∫ v, F m v ∂fairBitStreamMeasure) atTop
      (𝓝 (∫ v, polynomialPhase ((n : ℝ)*cantorPoint01 v) ∂fairBitStreamMeasure)) := by
    apply tendsto_integral_of_dominated_convergence (fun _ => (1 : ℝ))
      (fun m => (hF m).aestronglyMeasurable) (integrable_const _)
    · exact fun m => Eventually.of_forall fun v => (norm_polynomialPhase _).le
    · apply Eventually.of_forall
      intro v
      apply hp.continuousAt.tendsto.comp
      exact (Real.summable_ofDigitsTerm (digits := fun j => cond (v j) (1 : Fin 3) 0)).hasSum.tendsto_sum_nat.const_mul _
  have hcos : Multipliable
      (fun i : ℕ => |Real.cos (Real.pi*((n : ℝ)/(3 : ℝ)^(i+1)))|) := by
    simpa only [Nat.add_comm _ 1, pow_add, pow_one, div_div] using
      schmidt_cosine_tail_multipliable 3 ((n : ℝ)/3)
  unfold cantorMeasure01
  have hphase : Measurable (fun x : ℝ => polynomialPhase ((n : ℝ)*x)) :=
    hp.measurable.comp (measurable_const.mul measurable_id)
  rw [integral_map measurable_cantorPoint01.aemeasurable hphase.aestronglyMeasurable]
  apply le_of_tendsto_of_tendsto hlim.norm
  · simpa only [schmidtCosineProduct, Nat.zero_add, Nat.add_comm 1, Nat.cast_ofNat] using hcos.hasProd.tendsto_prod_nat
  · exact Eventually.of_forall (phase_prefix_product n)

end Normality
