module

public import Normality.FourierIntervalTests
public import Normality.PolynomialWeyl

@[expose] public section

namespace Normality

open Polynomial Finset

private theorem polynomialWeyl_finite_frequencies (P : Polynomial ℝ) (d b : ℕ)
    (hd : P.natDegree = d+1) (hb : 1 < b) {τ : ℝ} (hτ : 0 < τ)
    (S : Finset ℤ) :
    ∃ L η : ℝ, 0 < L ∧ 0 < η ∧ ∀ M N m : ℕ, N ≤ M →
      L ≤ (b : ℝ)^(m/(d+1)) → (b : ℝ)^(m/(d+1)) ≤ η*M →
      ∀ h ∈ S, h ≠ 0 →
        ‖∑ n ∈ range N, fourier h
          ((Int.fract (P.eval (n : ℝ)/(b : ℝ)^m) : ℝ) : UnitAddCircle)‖ ≤ τ*M := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    exact ⟨1, 1, zero_lt_one, zero_lt_one, by simp⟩
  | insert h S hHS ih =>
    obtain ⟨L₁, η₁, hL₁, hη₁, h₁⟩ := ih
    by_cases hh : h = 0
    · refine ⟨L₁, η₁, hL₁, hη₁, ?_⟩
      intro M N m hNM hL hη k hk hk₀
      exact h₁ M N m hNM hL hη k ((mem_insert.mp hk).resolve_left (hh ▸ hk₀)) hk₀
    let Q := Polynomial.C (h : ℝ) * P
    have hQ : Q.natDegree = d+1 := by
      dsimp [Q]
      rwa [natDegree_C_mul (by exact_mod_cast hh)]
    obtain ⟨L₂, η₂, hL₂, hη₂, h₂⟩ := polynomialWeyl_uniform_radix Q d b hQ hb hτ
    refine ⟨max L₁ L₂, min η₁ η₂, hL₁.trans_le (le_max_left _ _), lt_min hη₁ hη₂, ?_⟩
    intro M N m hNM hL hη k hk hk₀
    rcases mem_insert.mp hk with rfl | hk
    · have he (n : ℕ) :
          fourier k ((Int.fract (P.eval (n : ℝ)/(b : ℝ)^m) : ℝ) : UnitAddCircle) =
            polynomialPhase (Q.eval (n : ℝ)/(b : ℝ)^m) := by
        rw [fourier_unitCircle_fract, fourier_coe_apply]
        simp only [Q, eval_mul, eval_C, Complex.ofReal_one, div_one, polynomialPhase]
        congr 1
        push_cast
        ring
      simp_rw [he]
      exact h₂ M N m hNM ((le_max_right _ _).trans hL)
        (hη.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) (Nat.cast_nonneg _)))
    · exact h₁ M N m hNM ((le_max_left _ _).trans hL)
        (hη.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) (Nat.cast_nonneg _))) k hk hk₀

/-- The centered interval count for fractional polynomial values is
uniformly small on prefixes and on the radix scales between the fixed
lower bound and a fixed proportion of the input cutoff. -/
theorem polynomialRadix_prefix_interval_bound (P : Polynomial ℝ) (d b : ℕ)
    (hd : P.natDegree = d+1) (hb : 1 < b) {u v ε : ℝ}
    (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1) (hlen : v < u+1) (hε : 0 < ε) :
    ∃ L η : ℝ, 0 < L ∧ 0 < η ∧ ∀ M N m : ℕ, N ≤ M →
      L ≤ (b : ℝ)^(m/(d+1)) → (b : ℝ)^(m/(d+1)) ≤ η*M →
      |(((range N).filter (fun n : ℕ => Int.fract (P.eval (n : ℝ)/(b : ℝ)^m) ∈
          Set.Ico u v)).card : ℝ) - (v-u)*(N : ℝ)| ≤ ε*M := by
  classical
  obtain ⟨K, τ, hτ, hK⟩ := finite_fourier_tests_control_prefix hu huv hv hlen hε
  let S := Finset.Icc (-(K : ℤ)) (K : ℤ)
  obtain ⟨L, η, hL, hη, h⟩ := polynomialWeyl_finite_frequencies P d b hd hb hτ S
  refine ⟨L, η, hL, hη, ?_⟩
  intro M N m hNM hl he
  apply hK M N hNM _ (fun _ => ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩)
  intro k hk hkK
  apply h M N m hNM hl he k _ hk
  have hb : (k.natAbs : ℤ) ≤ K := by exact_mod_cast hkK
  have h₁ : k ≤ (k.natAbs : ℤ) := Int.le_natAbs
  have h₂ : -k ≤ ((-k).natAbs : ℤ) := Int.le_natAbs
  rw [Int.natAbs_neg] at h₂
  exact mem_Icc.mpr ⟨by omega, h₁.trans hb⟩

end Normality
