module

public import Normality.BluhmBump

@[expose] public section

/-!
# T22 · Decay of the coefficients of Bluhm's bump (Bluhm (1998), (4), third bound)

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

For `n ≠ 0`, two integrations by parts on `[-R, R]` give `cₙ = (k²)⁻¹ ∫ F_R'' e(nx)` with
`k = -2πin`. Here `F_R(±R) = F_R'(±R) = 0`, and on `[-R, R]` we have
`|F_R''| ≤ (15/2) R⁻³`. Hence

* `norm_bluhmBumpCoeff_le`: `‖cₙ‖ ≤ 15 / (4π² n² R²)`;
* `norm_bluhmBumpCoeff_le_inv_sq`: `‖cₙ‖ ≤ 1 / (n² R²)`, Bluhm's stated bound.

Only interval integration by parts is used, because `F_R` is `C¹` but not `C²` at `±R`.
-/

namespace Normality

open Real

/-- `F_R'` on the support. -/
noncomputable def bluhmBumpDeriv (R x : ℝ) : ℝ :=
  15 / 16 * (R ^ 5)⁻¹ * (-4 * R ^ 2 * x + 4 * x ^ 3)

/-- `F_R''` on the support. -/
noncomputable def bluhmBumpDeriv2 (R x : ℝ) : ℝ :=
  15 / 16 * (R ^ 5)⁻¹ * (-4 * R ^ 2 + 12 * x ^ 2)

theorem hasDerivAt_bluhmBumpPoly (R x : ℝ) :
    HasDerivAt (bluhmBumpPoly R) (bluhmBumpDeriv R x) x := by
  have h := ((((hasDerivAt_pow 2 x).const_mul (-2 * R ^ 2)).add
    (hasDerivAt_pow 4 x)).const_add (R ^ 4)).const_mul (15 / 16 * (R ^ 5)⁻¹)
  convert h using 1
  · funext y
    simp only [bluhmBumpPoly, Pi.add_apply]
    ring
  · rw [bluhmBumpDeriv]
    simp only [show (2 : ℕ) - 1 = 1 from rfl, show (3 : ℕ) - 1 = 2 from rfl,
      show (4 : ℕ) - 1 = 3 from rfl, show (5 : ℕ) - 1 = 4 from rfl, Nat.cast_ofNat, pow_one,
      mul_one]
    ring

theorem hasDerivAt_bluhmBumpDeriv (R x : ℝ) :
    HasDerivAt (bluhmBumpDeriv R) (bluhmBumpDeriv2 R x) x := by
  have h := (((hasDerivAt_id x).const_mul (-4 * R ^ 2)).add
    ((hasDerivAt_pow 3 x).const_mul 4)).const_mul (15 / 16 * (R ^ 5)⁻¹)
  convert h using 1
  · funext y
    simp only [bluhmBumpDeriv, Pi.add_apply, id]
    try ring
  · rw [bluhmBumpDeriv2]
    simp only [show (2 : ℕ) - 1 = 1 from rfl, show (3 : ℕ) - 1 = 2 from rfl,
      show (4 : ℕ) - 1 = 3 from rfl, show (5 : ℕ) - 1 = 4 from rfl, Nat.cast_ofNat, pow_one,
      mul_one]
    ring

theorem bluhmBumpPoly_endpoints (R : ℝ) :
    bluhmBumpPoly R R = 0 ∧ bluhmBumpPoly R (-R) = 0 := by
  constructor <;> simp [bluhmBumpPoly]

theorem bluhmBumpDeriv_endpoints (R : ℝ) :
    bluhmBumpDeriv R R = 0 ∧ bluhmBumpDeriv R (-R) = 0 := by
  constructor <;> (simp only [bluhmBumpDeriv]; ring)

/-- The phase `x ↦ e(-nx) = exp(-2πinx)`. -/
noncomputable def bluhmPhase (n : ℤ) (x : ℝ) : ℂ :=
  Complex.exp (((-2 * π * (n : ℝ) * x : ℝ) : ℂ) * Complex.I)

/-- The frequency factor `k = -2πin`. -/
noncomputable def bluhmFreq (n : ℤ) : ℂ := ((-2 * π * (n : ℝ) : ℝ) : ℂ) * Complex.I

theorem bluhmBumpCoeff_eq (R : ℝ) (n : ℤ) :
    bluhmBumpCoeff R n = ∫ x in (-R)..R, (bluhmBumpPoly R x : ℂ) * bluhmPhase n x := rfl

theorem norm_bluhmPhase (n : ℤ) (x : ℝ) : ‖bluhmPhase n x‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

theorem continuous_bluhmPhase (n : ℤ) : Continuous (bluhmPhase n) := by
  unfold bluhmPhase
  fun_prop

theorem bluhmFreq_ne_zero {n : ℤ} (hn : n ≠ 0) : bluhmFreq n ≠ 0 := by
  unfold bluhmFreq
  refine mul_ne_zero (Complex.ofReal_ne_zero.mpr ?_) Complex.I_ne_zero
  exact mul_ne_zero (mul_ne_zero (by norm_num) pi_ne_zero) (Int.cast_ne_zero.mpr hn)

theorem norm_bluhmFreq (n : ℤ) : ‖bluhmFreq n‖ = 2 * π * |(n : ℝ)| := by
  unfold bluhmFreq
  rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_mul,
    abs_mul, abs_of_pos pi_pos]
  norm_num

theorem hasDerivAt_bluhmPhase (n : ℤ) (x : ℝ) :
    HasDerivAt (bluhmPhase n) (bluhmFreq n * bluhmPhase n x) x := by
  have h1 : HasDerivAt (fun y : ℝ => ((-2 * π * (n : ℝ) * y : ℝ) : ℂ))
      ((-2 * π * (n : ℝ) : ℝ) : ℂ) x := by
    have := ((hasDerivAt_id x).const_mul (-2 * π * (n : ℝ))).ofReal_comp
    simpa using this
  have h2 := (h1.mul_const Complex.I).cexp
  convert h2 using 1
  · rfl
  · simp only [bluhmFreq, bluhmPhase]
    ring

theorem hasDerivAt_bluhmPhase_div {n : ℤ} (hn : n ≠ 0) (x : ℝ) :
    HasDerivAt (fun y => bluhmPhase n y / bluhmFreq n) (bluhmPhase n x) x := by
  have h := (hasDerivAt_bluhmPhase n x).div_const (bluhmFreq n)
  convert h using 1
  exact (mul_div_cancel_left₀ _ (bluhmFreq_ne_zero hn)).symm

/-- One integration by parts with vanishing boundary terms:
`∫ u e = -(∫ u' e) / k` when `u(±R) = 0`. -/
theorem integral_mul_bluhmPhase_ibp {n : ℤ} (hn : n ≠ 0) {R : ℝ} {u u' : ℝ → ℝ}
    (hu : ∀ x, HasDerivAt u (u' x) x) (hu' : Continuous u')
    (hR : u R = 0) (hmR : u (-R) = 0) :
    ∫ x in (-R)..R, (u x : ℂ) * bluhmPhase n x =
      -((∫ x in (-R)..R, (u' x : ℂ) * bluhmPhase n x) / bluhmFreq n) := by
  have hibp := intervalIntegral.integral_mul_deriv_eq_deriv_mul (a := -R) (b := R)
    (u := fun x => (u x : ℂ)) (u' := fun x => (u' x : ℂ))
    (v := fun x => bluhmPhase n x / bluhmFreq n) (v' := fun x => bluhmPhase n x)
    (fun x _ => (hu x).ofReal_comp) (fun x _ => hasDerivAt_bluhmPhase_div hn x)
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (continuous_bluhmPhase n) _ _)
  rw [hibp]
  simp only [hR, hmR, Complex.ofReal_zero, zero_mul, sub_self, zero_sub]
  congr 1
  simp_rw [← mul_div_assoc]
  exact intervalIntegral.integral_div _ _

/-- **Bluhm (4), decay.** For `n ≠ 0` and `R > 0`, `‖cₙ‖ ≤ 15 / (4π² n² R²)`. -/
theorem norm_bluhmBumpCoeff_le {R : ℝ} (hR : 0 < R) {n : ℤ} (hn : n ≠ 0) :
    ‖bluhmBumpCoeff R n‖ ≤ 15 / (4 * π ^ 2 * (n : ℝ) ^ 2 * R ^ 2) := by
  have hR0 : R ≠ 0 := hR.ne'
  have hk := bluhmFreq_ne_zero hn
  have e1 := integral_mul_bluhmPhase_ibp hn (u := bluhmBumpPoly R) (u' := bluhmBumpDeriv R)
    (R := R) (hasDerivAt_bluhmBumpPoly R) (by unfold bluhmBumpDeriv; fun_prop)
    (bluhmBumpPoly_endpoints R).1 (bluhmBumpPoly_endpoints R).2
  have e2 := integral_mul_bluhmPhase_ibp hn (u := bluhmBumpDeriv R) (u' := bluhmBumpDeriv2 R)
    (R := R) (hasDerivAt_bluhmBumpDeriv R) (by unfold bluhmBumpDeriv2; fun_prop)
    (bluhmBumpDeriv_endpoints R).1 (bluhmBumpDeriv_endpoints R).2
  have hc : bluhmBumpCoeff R n = (∫ x in (-R)..R, (bluhmBumpDeriv2 R x : ℂ) * bluhmPhase n x) / (bluhmFreq n * bluhmFreq n) := by
    rw [bluhmBumpCoeff_eq, e1, e2]
    field_simp
    try ring
  -- Pointwise bound on the second-derivative integrand.
  have hpt : ∀ x ∈ Set.uIoc (-R) R,
      ‖(bluhmBumpDeriv2 R x : ℂ) * bluhmPhase n x‖ ≤ 15 / 2 * (R ^ 3)⁻¹ := by
    intro x hx
    have hxsq : x ^ 2 ≤ R ^ 2 := by
      rcases Set.mem_uIoc.mp hx with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> nlinarith
    rw [norm_mul, norm_bluhmPhase, mul_one, Complex.norm_real, Real.norm_eq_abs]
    unfold bluhmBumpDeriv2
    have hA : (0 : ℝ) < 15 / 16 * (R ^ 5)⁻¹ := by positivity
    rw [abs_mul, abs_of_pos hA]
    have ht : |-4 * R ^ 2 + 12 * x ^ 2| ≤ 8 * R ^ 2 := by
      rw [abs_le]
      constructor <;> nlinarith [sq_nonneg x, sq_nonneg R]
    calc _ ≤ 15 / 16 * (R ^ 5)⁻¹ * (8 * R ^ 2) := mul_le_mul_of_nonneg_left ht hA.le
      _ = 15 / 2 * (R ^ 3)⁻¹ := by field_simp; try ring
  have hI2 : ‖(∫ x in (-R)..R, (bluhmBumpDeriv2 R x : ℂ) * bluhmPhase n x)‖ ≤ 15 * (R ^ 2)⁻¹ := by
    have := intervalIntegral.norm_integral_le_of_norm_le_const hpt
    rw [show R - -R = 2 * R by ring, abs_of_pos (show (0 : ℝ) < 2 * R by linarith)] at this
    calc ‖(∫ x in (-R)..R, (bluhmBumpDeriv2 R x : ℂ) * bluhmPhase n x)‖ ≤ 15 / 2 * (R ^ 3)⁻¹ * (2 * R) := this
      _ = 15 * (R ^ 2)⁻¹ := by field_simp; try ring
  have hkk : ‖bluhmFreq n‖ * ‖bluhmFreq n‖ = 4 * π ^ 2 * (n : ℝ) ^ 2 := by
    rw [norm_bluhmFreq]
    calc 2 * π * |(n : ℝ)| * (2 * π * |(n : ℝ)|) = 4 * π ^ 2 * (|(n : ℝ)| * |(n : ℝ)|) := by
          ring
      _ = 4 * π ^ 2 * (n : ℝ) ^ 2 := by rw [abs_mul_abs_self]; ring
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hpi0 : π ≠ 0 := pi_ne_zero
  have hpos : 0 < 4 * π ^ 2 * (n : ℝ) ^ 2 := by positivity
  rw [hc, norm_div, norm_mul, hkk]
  calc ‖(∫ x in (-R)..R, (bluhmBumpDeriv2 R x : ℂ) * bluhmPhase n x)‖ / (4 * π ^ 2 * (n : ℝ) ^ 2) ≤
      15 * (R ^ 2)⁻¹ / (4 * π ^ 2 * (n : ℝ) ^ 2) :=
        div_le_div_of_nonneg_right hI2 hpos.le
    _ = 15 / (4 * π ^ 2 * (n : ℝ) ^ 2 * R ^ 2) := by field_simp

/-- **Bluhm (4), decay, as stated:** `‖cₙ‖ ≤ 1 / (n² R²)` for `n ≠ 0`. -/
theorem norm_bluhmBumpCoeff_le_inv_sq {R : ℝ} (hR : 0 < R) {n : ℤ} (hn : n ≠ 0) :
    ‖bluhmBumpCoeff R n‖ ≤ 1 / ((n : ℝ) ^ 2 * R ^ 2) := by
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hD : 0 < (n : ℝ) ^ 2 * R ^ 2 := by positivity
  refine (norm_bluhmBumpCoeff_le hR hn).trans ?_
  rw [div_le_div_iff₀ (by positivity) hD]
  have hpi : (15 : ℝ) ≤ 4 * π ^ 2 := by nlinarith [pi_gt_three]
  nlinarith

end Normality
