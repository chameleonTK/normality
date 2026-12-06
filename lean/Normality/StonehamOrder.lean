module

public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.FieldTheory.Finite.Basic

@[expose] public section

namespace Normality

private theorem padicValNat_two_add_one_of_four_dvd_sub_one {x : ℕ} (hx : 1 < x)
    (h4 : 4 ∣ x - 1) : padicValNat 2 (x + 1) = 1 := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨k, hk⟩ := h4
  have h2 : 2 ∣ x + 1 := ⟨2*k+1, by omega⟩
  have hnot : ¬4 ∣ x + 1 := by
    rintro ⟨m, hm⟩
    omega
  apply le_antisymm
  · by_contra! hv
    exact hnot ((padicValNat_dvd_iff_le (by omega : x + 1 ≠ 0)).2
      (show 2 ≤ padicValNat 2 (x + 1) by omega))
  · exact (padicValNat_dvd_iff_le (by omega : x + 1 ≠ 0)).1
      (show 2^1 ∣ x + 1 from h2)

/-- For primes dividing a square modulus, lifting an even exponent adds
exactly its prime valuation to the valuation of the original difference. -/
theorem stoneham_factorization_pow_sub_one {x c p t : ℕ}
    (hx : 1 < x) (hc : c^2 ∣ x-1) (hp : p.Prime) (hpc : p ∣ c)
    (ht : t ≠ 0) (he : Even t) :
    (x^t-1).factorization p = (x-1).factorization p + t.factorization p := by
  let : Fact p.Prime := ⟨hp⟩
  have hp2 : p^2 ∣ x-1 := (pow_dvd_pow_of_dvd hpc 2).trans hc
  have hp1 : p ∣ x-1 := by
    simpa only [pow_one] using (Nat.pow_dvd_pow p (by decide : 1 ≤ 2)).trans hp2
  have hpx : ¬p ∣ x := by
    intro h
    have h1 := Nat.dvd_sub h hp1
    rw [show x - (x - 1) = 1 by omega] at h1
    exact hp.not_dvd_one h1
  simp only [Nat.factorization_def _ hp]
  by_cases htwo : p = 2
  · subst p
    have h4 : 4 ∣ x-1 := hp2
    have h := padicValNat.pow_two_sub_one hx hpx ht he
    rw [padicValNat_two_add_one_of_four_dvd_sub_one hx h4] at h
    omega
  · simpa only [one_pow] using
      padicValNat.pow_sub_pow (hp.odd_of_ne_two htwo) hx hp1 hpx ht

/-- A fixed positive multiplier controls the return times modulo every
power of the denominator base. -/
theorem stoneham_exists_returnTime_multiplier {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) :
    ∃ K : ℕ, 0 < K ∧ ∀ j t : ℕ, b^t ≡ 1 [MOD c^j] → c^j ∣ K*t := by
  let d := (c^2).totient
  let x := b^d
  let K := (x-1)*2
  have hc0 : c ≠ 0 := by omega
  have hd : 0 < d := Nat.totient_pos.mpr (pow_pos (by omega) _)
  have hx : 1 < x := Nat.one_lt_pow hd.ne' (by omega)
  have hx0 : x-1 ≠ 0 := by omega
  have hK : 0 < K := by dsimp [K]; omega
  have hc2 : c^2 ∣ x-1 := (Nat.ModEq.pow_totient (hcop.pow_right 2)).symm.dvd'
  refine ⟨K, hK, fun j t ht => ?_⟩
  by_cases ht0 : t = 0
  · simp [ht0]
  have hmod : x^(2*t) ≡ 1 [MOD c^j] := by
    simpa only [x, ← pow_mul, one_pow, Nat.mul_left_comm, Nat.mul_comm, Nat.mul_assoc]
      using ht.pow (d*2)
  have hdiv := hmod.symm.dvd'
  have hxpow : x^(2*t)-1 ≠ 0 :=
    Nat.sub_ne_zero_of_lt (Nat.one_lt_pow (by omega) hx)
  have hdivf := (Nat.factorization_le_iff_dvd (pow_ne_zero _ hc0) hxpow).2 hdiv
  apply (Nat.factorization_le_iff_dvd (pow_ne_zero _ hc0) (mul_ne_zero hK.ne' ht0)).1
  intro p
  by_cases hpc : p ∣ c
  · by_cases hp : p.Prime
    · have h := hdivf p
      rw [stoneham_factorization_pow_sub_one hx hc2 hp hpc (by omega)
        (even_two_mul t)] at h
      simpa only [K, mul_assoc, Nat.factorization_mul hx0 (by omega : 2*t ≠ 0),
        Finsupp.add_apply] using h
    · simp [Nat.factorization_eq_zero_of_not_prime _ hp]
  · simp [Nat.factorization_pow, Nat.factorization_eq_zero_of_not_dvd hpc]

/-- Every positive return time modulo a power of the denominator base is
at least that modulus divided by a fixed multiplier. -/
theorem stoneham_exists_returnTime_bound {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) :
    ∃ K : ℕ, 0 < K ∧ ∀ j t : ℕ, 0 < t → b^t ≡ 1 [MOD c^j] → c^j ≤ K*t := by
  obtain ⟨K, hK, h⟩ := stoneham_exists_returnTime_multiplier hb hc hcop
  exact ⟨K, hK, fun j t ht hr => Nat.le_of_dvd (Nat.mul_pos hK ht) (h j t hr)⟩

/-- One common stride multiplier gives an exact first-order lift at each
power of c. The quotient has fixed valuations at the primes dividing c. -/
theorem stoneham_exists_lift {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c) (hcop : b.Coprime c) :
    ∃ d K : ℕ, 0 < d ∧ 0 < K ∧ ∀ m : ℕ, ∃ D : ℕ, 0 < D ∧
      b^(d*c^m) = 1+c^m*D ∧ ∀ p : ℕ, p.Prime → p ∣ c →
        D.factorization p = K.factorization p := by
  let d := (c^2).totient
  let x := b^d
  let K := (x-1)*2
  have hc0 : c ≠ 0 := by omega
  have hd : 0 < d := Nat.totient_pos.mpr (pow_pos (by omega) _)
  have hx : 1 < x := Nat.one_lt_pow hd.ne' (by omega)
  have hx0 : x-1 ≠ 0 := by omega
  have hK : 0 < K := by dsimp [K]; omega
  have hc2 : c^2 ∣ x-1 := (Nat.ModEq.pow_totient (hcop.pow_right 2)).symm.dvd'
  refine ⟨d*2, K, by omega, hK, fun m => ?_⟩
  let t := 2*c^m
  let Y := x^t-1
  have hm0 : c^m ≠ 0 := pow_ne_zero _ hc0
  have ht : t ≠ 0 := mul_ne_zero (by decide) hm0
  have hY : 0 < Y := Nat.sub_pos_of_lt (Nat.one_lt_pow ht hx)
  have he (p : ℕ) (hp : p.Prime) (hpc : p ∣ c) :
      Y.factorization p = K.factorization p + (c^m).factorization p := by
    change (x^t-1).factorization p = _
    rw [stoneham_factorization_pow_sub_one hx hc2 hp hpc ht (even_two_mul (c^m))]
    simp only [K, t, Nat.factorization_mul hx0 (show (2 : ℕ) ≠ 0 by decide),
      Nat.factorization_mul (show (2 : ℕ) ≠ 0 by decide) hm0, Finsupp.add_apply, add_assoc]
  have hdvd : c^m ∣ Y := by
    apply (Nat.factorization_le_iff_dvd hm0 hY.ne').1
    intro p
    by_cases hp : p.Prime
    · by_cases hpc : p ∣ c
      · rw [he p hp hpc]
        exact Nat.le_add_left _ _
      · simp [Nat.factorization_pow, Nat.factorization_eq_zero_of_not_dvd hpc]
    · simp [Nat.factorization_eq_zero_of_not_prime _ hp]
  obtain ⟨D, hD⟩ := hdvd
  have hDpos : 0 < D := by
    by_contra! hz
    simp [show D = 0 by omega] at hD
    omega
  refine ⟨D, hDpos, ?_, fun p hp hpc => ?_⟩
  · have hc := Nat.sub_add_cancel (show 1 ≤ x^t from (Nat.one_lt_pow ht hx).le)
    change Y + 1 = x^t at hc
    rw [hD] at hc
    rw [add_comm, hc]
    simp only [x, t, pow_mul, mul_assoc]
  · have h := he p hp hpc
    rw [hD, Nat.factorization_mul hm0 hDpos.ne', Finsupp.add_apply] at h
    omega

/-- The linear term of a power of 1+qD determines its residue modulo q². -/
theorem stoneham_one_add_mul_pow_modEq (q D t : ℕ) :
    (1+q*D)^t ≡ 1+t*q*D [MOD q^2] := by
  induction t with
  | zero => simp; rfl
  | succ t ih =>
    rw [pow_succ]
    refine (ih.mul_right _).trans ?_
    rw [show (1+t*q*D)*(1+q*D) = q^2*(t*D^2)+(1+(t+1)*q*D) by ring]
    exact Nat.ModEq.modulus_mul_add

private theorem stoneham_dvd_mul_of_same_prime_valuations {c j D K t : ℕ}
    (hc : c ≠ 0) (hD : D ≠ 0) (hK : K ≠ 0) (ht : t ≠ 0)
    (he : ∀ p : ℕ, p.Prime → p ∣ c → D.factorization p = K.factorization p)
    (hd : c^j ∣ D*t) : c^j ∣ K*t := by
  have h := (Nat.factorization_le_iff_dvd (pow_ne_zero _ hc) (mul_ne_zero hD ht)).2 hd
  apply (Nat.factorization_le_iff_dvd (pow_ne_zero _ hc) (mul_ne_zero hK ht)).1
  intro p
  by_cases hp : p.Prime
  · by_cases hpc : p ∣ c
    · simpa only [Nat.factorization_mul hD ht, Nat.factorization_mul hK ht, Finsupp.add_apply,
        he p hp hpc] using h p
    · simp [Nat.factorization_pow, Nat.factorization_eq_zero_of_not_dvd hpc]
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

private theorem stoneham_dvd_of_dvd_const_mul {c j K t : ℕ}
    (hc : c ≠ 0) (hK : K ≠ 0) (ht : t ≠ 0) (h : c^j ∣ K*t) :
    c^(j-K) ∣ t := by
  have hf := (Nat.factorization_le_iff_dvd (pow_ne_zero _ hc) (mul_ne_zero hK ht)).2 h
  apply (Nat.factorization_le_iff_dvd (pow_ne_zero _ hc) ht).1
  intro p
  by_cases hp : p.Prime
  · by_cases hpc : p ∣ c
    · have hv : 1 ≤ c.factorization p := (hp.dvd_iff_one_le_factorization hc).1 hpc
      have hKp : K.factorization p ≤ K := by
        have h := Nat.mul_factorization_le (n := K) (p := p)
        exact (Nat.le_mul_of_pos_left _ hp.pos).trans h
      have hj := hf p
      simp only [Nat.factorization_mul hK ht, Nat.factorization_pow, Finsupp.add_apply,
        Finsupp.smul_apply, nsmul_eq_mul] at hj ⊢
      change j * c.factorization p ≤ _ at hj
      change (j-K) * c.factorization p ≤ _
      by_cases hjK : K ≤ j
      · have hKr : K ≤ K * c.factorization p := by
          simpa only [mul_one] using Nat.mul_le_mul_left K hv
        have hsplit := Nat.sub_add_cancel hjK
        have hmul := congrArg (· * c.factorization p) hsplit
        rw [add_mul] at hmul
        omega
      · rw [Nat.sub_eq_zero_of_le (by omega), zero_mul]
        exact Nat.zero_le _
    · simp [Nat.factorization_pow, Nat.factorization_eq_zero_of_not_dvd hpc]
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

/-- Collisions among the stride ratios are separated by a fixed positive
fraction of the modulus for each nonzero frequency magnitude H. -/
theorem stoneham_exists_stride_residue_spacing {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) (H : ℕ) (hH : 0 < H) :
    ∃ d C s : ℕ, 0 < d ∧ 0 < C ∧ ∀ m : ℕ, ∃ D : ℕ, 0 < D ∧ b^(d*c^m) = 1+c^m*D ∧
      ∀ ℓ A r t : ℕ, s ≤ ℓ → A.Coprime c → r < t →
        H*A*D*b^r ≡ H*A*D*b^t [MOD c^ℓ] → c^ℓ ≤ C*(t-r) := by
  obtain ⟨d, K, hd, hK, hlift⟩ := stoneham_exists_lift hb hc hcop
  obtain ⟨R, hR, hret⟩ := stoneham_exists_returnTime_bound hb hc hcop
  have hc0 : c ≠ 0 := by omega
  let s := K*H
  have hs0 : s ≠ 0 := mul_ne_zero hK.ne' hH.ne'
  refine ⟨d, R*c^s, s, hd, mul_pos hR (pow_pos (by omega) _), fun m => ?_⟩
  obtain ⟨D, hD, he, hvals⟩ := hlift m
  refine ⟨D, hD, he, fun ℓ A r t hs hA hrt hmod => ?_⟩
  let u := t-r
  have hu : 0 < u := by dsimp [u]; omega
  have hbu : 1 < b^u := Nat.one_lt_pow hu.ne' (by omega)
  have hz0 : b^u-1 ≠ 0 := by omega
  have hrel : b^t = b^r * b^u := by rw [← pow_add, show r+u = t by dsimp [u]; omega]
  have hdiv := hmod.dvd'
  rw [hrel, ← mul_assoc] at hdiv
  have hfactored : c^ℓ ∣ (A*b^r)*(D*(H*(b^u-1))) := by
    rw [show (A*b^r)*(D*(H*(b^u-1))) = (H*A*D*b^r)*(b^u-1) by ring,
      Nat.mul_sub, mul_one]
    exact hdiv
  have hunit : (A*b^r).Coprime (c^ℓ) :=
    (hA.mul_left (hcop.pow_left r)).pow_right ℓ
  have hfree : c^ℓ ∣ D*(H*(b^u-1)) := by
    exact hunit.symm.dvd_of_dvd_mul_left hfactored
  have hconst := stoneham_dvd_mul_of_same_prime_valuations hc0 hD.ne' hK.ne'
    (mul_ne_zero hH.ne' hz0) hvals hfree
  have hpow : c^(ℓ-s) ∣ b^u-1 :=
    stoneham_dvd_of_dvd_const_mul hc0 hs0 hz0 (by simpa only [s, mul_assoc] using hconst)
  have hr := hret (ℓ-s) u hu
    ((Nat.modEq_iff_dvd' hbu.le).2 hpow).symm
  calc
    c^ℓ = c^s * c^(ℓ-s) := by rw [← pow_add, Nat.add_sub_of_le hs]
    _ ≤ c^s * (R*u) := Nat.mul_le_mul_left _ hr
    _ = _ := by dsimp [u]; ring

end Normality
