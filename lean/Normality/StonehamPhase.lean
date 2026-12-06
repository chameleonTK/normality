module

public import Normality.StonehamOrder
public import Normality.FourierCharacters
public import Mathlib.Algebra.Field.GeomSum
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

@[expose] public section

namespace Normality

private theorem circle_nat_div_eq_of_modEq {m a b : ℕ} (hm : 0 < m)
    (h : a ≡ b [MOD m]) :
    (((a : ℝ)/(m : ℝ) : ℝ) : UnitAddCircle) =
      (((b : ℝ)/(m : ℝ) : ℝ) : UnitAddCircle) := by
  obtain ⟨k, hk⟩ := h.dvd
  have hmR : (m : ℝ) ≠ 0 := by positivity
  have he : (b : ℝ) - (a : ℝ) = (m : ℝ) * (k : ℝ) := by exact_mod_cast hk
  have hdiv : (b : ℝ) / m = (a : ℝ) / m + (k : ℝ) := by
    field_simp
    linarith
  rw [← AddCircle.coe_fract ((a : ℝ)/m), ← AddCircle.coe_fract ((b : ℝ)/m),
    hdiv, Int.fract_add_intCast]

private theorem fourier_point_add (h : ℤ) (x y : UnitAddCircle) :
    fourier h (x+y) = fourier h x * fourier h y := by
  simp only [fourier_apply, smul_add, AddCircle.toCircle_add, Circle.coe_mul]

private theorem fourier_point_nsmul (h : ℤ) (x : UnitAddCircle) (t : ℕ) :
    fourier h (t • x) = (fourier h x)^t := by
  induction t with
  | zero => simp
  | succ t ih => rw [succ_nsmul, pow_succ, fourier_point_add, ih]

/-- Within one stride class of a power orbit, the character is a geometric
progression whenever the squared lift modulus is zero in the phase modulus. -/
theorem stoneham_fourier_stride {b L q Q D : ℕ} (hq : 0 < q) (hQ : 0 < Q)
    (hdiv : Q ∣ q) (hlift : b^L = 1+q*D) (h : ℤ) (A r t : ℕ) :
    fourier h (((A*b^(r+t*L) : ℕ) / ((q*Q : ℕ) : ℝ) : ℝ) : UnitAddCircle) =
      fourier h (((A*b^r : ℕ) / ((q*Q : ℕ) : ℝ) : ℝ) : UnitAddCircle) *
        (fourier h (((A*b^r*D : ℕ) / (Q : ℝ) : ℝ) : UnitAddCircle))^t := by
  have hmod : A*b^(r+t*L) ≡ A*b^r*(1+t*q*D) [MOD q*Q] := by
    have hd : q*Q ∣ q^2 := by rw [pow_two]; exact Nat.mul_dvd_mul_left _ hdiv
    rw [pow_add, mul_assoc, mul_comm t L, pow_mul, hlift]
    simpa only [mul_assoc] using ((stoneham_one_add_mul_pow_modEq q D t).of_dvd hd).mul_left (A*b^r)
  have hphase := circle_nat_div_eq_of_modEq (Nat.mul_pos hq hQ) hmod
  rw [hphase]
  have hqR : (q : ℝ) ≠ 0 := by positivity
  have hQR : (Q : ℝ) ≠ 0 := by positivity
  have he : ((A*b^r*(1+t*q*D) : ℕ) / ((q*Q : ℕ) : ℝ) : ℝ) =
      ((A*b^r : ℕ) / ((q*Q : ℕ) : ℝ)) + (t : ℝ) * ((A*b^r*D : ℕ) / (Q : ℝ)) := by
    push_cast
    field_simp
  rw [he, AddCircle.coe_add, fourier_point_add, ← nsmul_eq_mul, AddCircle.coe_nsmul,
    fourier_point_nsmul]

/-- The Fourier sum over one complete return of a nontrivial geometric
progression vanishes. -/
theorem stoneham_fourier_geometric_sum_eq_zero {x : UnitAddCircle} (h : ℤ) {T : ℕ}
    (hone : fourier h x ≠ 1) (hreturn : T • x = 0) :
    (∑ t ∈ Finset.range T, fourier h (t • x)) = 0 := by
  have hp : (fourier h x)^T = 1 := by rw [← fourier_point_nsmul, hreturn, fourier_eval_zero]
  simp_rw [fourier_point_nsmul]
  rw [geom_sum_eq hone, hp, sub_self, zero_div]

/-- A residue at distance at least R from both ends of its modulus has a
geometric denominator bounded away from zero on the scale R/Q. -/
theorem stoneham_fourier_geometric_den_le {Q v R : ℕ} (hQ : 0 < Q) (hv : v < Q)
    (hlow : R ≤ v) (hhigh : R ≤ Q-v) :
    4*(R : ℝ)/(Q : ℝ) ≤ ‖fourier 1 ((v : ℝ)/(Q : ℝ) : UnitAddCircle) - 1‖ := by
  have hQr : 0 < (Q : ℝ) := by positivity
  have hvR : (v : ℝ) < Q := by exact_mod_cast hv
  have hlowR : (R : ℝ) ≤ v := by exact_mod_cast hlow
  have hhighR : (R : ℝ) ≤ (Q : ℝ)-v := by
    have hadd : (R : ℝ) + (v : ℝ) ≤ Q := by exact_mod_cast (show R+v ≤ Q by omega)
    linarith
  rw [fourier_coe_apply, Complex.ofReal_one, div_one, Int.cast_one, mul_one]
  have he : (2 : ℂ) * ↑Real.pi * Complex.I * (↑((v : ℝ) / (Q : ℝ)) : ℂ) =
      Complex.I * (↑(2*Real.pi*(v : ℝ)/(Q : ℝ)) : ℂ) := by push_cast; ring
  rw [he, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs]
  have hhalf : (2*Real.pi*(v : ℝ)/(Q : ℝ))/2 = Real.pi*(v : ℝ)/(Q : ℝ) := by ring
  rw [hhalf]
  have harg : 0 ≤ Real.pi*(v : ℝ)/(Q : ℝ) := by positivity
  have hp : 0 < Real.pi := Real.pi_pos
  apply le_trans _ (le_abs_self _)
  by_cases hsmall : 2*(v : ℝ) ≤ Q
  · have hangle : Real.pi*(v : ℝ)/(Q : ℝ) ≤ Real.pi/2 := by
      apply (div_le_iff₀ hQr).2
      nlinarith [mul_le_mul_of_nonneg_left hsmall hp.le]
    have hs := Real.mul_le_sin harg hangle
    have he : 2/Real.pi * (Real.pi*(v : ℝ)/(Q : ℝ)) = 2*(v : ℝ)/(Q : ℝ) := by
      field_simp
    rw [he] at hs
    have hle := div_le_div_of_nonneg_right hlowR hQr.le
    simp only [mul_div_assoc] at hs ⊢
    linarith
  · have hangle : Real.pi - Real.pi*(v : ℝ)/(Q : ℝ) ≤ Real.pi/2 := by
      have hle : Real.pi/2 ≤ Real.pi*(v : ℝ)/(Q : ℝ) := by
        apply (le_div_iff₀ hQr).2
        nlinarith [mul_le_mul_of_nonneg_left (le_of_not_ge hsmall) hp.le]
      linarith
    have hangle₀ : 0 ≤ Real.pi - Real.pi*(v : ℝ)/(Q : ℝ) := by
      apply sub_nonneg.mpr
      exact (div_le_iff₀ hQr).2 (mul_le_mul_of_nonneg_left hvR.le hp.le)
    have hs := Real.mul_le_sin hangle₀ hangle
    rw [Real.sin_pi_sub] at hs
    have he : 2/Real.pi * (Real.pi - Real.pi*(v : ℝ)/(Q : ℝ)) = 2*((Q : ℝ)-v)/(Q : ℝ) := by
      field_simp
    rw [he] at hs
    have hle := div_le_div_of_nonneg_right hhighR hQr.le
    simp only [mul_div_assoc] at hs ⊢
    linarith

theorem stoneham_fourier_nat_ratio (H a Q : ℕ) (hQ : 0 < Q) :
    fourier (H : ℤ) ((a : ℝ)/(Q : ℝ) : UnitAddCircle) =
      fourier 1 ((((H*a)%Q : ℕ) : ℝ)/(Q : ℝ) : UnitAddCircle) := by
  have hm := circle_nat_div_eq_of_modEq hQ (Nat.mod_modEq (H*a) Q)
  rw [hm, fourier_coe_apply, fourier_coe_apply, Complex.ofReal_one, div_one, div_one]
  push_cast
  congr 1
  ring

theorem stoneham_norm_geometric_sum_le {Q v R T : ℕ} (hQ : 0 < Q) (hv : v < Q)
    (hR : 0 < R) (hlow : R ≤ v) (hhigh : R ≤ Q-v) :
    ‖∑ t ∈ Finset.range T, (fourier 1 ((v : ℝ)/(Q : ℝ) : UnitAddCircle))^t‖ ≤
      (Q : ℝ) / (2 * (R : ℝ)) := by
  let z := fourier 1 ((v : ℝ)/(Q : ℝ) : UnitAddCircle)
  have hz : ‖z‖ = 1 := Circle.norm_coe _
  have hden := stoneham_fourier_geometric_den_le hQ hv hlow hhigh
  have hdenPos : 0 < ‖z-1‖ := (by positivity : 0 < 4*(R : ℝ)/(Q : ℝ)).trans_le hden
  have hz1 : z ≠ 1 := by intro he; simp [he] at hdenPos
  have hnum : ‖z^T-1‖ ≤ 2 := by
    calc
      _ ≤ ‖z^T‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = _ := by rw [norm_pow, hz]; norm_num
  change ‖∑ t ∈ Finset.range T, z^t‖ ≤ _
  rw [geom_sum_eq hz1, norm_div]
  calc
    _ ≤ 2 / (4*(R : ℝ)/(Q : ℝ)) :=
      div_le_div_of_nonneg_right hnum hdenPos.le |>.trans
        (div_le_div_of_nonneg_left (by norm_num) (by positivity) hden)
    _ = _ := by field_simp; ring

end Normality
