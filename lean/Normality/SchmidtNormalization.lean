module

public import Normality.SchmidtPrimePowers

@[expose] public section

namespace Normality

/-- After stripping the maximal whole power of the radix from an
integer, at least one radix prime has bounded residual valuation. -/
theorem schmidt_exists_bounded_valuation {s n : ℕ} (hs : 1 < s) (hn : n ≠ 0) :
    ∃ p : ℕ, p.Prime ∧ p ∣ s ∧
      padicValNat p (n.divMaxPow s) < padicValNat p s := by
  let u := n.divMaxPow s
  have hu : u ≠ 0 := by
    intro h
    have he := Nat.divMaxPow_mul_pow_padicValNat s n
    change u*s^padicValNat s n = n at he
    simp [h] at he
    exact hn he.symm
  have hnd : ¬ s ∣ u := Nat.not_dvd_divMaxPow hs hn
  by_contra! h
  apply hnd
  apply (Nat.factorization_le_iff_dvd (by omega : s ≠ 0) hu).mp
  intro p
  by_cases hp : p.Prime
  · by_cases hd : p ∣ s
    · simpa only [Nat.factorization_def _ hp] using h p hp hd
    · rw [Nat.factorization_def _ hp, padicValNat.eq_zero_of_not_dvd hd]
      exact Nat.zero_le _
  · rw [Nat.factorization_eq_zero_of_not_prime _ hp]
    exact Nat.zero_le _

/-- With a minimizing prime identified, the number of stripped radix
powers is the quotient of the original valuation by the radix exponent. -/
theorem schmidt_strip_count_eq_prime_quotient {s n p : ℕ} (hs : 1 < s) (hn : n ≠ 0)
    (hp : p.Prime) (hps : p ∣ s)
    (hmin : padicValNat p (n.divMaxPow s) < padicValNat p s) :
    padicValNat s n = padicValNat p n / padicValNat p s := by
  let : Fact p.Prime := ⟨hp⟩
  let u := n.divMaxPow s
  have hu : u ≠ 0 := by
    intro h
    have he := Nat.divMaxPow_mul_pow_padicValNat s n
    change u*s^padicValNat s n = n at he
    simp [h] at he
    exact hn he.symm
  have he : 0 < padicValNat p s := (padicValNat_dvd_iff_le (by omega : s ≠ 0)).mp
    (by simpa using hps)
  have heq := congrArg (padicValNat p) (Nat.divMaxPow_mul_pow_padicValNat s n)
  change padicValNat p (u*s^padicValNat s n) = _ at heq
  rw [padicValNat.mul hu (pow_ne_zero _ (by omega)), padicValNat.pow] at heq
  rw [← heq, Nat.mul_comm (padicValNat s n), Nat.add_mul_div_left _ _ he, Nat.div_eq_of_lt hmin, zero_add]

/-- In one residue class for the index, repeated occurrence of the
same minimizing prime makes normalized values a rational progression. -/
theorem schmidt_normalized_progression_step {s r l p n f j : ℕ}
    (hs : 1 < s) (hr : 0 < r) (hl : 0 < l)
    (hp : p.Prime) (hps : p ∣ s)
    (h₀ : padicValNat p ((l*r^n).divMaxPow s) < padicValNat p s)
    (h₁ : padicValNat p ((l*r^(n+(padicValNat p s*f)*j)).divMaxPow s) < padicValNat p s) :
    ((l*r^(n+(padicValNat p s*f)*j)).divMaxPow s)*((s.divMaxPow p)^(padicValNat p r*f))^j =
      ((l*r^n).divMaxPow s)*((r.divMaxPow p)^(padicValNat p s*f))^j := by
  let : Fact p.Prime := ⟨hp⟩
  let e := padicValNat p s
  let d := padicValNat p r
  let m := n+(e*f)*j
  let T := padicValNat s (l*r^n)
  let U := (l*r^n).divMaxPow s
  let V := (l*r^m).divMaxPow s
  have hs₀ : 0 < s := by omega
  have he : 0 < e := (padicValNat_dvd_iff_le hs₀.ne').mp (by simpa using hps)
  have ht : padicValNat s (l*r^m) = T+d*f*j := by
    rw [schmidt_strip_count_eq_prime_quotient hs (by positivity) hp hps h₁,
      show T = padicValNat p (l*r^n)/e from
        schmidt_strip_count_eq_prime_quotient hs (by positivity) hp hps h₀,
      pow_add, ← mul_assoc,
      padicValNat.mul (by positivity) (pow_ne_zero _ hr.ne'), padicValNat.pow]
    change (padicValNat p (l*r^n)+(e*f*j)*d)/e = padicValNat p (l*r^n)/e+d*f*j
    rw [show (e*f*j)*d = e*(d*f*j) by ring, Nat.add_mul_div_left _ _ he]
  have hU := Nat.divMaxPow_mul_pow_padicValNat s (l*r^n)
  have hV := Nat.divMaxPow_mul_pow_padicValNat s (l*r^m)
  change U*s^T = _ at hU
  change V*s^(padicValNat s (l*r^m)) = l*r^m at hV
  rw [ht, pow_add, show m = n+(e*f)*j from rfl, pow_add, ← mul_assoc] at hV
  rw [← mul_assoc, ← hU] at hV
  have hV' : V*s^(d*f*j) = U*r^(e*f*j) := by
    apply Nat.mul_right_cancel (pow_pos hs₀ T)
    calc
      _ = (V*s^T)*s^(d*f*j) := by ring
      _ = _ := hV.trans (by ring)
  have hrp : r^(e*f*j) = (r.divMaxPow p)^(e*f*j)*p^(d*(e*f*j)) := by
    rw [pow_mul p, ← mul_pow, Nat.divMaxPow_mul_pow_padicValNat]
  have hsp : s^(d*f*j) = (s.divMaxPow p)^(d*f*j)*p^(e*(d*f*j)) := by
    rw [pow_mul p, ← mul_pow, Nat.divMaxPow_mul_pow_padicValNat]
  rw [hrp, hsp, show e*(d*f*j) = d*(e*f*j) by ring, ← mul_assoc, ← mul_assoc] at hV'
  change V*((s.divMaxPow p)^(d*f))^j = U*((r.divMaxPow p)^(e*f))^j
  rw [← pow_mul, ← pow_mul]
  apply Nat.mul_right_cancel (pow_pos hp.pos (d*(e*f)*j))
  exact hV'.trans (by ring)

/-- A low remainder that stays below the block boundary under
multiplication leaves the entire higher quotient unchanged. -/
theorem schmidt_zero_run_high_quotient {Y S R u : ℕ}
    (hS : 0 < S) (hR : R*u < S) :
    ((Y*S+R)*u)/S = Y*u := by
  rw [show (Y*S+R)*u = R*u+(Y*u)*S by ring,
    Nat.add_mul_div_right _ _ hS, Nat.div_eq_of_lt hR, zero_add]

/-- The corresponding maximal-digit run borrows exactly one unit
from the higher quotient, even when the lower block is very long. -/
theorem schmidt_max_run_high_quotient {Y S R u : ℕ}
    (hY : 0 < Y) (hS : 0 < S) (hR : 0 < R*u) (hRu : R*u < S) :
    ((Y*S-R)*u)/S = Y*u-1 := by
  have hu : 0 < u := by by_contra! h; simp [Nat.eq_zero_of_le_zero h] at hR
  have hYu := Nat.mul_pos hY hu
  rw [Nat.sub_mul, show Y*S*u = (Y*u)*S by ring]
  have hdecomp : (Y*u)*S-R*u = (S-R*u)+(Y*u-1)*S := by
    have he : (Y*u)*S = (Y*u-1)*S + S := by
      nth_rw 1 [show Y*u = (Y*u-1)+1 by omega]
      rw [Nat.add_mul, Nat.one_mul]
    rw [he]
    omega
  rw [hdecomp, Nat.add_mul_div_right _ _ hS, Nat.div_eq_of_lt (by omega : S-R*u < S), zero_add]

end Normality
