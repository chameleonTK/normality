module

public import Normality.SchmidtRadix
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

@[expose] public section

namespace Normality

open Finset

/-- At an odd prime use the prime modulus, and at two use modulus four.
The latter is the hypothesis for the all-exponent form of lifting. -/
def schmidtPrimeModulus (p : ℕ) : ℕ := if p = 2 then 4 else p

private theorem prime_dvd_schmidtPrimeModulus {p : ℕ} :
    p ∣ schmidtPrimeModulus p := by
  unfold schmidtPrimeModulus
  split_ifs with h
  · subst p
    decide
  · exact dvd_rfl

/-- A common positive power makes any two prime-to-p integers congruent
to one modulo the modulus used for lifting the exponent. -/
theorem exists_pow_modEq_one_schmidtPrimeModulus {p a b : ℕ}
    (hp : p.Prime) (ha : ¬p ∣ a) (hb : ¬p ∣ b) :
    ∃ d : ℕ, 0 < d ∧ a^d ≡ b^d [MOD schmidtPrimeModulus p] := by
  let m := schmidtPrimeModulus p
  have hm : 0 < m := by
    dsimp [m, schmidtPrimeModulus]
    split_ifs
    · decide
    · exact hp.pos
  let : NeZero m := ⟨hm.ne'⟩
  have hcop (u : ℕ) (hu : ¬p ∣ u) : u.Coprime m := by
    have hc := (hp.coprime_iff_not_dvd.mpr hu).symm
    dsimp [m, schmidtPrimeModulus]
    split_ifs with h
    · subst p
      simpa using hc.pow_right 2
    · exact hc
  let U := ZMod.unitOfCoprime a (hcop a ha)
  let V := ZMod.unitOfCoprime b (hcop b hb)
  let d := Fintype.card ((ZMod m)ˣ)
  refine ⟨d, Fintype.card_pos, ?_⟩
  apply (ZMod.natCast_eq_natCast_iff _ _ m).mp
  have h : U^d = V^d := (pow_card_eq_one (x := U)).trans (pow_card_eq_one (x := V)).symm
  have he := congrArg (fun z : (ZMod m)ˣ => (z : ZMod m)) h
  simpa only [Units.val_pow_eq_pow_val, U, V, ZMod.coe_unitOfCoprime, Nat.cast_pow] using he

/-- Lifting the exponent at either an odd prime or at two when the
difference is divisible by the stronger modulus four. -/
theorem schmidt_padicValNat_pow_sub_pow {p a b n : ℕ}
    (hp : p.Prime) (hab : b < a) (hc : schmidtPrimeModulus p ∣ a-b)
    (ha : ¬p ∣ a) (hn : 0 < n) :
    padicValNat p (a^n-b^n) = padicValNat p (a-b)+padicValNat p n := by
  let : Fact p.Prime := ⟨hp⟩
  by_cases htwo : p = 2
  · subst p
    have hfour : (4 : ℤ) ∣ (a : ℤ)-b := by
      rw [← Int.ofNat_sub hab.le]
      change (((4 : ℕ) : ℤ) ∣ ((a-b : ℕ) : ℤ))
      exact_mod_cast (show 4 ∣ a-b from hc)
    have hndiv : ¬ (2 : ℤ) ∣ (a : ℤ) := by exact_mod_cast ha
    have h := Int.two_pow_sub_pow' n hfour hndiv
    rw [← Int.natCast_pow, ← Int.natCast_pow, ← Int.ofNat_sub (Nat.pow_le_pow_left hab.le n),
      ← Int.ofNat_sub hab.le] at h
    have hi (m : ℕ) : emultiplicity (2 : ℤ) (m : ℤ) = emultiplicity (2 : ℕ) m := by
      exact Int.natCast_emultiplicity 2 m
    rw [hi, hi, hi] at h
    have hpos : b^n < a^n := Nat.pow_lt_pow_left hab hn.ne'
    rw [← padicValNat_eq_emultiplicity (Nat.sub_ne_zero_of_lt hpos),
      ← padicValNat_eq_emultiplicity (Nat.sub_ne_zero_of_lt hab),
      ← padicValNat_eq_emultiplicity hn.ne', ← Nat.cast_add] at h
    exact_mod_cast h
  · exact padicValNat.pow_sub_pow (hp.odd_of_ne_two htwo) hab
      (dvd_trans prime_dvd_schmidtPrimeModulus hc) ha hn.ne'

/-- Congruent powers of normalized, prime-to-p bases force their
exponent difference to be divisible by a large power of p. -/
theorem schmidt_primePow_dvd_exponent_sub_of_multiplier {p a b k i j l : ℕ}
    (hp : p.Prime) (hab : b < a) (hc : schmidtPrimeModulus p ∣ a-b)
    (ha : ¬p ∣ a) (hb : ¬p ∣ b) (hij : i ≤ j)
    (hl : l ≠ 0) (h : l*(a^i*b^j) ≡ l*(a^j*b^i) [MOD p^k]) :
    p^(k-(padicValNat p l+padicValNat p (a-b))) ∣ j-i := by
  let : Fact p.Prime := ⟨hp⟩
  by_cases hE : i = j
  · simp [hE]
  have hj : 0 < j-i := Nat.sub_pos_of_lt (lt_of_le_of_ne hij hE)
  have hfac : a^j*b^i-a^i*b^j = (a^i*b^i)*(a^(j-i)-b^(j-i)) := by
    have hj' : j = i+(j-i) := (Nat.add_sub_of_le hij).symm
    conv_lhs =>
      rw (occs := .pos [1, 2]) [hj']
      rw [pow_add, pow_add]
    rw [Nat.mul_sub]
    congr 1 <;> ring
  have hn : ¬p ∣ a^i*b^i := hp.not_dvd_mul
    (mt hp.dvd_of_dvd_pow ha) (mt hp.dvd_of_dvd_pow hb)
  have hcop : (p^k).Coprime (a^i*b^i) := (hp.coprime_iff_not_dvd.mpr hn).pow_left _
  have hdif : l*(a^j*b^i)-l*(a^i*b^j) =
      (a^i*b^i)*(l*(a^(j-i)-b^(j-i))) := by
    rw [← Nat.mul_sub, hfac]
    ring
  have hdiv : p^k ∣ l*(a^(j-i)-b^(j-i)) :=
    hcop.dvd_of_dvd_mul_left (hdif ▸ h.dvd')
  have hz : a^(j-i)-b^(j-i) ≠ 0 := Nat.sub_ne_zero_of_lt (Nat.pow_lt_pow_left hab hj.ne')
  have hle := (padicValNat_dvd_iff_le (mul_ne_zero hl hz)).mp hdiv
  rw [padicValNat.mul hl hz, schmidt_padicValNat_pow_sub_pow hp hab hc ha hj] at hle
  exact (padicValNat_dvd_iff_le hj.ne').mpr (by omega)

/-- The prime-to-p exponent congruence without an extra multiplier. -/
theorem schmidt_primePow_dvd_exponent_sub {p a b k i j : ℕ}
    (hp : p.Prime) (hab : b < a) (hc : schmidtPrimeModulus p ∣ a-b)
    (ha : ¬p ∣ a) (hb : ¬p ∣ b) (hij : i ≤ j)
    (h : a^i*b^j ≡ a^j*b^i [MOD p^k]) :
    p^(k-padicValNat p (a-b)) ∣ j-i := by
  simpa using schmidt_primePow_dvd_exponent_sub_of_multiplier hp hab hc ha hb hij
    (by decide : (1 : ℕ) ≠ 0) (by simpa using h)

private theorem card_le_of_pairwise_modEq (S : Finset ℕ) {q B : ℕ} (hq : 0 < q)
    (hbound : ∀ n ∈ S, n < B*q)
    (hcong : ∀ i ∈ S, ∀ j ∈ S, i ≡ j [MOD q]) : S.card ≤ B := by
  rw [← card_range B]
  apply card_le_card_of_injOn (fun n : ℕ => n/q)
  · intro n hn
    exact mem_range.mpr ((Nat.div_lt_iff_lt_mul hq).mpr (hbound n hn))
  · intro i hi j hj he
    have hd : i/q = j/q := he
    have hm : i%q = j%q := hcong i hi j hj
    exact Nat.ext_div_mod hd hm

/-- The congruence-fiber bound with either ordering of the two factors. -/
theorem schmidt_radix_fiber_card_le_unordered {p a b s l k : ℕ}
    (hp : p.Prime) (hps : p ∣ s) (hab : a ≠ b)
    (hc : schmidtPrimeModulus p ∣ a-b+(b-a)) (ha : ¬p ∣ a) (hb : ¬p ∣ b)
    (hl : l ≠ 0) (u : ℕ → ℕ) (S : Finset ℕ) (hS : S ⊆ range (s^k))
    (hu : ∀ i ∈ S, u i*b^i = l*a^i)
    (h : ∀ i ∈ S, ∀ j ∈ S, u i ≡ u j [MOD s^k]) :
    S.card ≤ (s/p)^k*p^(padicValNat p l+padicValNat p (a-b+(b-a))) := by
  let g := padicValNat p l+padicValNat p (a-b+(b-a))
  have hpow : s^k ≤ ((s/p)^k*p^g)*p^(k-g) := by
    rw [mul_assoc, ← pow_add]
    have hs : s^k = (s/p)^k*p^k := by
      rw [← mul_pow, Nat.div_mul_cancel hps]
    rw (occs := .pos [1]) [hs]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hp.pos (by omega))
  apply card_le_of_pairwise_modEq S (q := p^(k-g)) (pow_pos hp.pos _)
  · intro n hn
    exact (mem_range.mp (hS hn)).trans_le hpow
  · intro i hi j hj
    have hmul := ((h i hi j hj).of_dvd (pow_dvd_pow_of_dvd hps k)).mul_right (b^i*b^j)
    have hswap : l*(a^i*b^j) ≡ l*(a^j*b^i) [MOD p^k] := by
      rw [show u i*(b^i*b^j) = l*(a^i*b^j) by rw [← mul_assoc, hu i hi, mul_assoc],
        show u j*(b^i*b^j) = l*(a^j*b^i) by
          rw [mul_comm (b^i), ← mul_assoc, hu j hj, mul_assoc]] at hmul
      exact hmul
    have hD {i j : ℕ} (hij : i ≤ j)
        (hij' : l*(a^i*b^j) ≡ l*(a^j*b^i) [MOD p^k]) :
        p^(k-g) ∣ j-i := by
      rcases lt_or_gt_of_ne hab with hlt | hgt
      · have hzero : a-b = 0 := Nat.sub_eq_zero_of_le hlt.le
        have hc' : schmidtPrimeModulus p ∣ b-a := by simpa only [hzero, zero_add] using hc
        have he : l*(b^i*a^j) ≡ l*(b^j*a^i) [MOD p^k] := by
          simpa only [mul_comm (b^i), mul_comm (b^j)] using hij'.symm
        simpa only [g, hzero, zero_add] using
          schmidt_primePow_dvd_exponent_sub_of_multiplier hp hlt hc' hb ha hij hl he
      · have hzero : b-a = 0 := Nat.sub_eq_zero_of_le hgt.le
        have hc' : schmidtPrimeModulus p ∣ a-b := by simpa only [hzero, add_zero] using hc
        simpa only [g, hzero, add_zero] using
          schmidt_primePow_dvd_exponent_sub_of_multiplier hp hgt hc' ha hb hij hl hij'
    rcases le_total i j with hij | hji
    · exact (Nat.modEq_iff_dvd' hij).mpr (hD hij hswap)
    · exact ((Nat.modEq_iff_dvd' hji).mpr (hD hji hswap.symm)).symm

/-- A congruence fiber for integral values of a rational geometric
progression, on a full radix range. The multiplier's valuation enters
the constant and the selected prime must divide the radix. -/
theorem schmidt_radix_fiber_card_le {p a b s l k : ℕ}
    (hp : p.Prime) (hps : p ∣ s) (hab : b < a)
    (hc : schmidtPrimeModulus p ∣ a-b) (ha : ¬p ∣ a) (hb : ¬p ∣ b)
    (hl : l ≠ 0) (u : ℕ → ℕ) (S : Finset ℕ) (hS : S ⊆ range (s^k))
    (hu : ∀ i ∈ S, u i*b^i = l*a^i)
    (h : ∀ i ∈ S, ∀ j ∈ S, u i ≡ u j [MOD s^k]) :
    S.card ≤ (s/p)^k*p^(padicValNat p l+padicValNat p (a-b)) := by
  have hz : b-a = 0 := Nat.sub_eq_zero_of_le hab.le
  have hc' : schmidtPrimeModulus p ∣ a-b+(b-a) := by simpa only [hz, add_zero] using hc
  simpa only [hz, add_zero] using
    schmidt_radix_fiber_card_le_unordered hp hps hab.ne' hc' ha hb hl u S hS hu h

/-- Uniform multiplicity of a congruence fiber on a complete input
range of length p^k, for normalized prime-to-p factors. -/
theorem schmidt_primePow_fiber_card_le {p a b k : ℕ}
    (hp : p.Prime) (hab : b < a) (hc : schmidtPrimeModulus p ∣ a-b)
    (ha : ¬p ∣ a) (hb : ¬p ∣ b) (S : Finset ℕ) (hS : S ⊆ range (p^k))
    (h : ∀ i ∈ S, ∀ j ∈ S, a^i*b^j ≡ a^j*b^i [MOD p^k]) :
    S.card ≤ p^(padicValNat p (a-b)) := by
  let g := padicValNat p (a-b)
  have hpow : p^k ≤ p^g*p^(k-g) := by
    rw [← pow_add]
    exact Nat.pow_le_pow_right hp.pos (by omega)
  apply card_le_of_pairwise_modEq S (q := p^(k-g)) (pow_pos hp.pos _)
  · intro n hn
    exact (mem_range.mp (hS hn)).trans_le hpow
  · intro i hi j hj
    rcases le_total i j with hij | hji
    · exact (Nat.modEq_iff_dvd' hij).mpr
        (schmidt_primePow_dvd_exponent_sub hp hab hc ha hb hij (h i hi j hj))
    · symm
      exact (Nat.modEq_iff_dvd' hji).mpr
        (schmidt_primePow_dvd_exponent_sub hp hab hc ha hb hji (h j hj i hi))

/-- At each prime dividing the source radix, removing that prime
from both radices gives a nontrivial ratio with matched original
prime exponents. This includes primes missing from the other radix. -/
theorem schmidt_normalized_ratio_ne_one {r s : RadixBase}
    (hrs : ¬ commonBasePower r s) {p : ℕ} (hp : p.Prime) (hps : p ∣ s.val) :
    (r.val.divMaxPow p)^(padicValNat p s.val) ≠
      (s.val.divMaxPow p)^(padicValNat p r.val) := by
  let : Fact p.Prime := ⟨hp⟩
  let e := padicValNat p s.val
  let d := padicValNat p r.val
  have hr₀ : 0 < r.val := by have := r.property; omega
  have hs₀ : 0 < s.val := by have := s.property; omega
  have he : 0 < e := by
    apply (padicValNat_dvd_iff_le hs₀.ne').mp
    simpa using hps
  intro h
  have hEq : r.val^e = s.val^d := by
    calc
      _ = (r.val.divMaxPow p)^e*p^(d*e) := by
        rw [pow_mul, ← mul_pow, Nat.divMaxPow_mul_pow_padicValNat]
      _ = (s.val.divMaxPow p)^d*p^(e*d) := by rw [h, Nat.mul_comm d e]
      _ = _ := by rw [pow_mul, ← mul_pow, Nat.divMaxPow_mul_pow_padicValNat]
  have hd : 0 < d := by
    by_contra! hn
    have hdz : d = 0 := by omega
    rw [hdz, pow_zero] at hEq
    exact (one_lt_pow₀ (show 1 < r.val from r.property) he.ne').ne' hEq
  exact hrs ⟨e, d, he, hd, hEq⟩

end Normality
