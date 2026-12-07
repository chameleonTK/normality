module

public import Normality.R17Construction
public import Normality.FourierIntervalTests

@[expose] public section

/-!
# From window sums to digit-interval counts

Small Weyl sums for all frequencies up to a fixed bound control the number of orbit points in a
fixed interval (`finite_fourier_tests_control_prefix`, R17 Lemma 7).
-/

namespace Normality

open Finset
open scoped ComplexConjugate

theorem polynomialPhase_intCast (n : ℤ) : polynomialPhase n = 1 := by
  unfold polynomialPhase
  rw [show Complex.I * ((2 * Real.pi * (n : ℝ) : ℝ) : ℂ) = n * (2 * Real.pi * Complex.I) by
    push_cast; ring]
  exact Complex.exp_int_mul_two_pi_mul_I n

theorem fourier_coe_eq_polynomialPhase (h : ℤ) (y : ℝ) :
    fourier h (y : UnitAddCircle) = polynomialPhase (h * y) := by
  rw [fourier_coe_apply]
  simp only [polynomialPhase, Complex.ofReal_one, div_one]
  congr 1
  push_cast
  ring

theorem polynomialPhase_fract (h : ℤ) (y : ℝ) :
    polynomialPhase (h * Int.fract y) = polynomialPhase (h * y) := by
  rw [Int.fract, mul_sub, sub_eq_add_neg, polynomialPhase_add,
    show -((h : ℝ) * ⌊y⌋) = ((-(h * ⌊y⌋) : ℤ) : ℝ) by push_cast; ring, polynomialPhase_intCast,
    mul_one]

theorem polynomialPhase_neg (y : ℝ) : polynomialPhase (-y) = conj (polynomialPhase y) := by
  unfold polynomialPhase
  rw [← Complex.exp_conj]
  congr 1
  simp [map_ofNat]

/-- **Counts from window sums.** -/
theorem exists_count_of_window_bounds {u v ε : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1)
    (hlen : v < u + 1)
    (hε : 0 < ε) :
    ∃ K : ℕ, ∃ τ : ℝ, 0 < τ ∧ ∀ (b s ℓ L : ℕ) (x : ℝ), ℓ ≤ L →
      (∀ t : ℕ, 1 ≤ t → t ≤ K →
        ‖∑ j ∈ range ℓ, polynomialPhase ((t : ℝ) * (b : ℝ) ^ (s + j) * x)‖ ≤ τ * L) →
      |(((range ℓ).filter fun j => Int.fract ((b : ℝ) ^ (s + j) * x) ∈ Set.Ico u v).card : ℝ) -
          (v - u) * ℓ| ≤ ε * L := by
  obtain ⟨K, τ, hτ, hK⟩ := finite_fourier_tests_control_prefix hu huv hv hlen hε
  refine ⟨K, τ, hτ, fun b s ℓ L x hℓ hW => ?_⟩
  refine hK L ℓ hℓ (fun n => Int.fract ((b : ℝ) ^ (s + n) * x))
    (fun n => ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩) ?_
  intro h hh hhK
  have hsum : ∑ n ∈ range ℓ, fourier h ((Int.fract ((b : ℝ) ^ (s + n) * x) : ℝ) : UnitAddCircle) =
      ∑ n ∈ range ℓ, polynomialPhase ((h : ℝ) * ((b : ℝ) ^ (s + n) * x)) := by
    refine sum_congr rfl fun n _ => ?_
    rw [fourier_coe_eq_polynomialPhase, polynomialPhase_fract]
  rw [hsum]
  rcases lt_or_gt_of_ne hh with hneg | hpos
  · have ht := hW h.natAbs (by omega) hhK
    have hconj : ∑ n ∈ range ℓ, polynomialPhase ((h : ℝ) * ((b : ℝ) ^ (s + n) * x)) =
        conj (∑ j ∈ range ℓ, polynomialPhase ((h.natAbs : ℝ) * (b : ℝ) ^ (s + j) * x)) := by
      rw [map_sum]
      refine sum_congr rfl fun n _ => ?_
      rw [← polynomialPhase_neg]
      congr 1
      have : ((h.natAbs : ℕ) : ℝ) = -(h : ℝ) := by
        rw [Nat.cast_natAbs, Int.cast_abs, abs_of_neg (by exact_mod_cast hneg)]
      rw [this]; ring
    rw [hconj, Complex.norm_conj]
    exact ht
  · have ht := hW h.natAbs (by omega) hhK
    have : ((h.natAbs : ℕ) : ℝ) = (h : ℝ) := by
      rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast hpos)]
    simp only [this] at ht
    simpa only [mul_assoc] using ht

end Normality
