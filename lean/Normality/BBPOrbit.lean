module

public import Normality.BBP
public import Normality.PerturbedOrbit

@[expose] public section

/-! # The BBP forcing and the multiplication orbit of π -/

namespace Normality

open Filter
open scoped Topology

/-- The cancellation in the BBP coefficient gives a quadratic decay bound. -/
theorem bbpCoefficient_bounds {j : ℝ} (hj : 1 ≤ j) :
    0 ≤ bbpCoefficient j ∧ bbpCoefficient j ≤ 1 / j^2 := by
  have hj₀ : 0 < j := zero_lt_one.trans_le hj
  rw [bbpCoefficient_eq_ratPoly j hj₀.le]
  have hden : 0 < 15 + 194*j + 712*j^2 + 1024*j^3 + 512*j^4 := by positivity
  refine ⟨by positivity, (div_le_div_iff₀ hden (sq_pos_of_ne_zero hj₀.ne')).2 ?_⟩
  have hj2 : j ≤ j^2 := by nlinarith [mul_nonneg hj₀.le (sub_nonneg.mpr hj)]
  calc
    (47 + 151*j + 120*j^2) * j^2 ≤ (512*j^2) * j^2 :=
      mul_le_mul_of_nonneg_right (by nlinarith) (sq_nonneg j)
    _ = 512*j^4 := by ring
    _ ≤ 1 * (15 + 194*j + 712*j^2 + 1024*j^3 + 512*j^4) := by
      rw [one_mul]
      linarith [show 0 ≤ 15 + 194*j + 712*j^2 + 1024*j^3 by positivity]

theorem tendsto_bbpCoefficient : Tendsto (fun j : ℕ => bbpCoefficient j) atTop (𝓝 0) := by
  have h := (eventually_ge_atTop (1 : ℕ)).mono (fun j hj =>
    bbpCoefficient_bounds (show (1 : ℝ) ≤ j by exact_mod_cast hj))
  refine squeeze_zero' (h.mono (fun _ hj => hj.1)) (h.mono (fun _ hj => hj.2)) ?_
  simpa only [one_div, inv_pow, zero_pow (by decide : 2 ≠ 0)] using
    (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).pow 2

/-- The BBP coefficient shifted to the recurrence index, so that its
first occurrence carries the original BBP weight `16^0`. -/
noncomputable def bbpForcing (n : ℕ) : ℝ :=
  16 * bbpCoefficient (n - 1 : ℕ)

theorem tendsto_bbpForcing : Tendsto bbpForcing atTop (𝓝 0) := by
  apply (tendsto_add_atTop_iff_nat 1).1
  simpa only [bbpForcing, Nat.add_sub_cancel, mul_zero] using tendsto_bbpCoefficient.const_mul 16

theorem forcingTail_bbpForcing_zero : forcingTail 16 bbpForcing 0 = Real.pi := by
  unfold forcingTail
  convert hasSum_bbp_pi.tsum_eq using 1
  apply tsum_congr
  intro n
  simp only [zero_add, bbpForcing, Nat.add_sub_cancel, Nat.cast_ofNat, one_div, pow_succ']
  ring

/-- The explicit BBP recurrence starting at zero is asymptotic to the
base-16 multiplication orbit of π. -/
theorem tendsto_dist_bbp_forcedCircleOrbit :
    Tendsto (fun n => dist (forcedCircleOrbit 16 bbpForcing 0 n)
      (16 ^ n • (Real.pi : UnitAddCircle))) atTop (𝓝 0) := by
  simpa only [encodedCirclePoint, forcingTail_bbpForcing_zero, zero_add] using
    tendsto_dist_forcedCircleOrbit (b := 16) (by decide) tendsto_bbpForcing 0

/-- Equidistribution of the specific BBP recurrence is equivalent to
equidistribution of the base-16 orbit of π on the circle. -/
theorem isUniformlyDistributedCircle_bbp_iff :
    isUniformlyDistributedCircle (forcedCircleOrbit 16 bbpForcing 0) ↔
      isUniformlyDistributedCircle (fun n => 16 ^ n • (Real.pi : UnitAddCircle)) := by
  simpa only [encodedCirclePoint, forcingTail_bbpForcing_zero, zero_add] using
    isUniformlyDistributedCircle_forcedCircleOrbit_iff (b := 16) (by decide) tendsto_bbpForcing 0

end Normality
