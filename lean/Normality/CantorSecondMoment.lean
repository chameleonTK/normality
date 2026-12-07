module

public import Normality.CantorFourier
public import Normality.SchmidtWeylEnergy

@[expose] public section

namespace Normality

open MeasureTheory Finset
open scoped ComplexConjugate

private theorem integrable_cantorPhase (u : ℝ) :
    Integrable (fun x => polynomialPhase (u*x)) cantorMeasure01 := by
  apply Integrable.of_bound (C := 1)
  · unfold polynomialPhase
    fun_prop
  · exact Filter.Eventually.of_forall fun x => (norm_polynomialPhase _).le

/-- A Fourier bound for the Cantor law and Schmidt's decay give a
power-saving second moment for each fixed positive frequency. -/
theorem cantor_weyl_secondMoment_le {b : RadixBase}
    (hb : ¬ commonBasePower b ⟨3, by decide⟩)
    (h : ℕ) (hh : 0 < h) :
    ∃ ε C : ℝ, 0 < ε ∧ 0 ≤ C ∧ ∀ N : ℕ, 0 < N →
      (∫ x, ‖∑ j ∈ range N, polynomialPhase ((h : ℝ)*(b.val : ℝ)^j*x)‖^2
        ∂cantorMeasure01) ≤ C*(N : ℝ)^(2-ε) := by
  obtain ⟨ε, C, hε, hε₁, hC, hdecay⟩ := schmidt_crossBase_decay hb
  refine ⟨ε, 1+2*C, hε, by positivity, ?_⟩
  intro N hN
  let f (j : ℕ) : ℝ := (h : ℝ)*(b.val : ℝ)^j
  let F (i j : ℕ) (x : ℝ) := polynomialPhase ((f i-f j)*x)
  let w (i j : ℕ) := ‖∫ x, F i j x ∂cantorMeasure01‖
  have hint (i j : ℕ) : Integrable (F i j) cantorMeasure01 := integrable_cantorPhase _
  have hw (i j : ℕ) : 0 ≤ w i j := norm_nonneg _
  have hsym (i j : ℕ) : w i j = w j i := by
    have he (x : ℝ) : F i j x = conj (F j i x) := by
      have H := polynomialPhase_mul_conj 0 ((f j-f i)*x)
      rw [show polynomialPhase 0 = 1 by simp [polynomialPhase], one_mul] at H
      rw [H]
      unfold F
      congr 1
      ring
    simp only [w, he, integral_conj, Complex.norm_conj]
  have hdiag (i : ℕ) : w i i ≤ 1 := by
    simp [w, F, polynomialPhase]
  let B := C*(N : ℝ)^(1-ε)
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hkernel : (∑ i ∈ range N, ∑ j ∈ range N, w i j) ≤ (N : ℝ)+2*(N : ℝ)*B := by
    have h := schmidt_symmetric_kernel_sum_le (M := N) w hw hsym hdiag
      (fun d => if 0 < d then B else ∑ j ∈ range N, w j j) (by
        intro d
        by_cases hd : 0 < d
        · rw [ite_eq_left hd]
          by_cases hdN : d < N
          · let l := h*(b.val^d-1)
            have hb₀ : 0 < b.val := lt_trans Nat.zero_lt_one b.property
            have hbpow : 1 < b.val^d := one_lt_pow₀ b.property hd.ne'
            have hl : 0 < l := Nat.mul_pos hh (by omega)
            have hterm (j : ℕ) : w (j+d) j ≤ schmidtCosineProduct 3 0 (l*b.val^j) := by
              have he : f (j+d)-f j = ((l*b.val^j : ℕ) : ℝ) := by
                unfold f l
                push_cast [Nat.cast_sub hbpow.le]
                rw [pow_add]
                ring
              unfold w F
              rw [he]
              exact norm_integral_cantorPhase_le _
            refine (sum_le_sum (fun j _ => hterm j)).trans ?_
            have hd' : 0 < N-d := by omega
            refine (hdecay (N-d) 0 l hd' (by simpa using (show 1 ≤ l from hl))).trans ?_
            exact mul_le_mul_of_nonneg_left
              (Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast Nat.sub_le N d)
                (by linarith)) hC
          · rw [Nat.sub_eq_zero_of_le (le_of_not_gt hdN)]
            simpa using hB
        · have : d = 0 := by omega
          subst d
          simp)
    refine h.trans ?_
    have hsum : (∑ d ∈ Ico 1 N, (if 0 < d then B else ∑ j ∈ range N, w j j)) ≤ (N : ℝ)*B := by
      calc
        _ = ∑ _ ∈ Ico 1 N, B := sum_congr rfl (fun d hd => ite_eq_left (mem_Ico.mp hd).1)
        _ ≤ _ := by
          rw [sum_const, nsmul_eq_mul, Nat.card_Ico]
          exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.sub_le N 1) hB
    linarith
  have hexpand (x : ℝ) : ‖∑ j ∈ range N, polynomialPhase (f j*x)‖^2 =
      ∑ i ∈ range N, ∑ j ∈ range N, (F i j x).re := by
    let z := ∑ j ∈ range N, polynomialPhase (f j*x)
    have hz : ‖z‖^2 = (z * conj z).re := by
      rw [Complex.mul_conj, Complex.ofReal_re, Complex.sq_norm]
    rw [hz]
    unfold z
    rw [map_sum, sum_mul]
    have sum_re (g : ℕ → ℂ) : (∑ j ∈ range N, g j).re = ∑ j ∈ range N, (g j).re :=
      map_sum Complex.reAddGroupHom g _
    simp_rw [mul_sum, sum_re]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    rw [polynomialPhase_mul_conj, ← sub_mul]
  have hreal (i j : ℕ) : Integrable (fun x => (F i j x).re) cantorMeasure01 := (hint i j).re
  have hre (i : ℕ) : Integrable (fun x => ∑ j ∈ range N, (F i j x).re) cantorMeasure01 :=
    integrable_finsetSum _ (fun j _ => hreal i j)
  change (∫ x, ‖∑ j ∈ range N, polynomialPhase (f j*x)‖^2 ∂cantorMeasure01) ≤ _
  simp_rw [hexpand]
  rw [integral_finsetSum _ (fun i _ => hre i)]
  have hrow (i : ℕ) : (∫ x, ∑ j ∈ range N, (F i j x).re ∂cantorMeasure01) =
      ∑ j ∈ range N, (∫ x, F i j x ∂cantorMeasure01).re := by
    rw [integral_finsetSum _ (fun j _ => hreal i j)]
    exact sum_congr rfl fun j _ => integral_re (hint i j)
  simp_rw [hrow]
  refine (sum_le_sum (fun i _ => sum_le_sum (fun j _ => Complex.re_le_norm _))).trans
    (hkernel.trans ?_)
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hN₁ : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hlinear : (N : ℝ) ≤ (N : ℝ)^(2-ε) := by
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hN₁ (by linarith : 1 ≤ 2-ε)
  dsimp [B]
  have he : (N : ℝ)*(N : ℝ)^(1-ε) = (N : ℝ)^(2-ε) := by
    rw [show 2-ε = 1+(1-ε) by ring, Real.rpow_add hN', Real.rpow_one]
  calc
    _ = (N : ℝ)+2*C*((N : ℝ)*(N : ℝ)^(1-ε)) := by ring
    _ ≤ _ := by rw [he]; linarith

end Normality
