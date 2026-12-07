module

public import Normality.LiouvilleApproximation
public import Normality.RationalOrbits

@[expose] public section

/-!
# T22 · Assembly of an absolutely normal Liouville number from nested intervals

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

R17 (Becher–Heiber–Slaman 2015) builds its number as the unique point of nested dyadic
intervals. Each stage must (i) meet the Liouville condition for a growing exponent
(Definition 14) and (ii) keep discrepancies small in more bases. This file proves the
non-effective assembly around those stage conditions:

* `MeetsLiouvilleCondition`: R17 Definition 14;
* `irrational_of_isAbsolutelyNormal`: an absolutely normal real is irrational (via T01);
* `liouville_of_forall_meetsLiouvilleCondition`: R17's remark after Definition 14, with
  irrationality supplied separately;
* `existsUnique_absolutelyNormal_liouville_of_intervals`: nested closed intervals with
  vanishing lengths, Liouville stage conditions and an absolutely normal common point give
  a unique absolutely normal Liouville point;
* `pow_card_primes_ge_dvd_le`: the arithmetic core of Bluhm (1998), inequality (8), the input to the
  Fourier-coefficient bound in Bluhm's Lemma 3.2 (R17 Lemma 4).

**Not proved here.** The normality of the limit (R17 Lemmas 7–13 and §4.2, which need
Bluhm's Lemma 3.2), termination of the effective search, and computability of the
canonical binary digits.
-/

namespace Normality

open Filter Set
open scoped Topology

/-- **R17 Definition 14.** Every point of `I` has a denominator `q > 1` with `‖q x‖ < q⁻ᵏ`,
written with an explicit integer `a`. -/
def MeetsLiouvilleCondition (I : Set ℝ) (k : ℕ) : Prop :=
  ∀ x ∈ I, ∃ a q : ℤ, 1 < q ∧ |(q : ℝ) * x - (a : ℝ)| < 1 / (q : ℝ) ^ k

/-- An absolutely normal real is irrational: a rational is not normal in base two (T01). -/
theorem irrational_of_isAbsolutelyNormal {x : ℝ} (h : isAbsolutelyNormal x) : Irrational x := by
  rintro ⟨q, rfl⟩
  exact not_isNormalReal_ratCast (b := 2) le_rfl q (h 2 le_rfl)

/-- An irrational real that lies, for each exponent `k`, in some set meeting the Liouville
condition for `k` is a Liouville number. -/
theorem liouville_of_forall_meetsLiouvilleCondition {x : ℝ} (hx : Irrational x)
    (h : ∀ k : ℕ, ∃ I : Set ℝ, x ∈ I ∧ MeetsLiouvilleCondition I k) : Liouville x := by
  rw [liouville_iff_integerMultiple]
  refine ⟨hx, fun k => ?_⟩
  obtain ⟨I, hxI, hI⟩ := h k
  exact hI x hxI

/-- **Assembly for T22.** Nested closed intervals with lengths tending to zero, the `n`-th
meeting the Liouville condition for exponent `n`, whose common point is absolutely normal,
determine a unique absolutely normal Liouville number. Normality of the common point is a
hypothesis here. -/
theorem existsUnique_absolutelyNormal_liouville_of_intervals (l r : ℕ → ℝ)
    (hlr : ∀ n, l n ≤ r n) (hnest : Antitone fun n => Icc (l n) (r n))
    (hsmall : Tendsto (fun n => r n - l n) atTop (𝓝 0))
    (hL : ∀ n, MeetsLiouvilleCondition (Icc (l n) (r n)) n)
    (hN : ∀ x, (∀ n, x ∈ Icc (l n) (r n)) → isAbsolutelyNormal x) :
    ∃! x : ℝ, (∀ n, x ∈ Icc (l n) (r n)) ∧ isAbsolutelyNormal x ∧ Liouville x := by
  obtain ⟨x, hx, huniq⟩ := existsUnique_mem_shrinking_intervals l r hlr hnest hsmall
  have hAN := hN x hx
  refine ⟨x, ⟨hx, hAN, liouville_of_forall_meetsLiouvilleCondition
    (irrational_of_isAbsolutelyNormal hAN) fun k => ⟨_, hx k, hL k⟩⟩, fun y hy => huniq y hy.1⟩

/-- **Arithmetic core of Bluhm (1998), inequality (8).** The primes `p ≥ M` dividing a positive integer `k`
number at most `log k / log M`, stated multiplicatively as `M ^ count ≤ k`. Bluhm uses primes
in `[M, 2M]`, a subset; apply this to `k.natAbs` for `k ∈ ℤ \ {0}`. -/
theorem pow_card_primes_ge_dvd_le {M k : ℕ} (hk : 0 < k) :
    M ^ ((Finset.range (k + 1)).filter fun p => p.Prime ∧ M ≤ p ∧ p ∣ k).card ≤ k := by
  set s := (Finset.range (k + 1)).filter fun p => p.Prime ∧ M ≤ p ∧ p ∣ k with hs
  have hdvd : (∏ p ∈ s, p) ∣ k := by
    apply Finset.prod_primes_dvd
    · intro p hp
      exact (Finset.mem_filter.mp hp).2.1.prime
    · intro p hp
      exact (Finset.mem_filter.mp hp).2.2.2
  calc M ^ s.card ≤ ∏ p ∈ s, p :=
        Finset.pow_card_le_prod s (fun p => p) M fun p hp => (Finset.mem_filter.mp hp).2.2.1
    _ ≤ k := Nat.le_of_dvd hk hdvd

end Normality
