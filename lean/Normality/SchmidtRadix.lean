module

public import Normality.BasePrescription
public import Mathlib.Data.Nat.Factorization.Basic

@[expose] public section

namespace Normality

/-- Common positive powers are equivalent to proportional prime
exponent vectors, including the case of unequal prime supports. -/
theorem commonBasePower_iff_factorization_products (a b : RadixBase) :
    commonBasePower a b ↔ ∀ p q : ℕ, p.Prime → q.Prime →
      a.val.factorization p*b.val.factorization q =
        a.val.factorization q*b.val.factorization p := by
  constructor
  · rintro ⟨m, n, hm, hn, he⟩ p q _ _
    have hf (r : ℕ) : m*a.val.factorization r = n*b.val.factorization r := by
      have hh := congrArg (fun x : ℕ => x.factorization r) he
      simpa only [Nat.factorization_pow, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul] using hh
    apply Nat.eq_of_mul_eq_mul_left hn
    calc
      _ = a.val.factorization p*(n*b.val.factorization q) := by ring
      _ = a.val.factorization p*(m*a.val.factorization q) := by rw [hf]
      _ = a.val.factorization q*(m*a.val.factorization p) := by ring
      _ = _ := by rw [hf]; ring
  · intro h
    have ha₀ : a.val ≠ 0 := by have := a.property; omega
    have hb₀ : b.val ≠ 0 := by have := b.property; omega
    obtain ⟨p, hp, hpa⟩ := Nat.exists_prime_and_dvd (show a.val ≠ 1 by have := a.property; omega)
    obtain ⟨q, hq, hqb⟩ := Nat.exists_prime_and_dvd (show b.val ≠ 1 by have := b.property; omega)
    have hpa' := hp.factorization_pos_of_dvd ha₀ hpa
    have hqb' := hq.factorization_pos_of_dvd hb₀ hqb
    have hpb' : 0 < b.val.factorization p := by
      by_contra! hh
      have hz : b.val.factorization p = 0 := Nat.eq_zero_of_le_zero hh
      have he := h p q hp hq
      rw [hz, mul_zero] at he
      exact (Nat.mul_pos hpa' hqb').ne' he
    refine ⟨b.val.factorization p, a.val.factorization p, hpb', hpa', ?_⟩
    apply Nat.eq_of_factorization_eq (pow_ne_zero _ ha₀) (pow_ne_zero _ hb₀)
    intro r
    simp only [Nat.factorization_pow, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul]
    by_cases hr : r.Prime
    · calc
        _ = a.val.factorization r*b.val.factorization p := Nat.mul_comm _ _
        _ = _ := (h p r hp hr).symm
    · rw [Nat.factorization_eq_zero_of_not_prime _ hr, Nat.factorization_eq_zero_of_not_prime _ hr, mul_zero, mul_zero]

/-- Multiplicatively independent bases have a two-prime witness. The
witness is meaningful even when one of the two prime exponents is zero. -/
theorem exists_prime_exponent_witness_of_not_commonBasePower {a b : RadixBase}
    (h : ¬ commonBasePower a b) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧
      a.val.factorization p*b.val.factorization q ≠
        a.val.factorization q*b.val.factorization p := by
  rw [commonBasePower_iff_factorization_products] at h
  push Not at h
  exact h

end Normality
