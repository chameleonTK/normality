module

public import Normality.LiouvilleAssembly
public import Mathlib.NumberTheory.Chebyshev

@[expose] public section

/-!
# T22 · Primes for Bluhm's construction and the support of the Bluhm measures

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

Bluhm's Lemma 3.2 (R17 Lemma 4) needs many primes in a dyadic-type range (Bluhm's
Condition 2.1, `#P_M ≥ M / (2 log M)` for primes in `[M, 2M]`). Mathlib's Chebyshev bounds,
`θ(n) ≥ n log 2 - log(n+1) - 2√n log n` and `θ(x) ≤ log 4 · x`, cancel at leading order on
`[M, 2M]` but leave `2 log 2 · M` on `(M, 4M]`. The formalization therefore uses primes in
`[m, 4m)`. Only the support and Fourier decay of `g_{m,k}` are used downstream, so this is a
recorded deviation in the construction, not in any theorem statement.

* `card_primes_Ioc_four_mul_mul_log_ge`: an explicit, non-asymptotic lower bound
  `2 log 2 · M - log(4M+1) - 4√M log(4M) ≤ #{p prime : M < p ≤ 4M} · log(4M)`;
* `bluhmSet`: R17 Definition 3 with primes in `[m, 4m)`;
* `exists_liouville_approx_of_mem_bluhmSet`: every point of `bluhmSet m k` with `m ≥ 2` has
  `|q x - a| < q⁻ᵏ` with `q > 1`. So a stage interval inside the support of `ν_{I,m,k}`
  meets the Liouville condition pointwise (R17 Definition 14).
-/

namespace Normality

open Real

/-- **Explicit Chebyshev count of primes in `(M, 4M]`.** -/
theorem card_primes_Ioc_four_mul_mul_log_ge (M : ℕ) :
    2 * Real.log 2 * M - Real.log (4 * M + 1) - 4 * Real.sqrt M * Real.log (4 * M) ≤
      ((Finset.Ioc M (4 * M)).filter Nat.Prime).card * Real.log (4 * M) := by
  have h1 := Chebyshev.theta_ge (4 * M)
  have h2 := Chebyshev.theta_le_log4_mul_x (x := (M : ℝ)) (Nat.cast_nonneg M)
  have hdiff : Chebyshev.theta ((4 * M : ℕ) : ℝ) - Chebyshev.theta (M : ℝ) =
      ∑ p ∈ (Finset.Ioc M (4 * M)).filter Nat.Prime, Real.log p := by
    simp only [Chebyshev.theta, Nat.floor_natCast]
    rw [Finset.sum_filter, Finset.sum_filter, Finset.sum_filter,
      ← Finset.sum_Ioc_consecutive _ (Nat.zero_le M) (by omega : M ≤ 4 * M)]
    ring
  have hb : ∑ p ∈ (Finset.Ioc M (4 * M)).filter Nat.Prime, Real.log p ≤
      ((Finset.Ioc M (4 * M)).filter Nat.Prime).card * Real.log ((4 * M : ℕ) : ℝ) := by
    rw [← nsmul_eq_mul]
    apply Finset.sum_le_card_nsmul
    intro p hp
    obtain ⟨hpI, -⟩ := Finset.mem_filter.mp hp
    obtain ⟨hp1, hp2⟩ := Finset.mem_Ioc.mp hpI
    exact Real.log_le_log (by exact_mod_cast (show 0 < p by omega)) (by exact_mod_cast hp2)
  have hlog4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]
    push_cast
    ring
  have hsq : Real.sqrt ((4 * M : ℕ) : ℝ) = 2 * Real.sqrt M := by
    push_cast
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 4), show Real.sqrt 4 = 2 by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]]
  rw [hsq] at h1
  rw [hlog4] at h2
  push_cast at h1 hdiff hb ⊢
  linarith

/-- **R17 Definition 3 (with primes in `[m, 4m)`).** Points within `q^{-1-k}` of a fraction
`a/q` (after multiplying by `q`) for some prime `q` with `m ≤ q < 4m`. -/
def bluhmSet (m k : ℕ) : Set ℝ :=
  {x | ∃ q : ℕ, q.Prime ∧ m ≤ q ∧ q < 4 * m ∧
    ∃ a : ℤ, |(q : ℝ) * x - a| ≤ 1 / (q : ℝ) ^ (k + 1)}

/-- Every point of `bluhmSet m k` satisfies the Liouville approximation for exponent `k`. -/
theorem exists_liouville_approx_of_mem_bluhmSet {m k : ℕ} {x : ℝ} (hx : x ∈ bluhmSet m k) :
    ∃ a q : ℤ, 1 < q ∧ |(q : ℝ) * x - (a : ℝ)| < 1 / (q : ℝ) ^ k := by
  obtain ⟨q, hq, -, -, a, ha⟩ := hx
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq.one_lt
  have hq0 : (0 : ℝ) < q := by linarith
  refine ⟨a, q, by exact_mod_cast hq.one_lt, ?_⟩
  have hlt : 1 / (q : ℝ) ^ (k + 1) < 1 / (q : ℝ) ^ k := by
    apply one_div_lt_one_div_of_lt (pow_pos hq0 k)
    rw [pow_succ]
    exact lt_mul_of_one_lt_right (pow_pos hq0 k) hq1
  push_cast
  exact ha.trans_lt hlt

/-- A set contained in `bluhmSet m k` meets the Liouville condition for exponent `k`. -/
theorem meetsLiouvilleCondition_of_subset_bluhmSet {I : Set ℝ} {m k : ℕ}
    (hI : I ⊆ bluhmSet m k) : MeetsLiouvilleCondition I k :=
  fun x hx => exists_liouville_approx_of_mem_bluhmSet (hI hx)

end Normality
