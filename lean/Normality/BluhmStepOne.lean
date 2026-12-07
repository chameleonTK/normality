module

public import Normality.BluhmBumpDecay
public import Normality.BluhmPrimes

@[expose] public section

/-!
# T22 · Bluhm's Step 1: coefficient bounds for `g_M` (Bluhm (1998), (5), (8), (9))

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

Bluhm's density is `g_M = (#P_M)⁻¹ ∑_{p ∈ P_M} F_R(p x)` (1-periodic). Its Fourier
coefficients are given by (5): `ĝ_M(k) = (#P_M)⁻¹ ∑_{p ∈ P_M, p ∣ k} c_{k/p}`. Here
`bluhmGCoeff` takes (5) as the definition. That (5) gives the Fourier coefficients of the
periodic function `g_M` is a separate analytic obligation, recorded in the T22 note.
`P_M` uses primes in `[M, 4M)` (see `BluhmPrimes.lean`). Proved here:

* `norm_bluhmGCoeff_le_count`: `‖ĝ_M(k)‖ ≤ #{p ∈ P_M : p ∣ k} / #P_M` (from `|c_m| ≤ 1`);
* `pow_card_bluhmPrimes_dvd_le`: `M ^ #{p ∈ P_M : p ∣ k} ≤ |k|` for `k ≠ 0` (Bluhm (8));
* `norm_bluhmGCoeff_le_decay`: `‖ĝ_M(k)‖ ≤ #{p ∣ k}/#P_M · 16M²/(k²R²)` for `k ≠ 0`
  (Bluhm (9), with `4M` in place of `2M`).
-/

namespace Normality

open Real

/-- The primes used at scale `M`: `M ≤ p < 4M`. -/
def bluhmPrimes (M : ℕ) : Finset ℕ := (Finset.Ico M (4 * M)).filter Nat.Prime

/-- Bluhm (5) as a definition:
`ĝ_M(k) = (#P_M)⁻¹ ∑_{p ∈ P_M} [p ∣ k] c_{k/p}`. -/
noncomputable def bluhmGCoeff (R : ℝ) (M : ℕ) (k : ℤ) : ℂ :=
  ((bluhmPrimes M).card : ℂ)⁻¹ *
    ∑ p ∈ bluhmPrimes M, if (p : ℤ) ∣ k then bluhmBumpCoeff R (k / p) else 0

/-- A uniform bound `B` on the contributing bump coefficients bounds `ĝ_M(k)`. -/
theorem norm_bluhmGCoeff_le_of_bound {R : ℝ} {M : ℕ} {k : ℤ} {B : ℝ}
    (hB : ∀ p ∈ bluhmPrimes M, (p : ℤ) ∣ k → ‖bluhmBumpCoeff R (k / p)‖ ≤ B) :
    ‖bluhmGCoeff R M k‖ ≤ ((bluhmPrimes M).card : ℝ)⁻¹ *
      (((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k).card * B) := by
  unfold bluhmGCoeff
  rw [norm_mul, norm_inv, Complex.norm_natCast]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  calc ‖∑ p ∈ bluhmPrimes M, if (p : ℤ) ∣ k then bluhmBumpCoeff R (k / p) else 0‖
      ≤ ∑ p ∈ bluhmPrimes M, ‖if (p : ℤ) ∣ k then bluhmBumpCoeff R (k / p) else 0‖ :=
        norm_sum_le _ _
    _ ≤ ∑ p ∈ bluhmPrimes M, (if (p : ℤ) ∣ k then B else 0) := by
        apply Finset.sum_le_sum
        intro p hp
        split_ifs with h
        · exact hB p hp h
        · simp
    _ = ((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k).card * B := by
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]

/-- **Step 1, divisor count.** `‖ĝ_M(k)‖ ≤ #{p ∈ P_M : p ∣ k} / #P_M`. -/
theorem norm_bluhmGCoeff_le_count {R : ℝ} (hR : 0 < R) (M : ℕ) (k : ℤ) :
    ‖bluhmGCoeff R M k‖ ≤ ((bluhmPrimes M).card : ℝ)⁻¹ *
      ((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k).card := by
  have h := norm_bluhmGCoeff_le_of_bound (R := R) (M := M) (k := k) (B := 1)
    (fun p _ _ => norm_bluhmBumpCoeff_le_one hR _)
  simpa only [mul_one] using h

/-- **Bluhm (8) for `P_M`.** For `k ≠ 0` and `M ≥ 1`, `M ^ #{p ∈ P_M : p ∣ k} ≤ |k|`. -/
theorem pow_card_bluhmPrimes_dvd_le {M : ℕ} (hM : 1 ≤ M) {k : ℤ} (hk : k ≠ 0) :
    M ^ ((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k).card ≤ k.natAbs := by
  have hK : 0 < k.natAbs := Int.natAbs_pos.mpr hk
  have hsub : ((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k) ⊆
      (Finset.range (k.natAbs + 1)).filter fun p : ℕ => p.Prime ∧ M ≤ p ∧ p ∣ k.natAbs := by
    intro p hp
    obtain ⟨hpP, hpk⟩ := Finset.mem_filter.mp hp
    obtain ⟨hpI, hprime⟩ := Finset.mem_filter.mp hpP
    have hpk' : p ∣ k.natAbs := Int.ofNat_dvd_left.mp hpk
    have hple : p ≤ k.natAbs := Nat.le_of_dvd hK hpk'
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hprime, ?_, hpk'⟩
    exact (Finset.mem_Ico.mp hpI).1
  calc M ^ ((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k).card
      ≤ M ^ ((Finset.range (k.natAbs + 1)).filter
          fun p : ℕ => p.Prime ∧ M ≤ p ∧ p ∣ k.natAbs).card :=
        Nat.pow_le_pow_right hM (Finset.card_le_card hsub)
    _ ≤ k.natAbs := pow_card_primes_ge_dvd_le hK

/-- **Step 1, decay (Bluhm (9)).** For `k ≠ 0`, every contributing coefficient has index
`|k/p| ≥ |k|/(4M)`, so `‖ĝ_M(k)‖ ≤ #{p ∣ k}/#P_M · 16M²/(k²R²)`. -/
theorem norm_bluhmGCoeff_le_decay {R : ℝ} (hR : 0 < R) (M : ℕ) {k : ℤ} (hk : k ≠ 0) :
    ‖bluhmGCoeff R M k‖ ≤ ((bluhmPrimes M).card : ℝ)⁻¹ *
      (((bluhmPrimes M).filter fun p : ℕ => (p : ℤ) ∣ k).card *
        (16 * (M : ℝ) ^ 2 / ((k : ℝ) ^ 2 * R ^ 2))) := by
  apply norm_bluhmGCoeff_le_of_bound
  intro p hp hpk
  obtain ⟨hpI, hprime⟩ := Finset.mem_filter.mp hp
  have hp4 : (p : ℝ) < 4 * M := by exact_mod_cast (Finset.mem_Ico.mp hpI).2
  have hp0 : (p : ℝ) ≠ 0 := by exact_mod_cast hprime.ne_zero
  have hp0' : ((p : ℤ) : ℝ) ≠ 0 := by exact_mod_cast hprime.ne_zero
  have hk' : (k : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hk
  have hR0 : R ≠ 0 := hR.ne'
  have hq : k / (p : ℤ) ≠ 0 := by
    intro h0
    have := Int.ediv_mul_cancel hpk
    rw [h0, zero_mul] at this
    exact hk this.symm
  refine (norm_bluhmBumpCoeff_le_inv_sq hR hq).trans ?_
  have hcast : ((k / (p : ℤ) : ℤ) : ℝ) = (k : ℝ) / p := by
    rw [Int.cast_div hpk hp0', Int.cast_natCast]
  rw [hcast]
  have heq : 1 / (((k : ℝ) / p) ^ 2 * R ^ 2) = (p : ℝ) ^ 2 / ((k : ℝ) ^ 2 * R ^ 2) := by
    field_simp
  rw [heq]
  have hp2 : (p : ℝ) ^ 2 ≤ 16 * (M : ℝ) ^ 2 := by
    have hp00 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
    nlinarith
  exact div_le_div_of_nonneg_right hp2 (by positivity)

end Normality
