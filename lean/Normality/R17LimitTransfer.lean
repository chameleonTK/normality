module

public import Normality.QuantitativeDiscrepancy
public import Normality.LiouvilleAssembly

@[expose] public section

/-!
# T22 · From R17 stage conditions to normality of the limit

**Build status: written 7 December 2026 without compilation (user request); the pinned
build and axiom audit are pending.**

R17 §4.2 shows that the limit `x` of its dyadic intervals is normal in every base `s` as follows:

1. Each stage controls the interval-count errors of `{sʲ xₙ₊₁}` on a finite grid of intervals
   (endpoints `p/8ⁿ⁻²`, `p/8ⁿ⁺¹`).
2. Lemma 12 transfers them to the limit `x`, which is within `2⁻ᵃⁿ⁺¹` of `xₙ₊₁`.
3. Lemma 13 joins consecutive blocks.
4. Grid control with mesh and tolerance tending to zero gives uniform distribution of `{sʲ x}`,
   hence normality by Wall's theorem.

This file proves the reusable parts:

* `isUniformlyDistributed_of_grid`, `isNormalReal_of_grid`: step 4;
* `abs_fract_sub_le_of_mem`, `card_filter_fract_le_of_close`, `card_filter_fract_ge_of_close`:
  the counting core of Lemma 12, for intervals kept `η` away from `0` and `1`;
* `card_filter_not_close_le_of_tail`, `abs_pow_mul_sub_pow_mul_le`: the exceptional indices
  of Lemma 12 lie in the last `c` positions, where `sʲ·|x - y|` may exceed `η`;
* `abs_intervalCountError_append_le`: Lemma 13 (concatenation adds count errors);
* `existsUnique_absolutelyNormal_liouville_of_grid`: the T22 reduction. Nested closed intervals
  with vanishing lengths and Liouville stage conditions, whose common point has grid control in
  every base, determine a unique absolutely normal Liouville number.

R17 Lemma 7 (finitely many Fourier tests control an interval count) is already verified as
`finite_fourier_tests_control_arc` / `finite_fourier_tests_control_prefix` in
`FourierIntervalTests.lean`.

**Not proved here:** existence of each stage (R17 Lemmas 8–11, which need Bluhm's
Lemma 3.2), and the bookkeeping that instantiates these lemmas along Algorithm 4.1.
-/

namespace Normality

open Filter

/-! ### Grid control implies uniform distribution -/

theorem intervalCountError_zero_eq (x : ℕ → ℝ) (N : ℕ) (a b : ℝ) :
    intervalCountError x 0 N a b =
      (((Finset.range N).filter fun n => a ≤ x n ∧ x n < b).card : ℝ) - (b - a) * N := by
  unfold intervalCountError
  rw [Finset.card_filter, Nat.cast_sum]
  simp only [zero_add, Nat.cast_ite, Nat.cast_one, Nat.cast_zero]

theorem card_filter_mono_interval (x : ℕ → ℝ) (N : ℕ) {a a' b b' : ℝ}
    (ha : a' ≤ a) (hb : b ≤ b') :
    ((Finset.range N).filter fun n => a ≤ x n ∧ x n < b).card ≤
      ((Finset.range N).filter fun n => a' ≤ x n ∧ x n < b').card := by
  apply Finset.card_le_card
  intro n hn
  rw [Finset.mem_filter] at hn ⊢
  exact ⟨hn.1, ha.trans hn.2.1, hn.2.2.trans_le hb⟩

/-- **Grid control implies uniform distribution.** If, for every tolerance and arbitrarily
fine grids `p/m`, all grid-interval count errors are eventually at most `ε N`, then the
sequence is uniformly distributed. -/
theorem isUniformlyDistributed_of_grid {x : ℕ → ℝ} (hx : ∀ n, 0 ≤ x n ∧ x n < 1)
    (h : ∀ ε > 0, ∀ M₀ : ℕ, ∃ m : ℕ, M₀ ≤ m ∧ 0 < m ∧ ∀ᶠ N in atTop, ∀ p q : ℕ, p ≤ q →
      q ≤ m → |intervalCountError x 0 N ((p : ℝ) / m) ((q : ℝ) / m)| ≤ ε * N) :
    isUniformlyDistributed x := by
  refine ⟨hx, fun u v hu huv hv => ?_⟩
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨m, hmM, hm0, hev⟩ := h (ε / 4) (by positivity) ⌈8 / ε⌉₊
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp hev
  refine ⟨max N₀ 1, fun N hN => ?_⟩
  have hN₀N : N₀ ≤ N := le_of_max_le_left hN
  have hN1 : 1 ≤ N := le_of_max_le_right hN
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
  have hN0 : (N : ℝ) ≠ 0 := hNpos.ne'
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hm0' : (m : ℝ) ≠ 0 := hmR.ne'
  have hmε : 2 / (m : ℝ) ≤ ε / 4 := by
    have h8 : 8 / ε ≤ (m : ℝ) := (Nat.le_ceil _).trans (by exact_mod_cast hmM)
    rw [div_le_iff₀ hε] at h8
    rw [div_le_iff₀ hmR]
    nlinarith
  have hbound := hN₀ N hN₀N
  set A : ℝ := (((Finset.range N).filter fun n => u ≤ x n ∧ x n < v).card : ℝ) with hA
  have hum : 0 ≤ u * m := mul_nonneg hu hmR.le
  have huvm : u * m ≤ v * m := mul_le_mul_of_nonneg_right huv.le hmR.le
  have hvm : 0 ≤ v * m := hum.trans huvm
  have hvm1 : v * m ≤ m := mul_le_of_le_one_left hmR.le hv
  have hscale (t : ℝ) : (t + 1 / m) * m = t * m + 1 := by field_simp
  have hscale' (t : ℝ) : (t - 1 / m) * m = t * m - 1 := by field_simp
  -- Upper bound from the outer grid interval `[⌊um⌋/m, ⌈vm⌉/m)`.
  have hupper : A ≤ (v - u) * N + ε / 2 * N := by
    set p := ⌊u * m⌋₊ with hp
    set q := ⌈v * m⌉₊ with hq
    have hpq : p ≤ q := (Nat.floor_le_ceil _).trans (Nat.ceil_mono huvm)
    have hqm : q ≤ m := Nat.ceil_le.mpr hvm1
    have hp1 : (p : ℝ) ≤ u * m := Nat.floor_le hum
    have hp2 : u * m < (p : ℝ) + 1 := Nat.lt_floor_add_one _
    have hq1 : v * m ≤ (q : ℝ) := Nat.le_ceil _
    have hq2 : (q : ℝ) < v * m + 1 := Nat.ceil_lt_add_one hvm
    have hsub := card_filter_mono_interval x N (a := u) (b := v) (a' := (p : ℝ) / m)
      (b' := (q : ℝ) / m) ((div_le_iff₀ hmR).mpr hp1) ((le_div_iff₀ hmR).mpr hq1)
    have hsubR : A ≤ (((Finset.range N).filter fun n =>
        (p : ℝ) / m ≤ x n ∧ x n < (q : ℝ) / m).card : ℝ) := by
      rw [hA]; exact_mod_cast hsub
    have herr := hbound p q hpq hqm
    rw [intervalCountError_zero_eq] at herr
    have herr' := (abs_le.mp herr).2
    have hq3 : (q : ℝ) / m < v + 1 / m := by
      rw [div_lt_iff₀ hmR, hscale]; exact hq2
    have hp3 : u - 1 / m < (p : ℝ) / m := by
      rw [lt_div_iff₀ hmR, hscale']; linarith
    have hlen : (q : ℝ) / m - (p : ℝ) / m ≤ v - u + 2 / m := by
      have e : (2 : ℝ) / m = 1 / m + 1 / m := by ring
      linarith
    have h1 := mul_le_mul_of_nonneg_right hlen hNpos.le
    have h2 := mul_le_mul_of_nonneg_right hmε hNpos.le
    nlinarith
  -- Lower bound from the inner grid interval `[⌈um⌉/m, ⌊vm⌋/m)`.
  have hlower : (v - u) * N - 3 * ε / 4 * N ≤ A := by
    set p := ⌈u * m⌉₊ with hp
    set q := ⌊v * m⌋₊ with hq
    have hqm : q ≤ m := (Nat.floor_le_ceil _).trans (Nat.ceil_le.mpr hvm1)
    have hp1 : u * m ≤ (p : ℝ) := Nat.le_ceil _
    have hp2 : (p : ℝ) < u * m + 1 := Nat.ceil_lt_add_one hum
    have hq1 : (q : ℝ) ≤ v * m := Nat.floor_le hvm
    have hq2 : v * m < (q : ℝ) + 1 := Nat.lt_floor_add_one _
    have hp3 : (p : ℝ) / m < u + 1 / m := by
      rw [div_lt_iff₀ hmR, hscale]; exact hp2
    have hq3 : v - 1 / m < (q : ℝ) / m := by
      rw [lt_div_iff₀ hmR, hscale']; linarith
    have hA0 : (0 : ℝ) ≤ A := by rw [hA]; exact Nat.cast_nonneg _
    have h2 := mul_le_mul_of_nonneg_right hmε hNpos.le
    have hεN : 0 ≤ ε * N := (mul_pos hε hNpos).le
    by_cases hpq : p ≤ q
    · have hsub := card_filter_mono_interval x N (a := (p : ℝ) / m) (b := (q : ℝ) / m)
        (a' := u) (b' := v) ((le_div_iff₀ hmR).mpr hp1) ((div_le_iff₀ hmR).mpr hq1)
      have hsubR : (((Finset.range N).filter fun n =>
          (p : ℝ) / m ≤ x n ∧ x n < (q : ℝ) / m).card : ℝ) ≤ A := by
        rw [hA]; exact_mod_cast hsub
      have herr := hbound p q hpq hqm
      rw [intervalCountError_zero_eq] at herr
      have herr' := (abs_le.mp herr).1
      have hlen : v - u - 2 / m ≤ (q : ℝ) / m - (p : ℝ) / m := by
        have e : (2 : ℝ) / m = 1 / m + 1 / m := by ring
        linarith
      have h1 := mul_le_mul_of_nonneg_right hlen hNpos.le
      nlinarith
    · push_neg at hpq
      have hqp : (q : ℝ) / m < (p : ℝ) / m :=
        (div_lt_div_iff_of_pos_right hmR).mpr (by exact_mod_cast hpq)
      have hneg : v - u - 2 / m < 0 := by
        have e : (2 : ℝ) / m = 1 / m + 1 / m := by ring
        linarith
      have h1 := mul_le_mul_of_nonneg_right hneg.le hNpos.le
      nlinarith
  have key : |A - (v - u) * N| < ε * N := by
    have hεN : 0 < ε * N := mul_pos hε hNpos
    rw [abs_lt]
    constructor <;> nlinarith
  rw [Real.dist_eq, show A / N - (v - u) = (A - (v - u) * N) / N by
    rw [eq_div_iff hN0, sub_mul, div_mul_cancel₀ _ hN0], abs_div, abs_of_pos hNpos,
    div_lt_iff₀ hNpos]
  exact key

/-- Grid control of the radix orbit gives normality in base `b` (via Wall's theorem). -/
theorem isNormalReal_of_grid {b : ℕ} (hb : 2 ≤ b) {x : ℝ}
    (h : ∀ ε > 0, ∀ M₀ : ℕ, ∃ m : ℕ, M₀ ≤ m ∧ 0 < m ∧ ∀ᶠ N in atTop, ∀ p q : ℕ, p ≤ q →
      q ≤ m → |intervalCountError (radixOrbit b x) 0 N ((p : ℝ) / m) ((q : ℝ) / m)| ≤
        ε * N) :
    isNormalReal b x :=
  (isNormalReal_iff_isUniformlyDistributed_radixOrbit hb x).mpr
    (isUniformlyDistributed_of_grid (fun n => radixOrbit_mem_Ico b x n) h)

/-! ### R17 Lemma 12: closeness of reals transfers interval counts -/

/-- If `|a - c| ≤ η` and `{c}` lies in `[u, v)` with `η ≤ u` and `v + η ≤ 1`, then the
fractional parts differ by at most `η`: no wrap-around can occur. -/
theorem abs_fract_sub_le_of_mem {a c u v η : ℝ} (hac : |a - c| ≤ η) (hu : η ≤ u)
    (hv : v + η ≤ 1) (hc : u ≤ Int.fract c ∧ Int.fract c < v) :
    |Int.fract a - Int.fract c| ≤ η := by
  have hfa := Int.fract_nonneg a
  have hfa1 := Int.fract_lt_one a
  obtain ⟨h1, h2⟩ := abs_le.mp hac
  have hk : ((⌊a⌋ - ⌊c⌋ : ℤ) : ℝ) = (Int.fract c + (a - c)) - Int.fract a := by
    unfold Int.fract
    push_cast
    ring
  have hlo : (-1 : ℝ) < ((⌊a⌋ - ⌊c⌋ : ℤ) : ℝ) := by rw [hk]; linarith [hc.1]
  have hhi : ((⌊a⌋ - ⌊c⌋ : ℤ) : ℝ) < 1 := by rw [hk]; linarith [hc.2]
  have hlo' : (-1 : ℤ) < ⌊a⌋ - ⌊c⌋ := by exact_mod_cast hlo
  have hhi' : ⌊a⌋ - ⌊c⌋ < 1 := by exact_mod_cast hhi
  have hz : ⌊a⌋ = ⌊c⌋ := by omega
  have he : Int.fract a - Int.fract c = a - c := by
    unfold Int.fract
    rw [hz]
    ring
  rw [he]
  exact hac

/-- **Counting core of R17 Lemma 12, upper form.** Visits of `{Y j}` to `[u, v)` are at most
visits of `{X j}` to `[u - η, v + η)` plus the number `E` of indices where `|X j - Y j| > η`. -/
theorem card_filter_fract_le_of_close {X Y : ℕ → ℝ} {N E : ℕ} {u v η : ℝ}
    (hu : η ≤ u) (hv : v + η ≤ 1)
    (hclose : ((Finset.range N).filter fun j => ¬ |X j - Y j| ≤ η).card ≤ E) :
    ((Finset.range N).filter fun j => u ≤ Int.fract (Y j) ∧ Int.fract (Y j) < v).card ≤
      ((Finset.range N).filter fun j =>
        u - η ≤ Int.fract (X j) ∧ Int.fract (X j) < v + η).card + E := by
  calc _ ≤ (((Finset.range N).filter fun j =>
          u - η ≤ Int.fract (X j) ∧ Int.fract (X j) < v + η) ∪
          ((Finset.range N).filter fun j => ¬ |X j - Y j| ≤ η)).card := by
        apply Finset.card_le_card
        intro j hj
        obtain ⟨hjN, hjY⟩ := Finset.mem_filter.mp hj
        rw [Finset.mem_union, Finset.mem_filter, Finset.mem_filter]
        by_cases hc : |X j - Y j| ≤ η
        · left
          have hd := abs_fract_sub_le_of_mem hc hu hv hjY
          obtain ⟨d1, d2⟩ := abs_le.mp hd
          exact ⟨hjN, by linarith [hjY.1], by linarith [hjY.2]⟩
        · exact Or.inr ⟨hjN, hc⟩
    _ ≤ _ := Finset.card_union_le _ _
    _ ≤ _ := Nat.add_le_add_left hclose _

/-- **Counting core of R17 Lemma 12, lower form.** Visits of `{X j}` to `[u + η, v - η)` are
at most visits of `{Y j}` to `[u, v)` plus `E`. -/
theorem card_filter_fract_ge_of_close {X Y : ℕ → ℝ} {N E : ℕ} {u v η : ℝ}
    (hu : 0 ≤ u) (hv : v ≤ 1)
    (hclose : ((Finset.range N).filter fun j => ¬ |X j - Y j| ≤ η).card ≤ E) :
    ((Finset.range N).filter fun j =>
        u + η ≤ Int.fract (X j) ∧ Int.fract (X j) < v - η).card ≤
      ((Finset.range N).filter fun j => u ≤ Int.fract (Y j) ∧ Int.fract (Y j) < v).card + E := by
  have hclose' : ((Finset.range N).filter fun j => ¬ |Y j - X j| ≤ η).card ≤ E := by
    simpa only [abs_sub_comm] using hclose
  have := card_filter_fract_le_of_close (X := Y) (Y := X) (u := u + η) (v := v - η)
    (η := η) (by linarith) (by linarith) hclose'
  simpa only [add_sub_cancel_right, sub_add_cancel] using this

/-- Exceptional indices lie in the last `c` positions when closeness holds before them. -/
theorem card_filter_not_close_le_of_tail {X Y : ℕ → ℝ} {N c : ℕ} {η : ℝ}
    (h : ∀ j, j + c < N → |X j - Y j| ≤ η) :
    ((Finset.range N).filter fun j => ¬ |X j - Y j| ≤ η).card ≤ c := by
  calc _ ≤ (Finset.Ico (N - c) N).card := by
        apply Finset.card_le_card
        intro j hj
        obtain ⟨hjN, hjbad⟩ := Finset.mem_filter.mp hj
        rw [Finset.mem_range] at hjN
        rw [Finset.mem_Ico]
        by_contra hcon
        exact hjbad (h j (by omega))
    _ ≤ c := by rw [Nat.card_Ico]; omega

/-- Orbit points of nearby reals: `|sʲx - sʲy| = sʲ |x - y|`. -/
theorem abs_pow_mul_sub_pow_mul_le (s : ℕ) (j : ℕ) {x y δ : ℝ} (hxy : |x - y| ≤ δ) :
    |(s : ℝ) ^ j * x - (s : ℝ) ^ j * y| ≤ (s : ℝ) ^ j * δ := by
  have hs : (0 : ℝ) ≤ (s : ℝ) ^ j := pow_nonneg (Nat.cast_nonneg s) j
  rw [← mul_sub, abs_mul, abs_of_nonneg hs]
  exact mul_le_mul_of_nonneg_left hxy hs

/-! ### R17 Lemma 13: concatenation -/

/-- **R17 Lemma 13 (count form).** The count error of a concatenated time segment is at most
the sum of the errors of its two parts. -/
theorem abs_intervalCountError_append_le (s : ℕ → ℝ) (M N K : ℕ) (a b : ℝ) :
    |intervalCountError s M (N + K) a b| ≤
      |intervalCountError s M N a b| + |intervalCountError s (M + N) K a b| := by
  rw [intervalCountError_append]
  exact abs_add_le _ _

/-! ### The T22 reduction -/

open Set in
open scoped Topology in
/-- **T22 reduction.** Nested closed intervals with lengths tending to zero, the `n`-th meeting
the Liouville condition for exponent `n`, whose common point has grid-controlled radix orbits
in every base, determine a unique absolutely normal Liouville number. What remains for T22 is
to construct such intervals (R17 Algorithm 4.1, using Lemmas 8–12 and Bluhm's Lemma 3.2), to
verify the grid control from the stage conditions, and to prove computability. -/
theorem existsUnique_absolutelyNormal_liouville_of_grid (l r : ℕ → ℝ)
    (hlr : ∀ n, l n ≤ r n) (hnest : Antitone fun n => Icc (l n) (r n))
    (hsmall : Tendsto (fun n => r n - l n) atTop (𝓝 0))
    (hL : ∀ n, MeetsLiouvilleCondition (Icc (l n) (r n)) n)
    (hG : ∀ x, (∀ n, x ∈ Icc (l n) (r n)) → ∀ b : ℕ, 2 ≤ b →
      ∀ ε > 0, ∀ M₀ : ℕ, ∃ m : ℕ, M₀ ≤ m ∧ 0 < m ∧ ∀ᶠ N in atTop, ∀ p q : ℕ, p ≤ q →
        q ≤ m → |intervalCountError (radixOrbit b x) 0 N ((p : ℝ) / m) ((q : ℝ) / m)| ≤
          ε * N) :
    ∃! x : ℝ, (∀ n, x ∈ Icc (l n) (r n)) ∧ isAbsolutelyNormal x ∧ Liouville x :=
  existsUnique_absolutelyNormal_liouville_of_intervals l r hlr hnest hsmall hL
    (fun x hx b hb => isNormalReal_of_grid hb (hG x hx b hb))

end Normality
