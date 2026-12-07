module

public import Normality.FactorComplexity
public import Normality.Radix

@[expose] public section

/-!
# T23 · Factor complexity of algebraic irrationals: bridges and conditional theorem

Adamczewski–Bugeaud (R18, Theorem 1) prove that, for a fixed integer base `b ≥ 2`, the
canonical expansion of an irrational algebraic real has factor complexity with
`p(k)/k → ∞`. Their proof combines a combinatorial repetition lemma with Theorem 5 at
`β = b`, a transcendence criterion for "stammering" expansions obtained from the
p-adic Subspace Theorem.

This module formalizes only the elementary half of that derivation. The criterion
carries the entire Subspace Theorem input and is **not proved here**; it is an explicit
hypothesis, so T23 itself remains open. The verified steps are:

* `tendsto_div_atTop_iff_forall_eventually_lt`: `p(k)/k → ∞` in `ℝ` exactly when
  `κ k < p(k)` eventually, for each natural `κ`;
* canonical-digit bridges: `radixDigits b x` encodes `Int.fract x`, and algebraicity
  and irrationality pass between `x` and `Int.fract x`;
* `abs_pow_mul_sub_lt_of_radixDigits_eq`: equal digit windows of length `w` at `m` and `n`
  give an integer `M` with `|(bⁿ - bᵐ)x - M| < b⁻ʷ`;
* `exists_strictMono_repetitions_of_frequently_factorComplexity_le`: a cofinal bound
  `p(k) ≤ κ k` gives strictly increasing periods `p n`, preperiods `r n ≤ 4κ p n`, and equal
  digits at `r n + t` and `r n + p n + t` whenever `3κ t < p n`;
* `tendsto_factorComplexity_div_of_stammeringCriterion`: the divergence theorem, assuming
  `StammeringTranscendenceCriterion b`.

`StammeringTranscendenceCriterion b` is Theorem 5 of R18 with `β = b`, in the working
form with real overlap exponent `w > 1` and preperiod ratio `C`. It is an explicit
hypothesis here. `RepetitionTranscendence` is the weaker statement actually used:
only `w = 1 + 1/(3κ)` and `C = 4κ`, and only for the canonical digits of one real.
-/

namespace Normality

open Filter

/-! ### Divergence of `p(k)/k` -/

/-- Divergence of `p(k)/k` in `ℝ` is equivalent to the eventual bound `κ k < p(k)` for
every natural `κ`. -/
theorem tendsto_div_atTop_iff_forall_eventually_lt (p : ℕ → ℕ) :
    Tendsto (fun k => (p k : ℝ) / k) atTop atTop ↔
      ∀ κ : ℕ, ∀ᶠ k in atTop, κ * k < p k := by
  constructor
  · intro h κ
    filter_upwards [h.eventually_gt_atTop (κ : ℝ), eventually_ge_atTop 1] with k hk hk1
    have hkpos : (0 : ℝ) < k := by exact_mod_cast hk1
    rw [lt_div_iff₀ hkpos] at hk
    exact_mod_cast hk
  · intro h
    rw [tendsto_atTop]
    intro C
    obtain ⟨κ, hκ⟩ := exists_nat_ge C
    filter_upwards [h κ, eventually_ge_atTop 1] with k hk hk1
    have hkpos : (0 : ℝ) < k := by exact_mod_cast hk1
    rw [le_div_iff₀ hkpos]
    have hk' : (κ : ℝ) * k ≤ p k := by exact_mod_cast hk.le
    exact (mul_le_mul_of_nonneg_right hκ hkpos.le).trans hk'

/-- If `p(k)/k` does not tend to infinity, some positive natural `κ` satisfies
`p(k) ≤ κ k` for infinitely many `k`. -/
theorem exists_frequently_le_mul_of_not_tendsto {p : ℕ → ℕ}
    (h : ¬ Tendsto (fun k => (p k : ℝ) / k) atTop atTop) :
    ∃ κ : ℕ, 1 ≤ κ ∧ ∃ᶠ k in atTop, p k ≤ κ * k := by
  by_contra hne
  apply h
  rw [tendsto_div_atTop_iff_forall_eventually_lt]
  intro κ
  have h1 : ¬ ∃ᶠ k in atTop, p k ≤ (κ + 1) * k := fun hf => hne ⟨κ + 1, by omega, hf⟩
  rw [Filter.not_frequently] at h1
  filter_upwards [h1] with k hk
  calc κ * k ≤ (κ + 1) * k := Nat.mul_le_mul_right _ (Nat.le_succ κ)
    _ < p k := not_le.mp hk

/-! ### Canonical digits, the integer part and arithmetic status -/

/-- Discarding the integer part preserves algebraicity over `ℚ`. -/
theorem isAlgebraic_fract_iff (x : ℝ) : IsAlgebraic ℚ (Int.fract x) ↔ IsAlgebraic ℚ x := by
  have hz : IsAlgebraic ℚ ((⌊x⌋ : ℤ) : ℝ) := isAlgebraic_intCast _
  constructor
  · intro h
    simpa only [Int.fract_add_floor] using h.add hz
  · intro h
    simpa only [Int.self_sub_floor] using h.sub hz

/-- Discarding the integer part preserves irrationality. -/
theorem irrational_fract_iff (x : ℝ) : Irrational (Int.fract x) ↔ Irrational x := by
  rw [← Int.self_sub_floor]
  exact irrational_sub_intCast_iff

/-- The value of the canonical digit stream is algebraic exactly when `x` is. -/
theorem isAlgebraic_ofDigits_radixDigits_iff {b : ℕ} [NeZero b] (hb : 2 ≤ b) (x : ℝ) :
    IsAlgebraic ℚ (Real.ofDigits (radixDigits b x)) ↔ IsAlgebraic ℚ x := by
  rw [ofDigits_radixDigits hb, isAlgebraic_fract_iff]

/-- The value of the canonical digit stream is irrational exactly when `x` is. -/
theorem irrational_ofDigits_radixDigits_iff {b : ℕ} [NeZero b] (hb : 2 ≤ b) (x : ℝ) :
    Irrational (Real.ofDigits (radixDigits b x)) ↔ Irrational x := by
  rw [ofDigits_radixDigits hb, irrational_fract_iff]

/-! ### Equal digit windows and small linear forms -/

/-- Equal canonical digit windows of length `w` give equal radix floors at scale `bʷ`. -/
theorem radixFloor_eq_of_radixDigits_eq {b : ℕ} [NeZero b] (x : ℝ) {m n w : ℕ}
    (h : ∀ t < w, radixDigits b x (m + t) = radixDigits b x (n + t)) :
    ⌊(b : ℝ) ^ w * radixOrbit b x m⌋₊ = ⌊(b : ℝ) ^ w * radixOrbit b x n⌋₊ := by
  have hsum :
      (∑ i ∈ Finset.range w, Real.ofDigitsTerm (fun j => radixDigits b x (m + j)) i) =
        ∑ i ∈ Finset.range w, Real.ofDigitsTerm (fun j => radixDigits b x (n + j)) i := by
    refine Finset.sum_congr rfl fun i hi => ?_
    simp only [Real.ofDigitsTerm, h i (Finset.mem_range.mp hi)]
  have e1 := radixPrefix_eq_floor (b := b) x m w
  have e2 := radixPrefix_eq_floor (b := b) x n w
  rw [hsum] at e1
  exact_mod_cast e1.symm.trans e2

/-- Equal canonical digit windows of length `w` place the two orbit points within `b⁻ʷ`. -/
theorem abs_radixOrbit_sub_lt_of_radixDigits_eq {b : ℕ} [NeZero b] (x : ℝ) {m n w : ℕ}
    (h : ∀ t < w, radixDigits b x (m + t) = radixDigits b x (n + t)) :
    |radixOrbit b x n - radixOrbit b x m| < ((b : ℝ) ^ w)⁻¹ := by
  set A := ⌊(b : ℝ) ^ w * radixOrbit b x m⌋₊ with hA
  have hm := (radixFloor_eq_iff (b := b) x m w A).mp rfl
  have hn := (radixFloor_eq_iff (b := b) x n w A).mp (radixFloor_eq_of_radixDigits_eq x h).symm
  have key : ((A : ℝ) + 1) / (b : ℝ) ^ w - (A : ℝ) / (b : ℝ) ^ w = ((b : ℝ) ^ w)⁻¹ := by
    rw [← sub_div, add_sub_cancel_left, one_div]
  rw [abs_sub_lt_iff]
  constructor <;> linarith [hm.1, hm.2, hn.1, hn.2]

/-- **Linear-form bridge.** Equal canonical digit windows of length `w` starting at `m`
and `n` give an integer `M` with `|(bⁿ - bᵐ) x - M| < b⁻ʷ`. The integer part of `x`
is absorbed into `M`. -/
theorem abs_pow_mul_sub_lt_of_radixDigits_eq {b : ℕ} [NeZero b] (x : ℝ) {m n w : ℕ}
    (h : ∀ t < w, radixDigits b x (m + t) = radixDigits b x (n + t)) :
    ∃ M : ℤ, |((b : ℝ) ^ n - (b : ℝ) ^ m) * x - M| < ((b : ℝ) ^ w)⁻¹ := by
  refine ⟨⌊(b : ℝ) ^ n * x⌋ - ⌊(b : ℝ) ^ m * x⌋, ?_⟩
  have hlt := abs_radixOrbit_sub_lt_of_radixDigits_eq x h
  have e : radixOrbit b x n - radixOrbit b x m =
      ((b : ℝ) ^ n - (b : ℝ) ^ m) * x - ((⌊(b : ℝ) ^ n * x⌋ - ⌊(b : ℝ) ^ m * x⌋ : ℤ) : ℝ) := by
    simp only [radixOrbit, Int.fract]
    push_cast
    ring
  rwa [e] at hlt

/-! ### Repetitions with strictly increasing periods -/

/-- A cofinal bound `p(k) ≤ κ k` gives strictly increasing positive periods, preperiods at
most `4κ` periods, and repetition through every offset `t` with `3κ t < p`. -/
theorem exists_strictMono_repetitions_of_frequently_factorComplexity_le {b κ : ℕ}
    (s : ℕ → Fin b) (hκ : 1 ≤ κ)
    (hs : ∃ᶠ k : ℕ in atTop, factorComplexity s k ≤ κ * k) :
    ∃ r p : ℕ → ℕ, StrictMono p ∧ (∀ n, 0 < p n) ∧ (∀ n, r n ≤ (4 * κ) * p n) ∧
      ∀ n t, 3 * κ * t < p n → s (r n + t) = s (r n + p n + t) := by
  choose A P hP hL hA hrep using
    exists_unbounded_repetitions_of_frequently_factorComplexity_le s hκ hs
  let q : ℕ → ℕ := fun n => (fun m => P m + 1)^[n] 0
  have hq : ∀ n, q (n + 1) = P (q n) + 1 := fun n =>
    Function.iterate_succ_apply' (fun m => P m + 1) n 0
  refine ⟨fun n => A (q n), fun n => P (q n), strictMono_nat_of_lt_succ fun n => ?_,
    fun n => hP _, fun n => hA _, fun n => hrep _⟩
  change P (q n) < P (q (n + 1))
  rw [hq]
  exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (hL _)

/-- The repetition `3κ t < p` is periodicity on `[r, r + ⌈(1 + 1/(3κ)) p⌉)` in the form
used by Adamczewski–Bugeaud's Condition `(∗)_w`. -/
theorem forall_periodic_of_repeat {b κ r p : ℕ} {s : ℕ → Fin b} (hκ : 1 ≤ κ)
    (hrep : ∀ t, 3 * κ * t < p → s (r + t) = s (r + p + t)) :
    ∀ i, r ≤ i → i + p < r + ⌈(1 + 1 / (3 * κ : ℝ)) * p⌉₊ → s (i + p) = s i := by
  intro i hri hi
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hri
  have hlt : t + p < ⌈(1 + 1 / (3 * κ : ℝ)) * p⌉₊ := by omega
  rw [Nat.lt_ceil] at hlt
  have hκR : (1 : ℝ) ≤ κ := by exact_mod_cast hκ
  have hc : (0 : ℝ) < 3 * κ := by linarith
  have h3 : ((3 * κ * t : ℕ) : ℝ) < p := by
    push_cast at hlt ⊢
    have e : (1 + 1 / (3 * κ : ℝ)) * p = p + p / (3 * κ) := by ring
    rw [e] at hlt
    have ht : (t : ℝ) < p / (3 * κ) := by linarith
    rw [lt_div_iff₀ hc] at ht
    calc (3 * κ * t : ℝ) = t * (3 * κ) := by ring
      _ < p := ht
  have hst := hrep t (by exact_mod_cast h3)
  rw [show r + t + p = r + p + t by omega]
  exact hst.symm

/-- A cofinal bound `p(k) ≤ κ k` on the canonical digits gives the small linear forms
`|b^r (b^p - 1) x - M| < b⁻ʷ` with `p` strictly increasing, `r ≤ 4κ p` and `p ≤ 3κ w`.
These are the approximations used in the Subspace Theorem step of R18, Theorem 5. -/
theorem exists_small_linear_forms_of_frequently_factorComplexity_le {b κ : ℕ} [NeZero b]
    (x : ℝ) (hκ : 1 ≤ κ)
    (hs : ∃ᶠ k : ℕ in atTop, factorComplexity (radixDigits b x) k ≤ κ * k) :
    ∃ (r p w : ℕ → ℕ) (M : ℕ → ℤ), StrictMono p ∧ (∀ n, r n ≤ (4 * κ) * p n) ∧
      (∀ n, p n ≤ (3 * κ) * w n) ∧
      ∀ n, |(b : ℝ) ^ r n * ((b : ℝ) ^ p n - 1) * x - M n| < ((b : ℝ) ^ w n)⁻¹ := by
  obtain ⟨r, p, hp, -, hr, hrep⟩ :=
    exists_strictMono_repetitions_of_frequently_factorComplexity_le _ hκ hs
  have hcpos : 0 < 3 * κ := by omega
  have hwin : ∀ n, ∀ t < (p n + 3 * κ - 1) / (3 * κ),
      radixDigits b x (r n + t) = radixDigits b x (r n + p n + t) := by
    intro n t ht
    apply hrep n t
    have h1 := (Nat.le_div_iff_mul_le hcpos).mp (Nat.succ_le_of_lt ht)
    rw [Nat.succ_mul] at h1
    have hcomm : t * (3 * κ) = 3 * κ * t := Nat.mul_comm _ _
    omega
  have hwl : ∀ n, p n ≤ (3 * κ) * ((p n + 3 * κ - 1) / (3 * κ)) := by
    intro n
    have h1 := Nat.div_add_mod (p n + 3 * κ - 1) (3 * κ)
    have h2 := Nat.mod_lt (p n + 3 * κ - 1) hcpos
    omega
  have hM : ∀ n, ∃ M : ℤ, |(b : ℝ) ^ r n * ((b : ℝ) ^ p n - 1) * x - M| <
      ((b : ℝ) ^ ((p n + 3 * κ - 1) / (3 * κ)))⁻¹ := by
    intro n
    obtain ⟨M, hM⟩ := abs_pow_mul_sub_lt_of_radixDigits_eq x (hwin n)
    refine ⟨M, ?_⟩
    rw [show (b : ℝ) ^ r n * ((b : ℝ) ^ p n - 1) * x =
        ((b : ℝ) ^ (r n + p n) - (b : ℝ) ^ r n) * x by rw [pow_add]; ring]
    exact hM
  choose M hM using hM
  exact ⟨r, p, fun n => (p n + 3 * κ - 1) / (3 * κ), M, hp, hr, hwl, hM⟩

/-! ### The arithmetic input and the conditional divergence theorem -/

/-- Adamczewski–Bugeaud, R18 Theorem 5 with `β = b`, in working form. If the digits of an
irrational `ξ = ∑ aₖ b^{-(k+1)}` have, for some `w > 1` and `C ≥ 0`, strictly increasing
periods `s k` repeating on `[r k, r k + ⌈w s k⌉)` with `r k ≤ C s k`, then `ξ` is
transcendental. This is a consequence of the p-adic Subspace Theorem. It is **not proved**
in this project and enters only as an explicit hypothesis. -/
def StammeringTranscendenceCriterion (b : ℕ) : Prop :=
  ∀ a : ℕ → Fin b, Irrational (Real.ofDigits a) →
    ∀ w C : ℝ, 1 < w → 0 ≤ C → ∀ r s : ℕ → ℕ, StrictMono s →
      (∀ k, (r k : ℝ) ≤ C * s k) →
      (∀ k i, r k ≤ i → i + s k < r k + ⌈w * s k⌉₊ → a (i + s k) = a i) →
      Transcendental ℚ (Real.ofDigits a)

/-- The weakest arithmetic input used for one real `x`: repetitions of its canonical digits
with strictly increasing periods `p n`, preperiods `r n ≤ 4κ p n` and overlap `3κ t < p n`
force `x` to be transcendental. -/
def RepetitionTranscendence (b : ℕ) [NeZero b] (x : ℝ) : Prop :=
  ∀ κ : ℕ, 1 ≤ κ → ∀ r p : ℕ → ℕ, StrictMono p → (∀ n, r n ≤ (4 * κ) * p n) →
    (∀ n t, 3 * κ * t < p n → radixDigits b x (r n + t) = radixDigits b x (r n + p n + t)) →
    Transcendental ℚ x

/-- The integer-base stammering criterion supplies the weaker input for every irrational. -/
theorem repetitionTranscendence_of_criterion {b : ℕ} [NeZero b] (hb : 2 ≤ b)
    (hcrit : StammeringTranscendenceCriterion b) {x : ℝ} (hx : Irrational x) :
    RepetitionTranscendence b x := by
  intro κ hκ r p hp hr hrep halg
  have hκR : (1 : ℝ) ≤ κ := by exact_mod_cast hκ
  have hc : (0 : ℝ) < 3 * κ := by linarith
  have hw : (1 : ℝ) < 1 + 1 / (3 * κ) := by
    have := one_div_pos.mpr hc
    linarith
  have ht := hcrit (radixDigits b x) ((irrational_ofDigits_radixDigits_iff hb x).mpr hx)
    (1 + 1 / (3 * κ : ℝ)) (4 * κ) hw (by positivity) r p hp
    (fun n => by exact_mod_cast hr n) (fun n => forall_periodic_of_repeat hκ (hrep n))
  exact ht ((isAlgebraic_ofDigits_radixDigits_iff hb x).mpr halg)

/-- **Conditional T23, per real.** If `x` is algebraic and its canonical digits satisfy the
repetition transcendence input, then `p(k)/k → ∞`. -/
theorem tendsto_factorComplexity_div_of_repetitionTranscendence {b : ℕ} [NeZero b] {x : ℝ}
    (halg : IsAlgebraic ℚ x) (hrt : RepetitionTranscendence b x) :
    Tendsto (fun k => (factorComplexity (radixDigits b x) k : ℝ) / k) atTop atTop := by
  by_contra h
  obtain ⟨κ, hκ, hfreq⟩ :=
    exists_frequently_le_mul_of_not_tendsto (p := fun k => factorComplexity (radixDigits b x) k) h
  obtain ⟨r, p, hp, -, hr, hrep⟩ :=
    exists_strictMono_repetitions_of_frequently_factorComplexity_le (radixDigits b x) hκ hfreq
  exact hrt κ hκ r p hp hr hrep halg

/-- **Conditional T23.** Assuming Adamczewski–Bugeaud's integer-base stammering criterion
(R18, Theorem 5 with `β = b`), the canonical base-`b` expansion of every irrational
algebraic real has factor complexity with `p(k)/k → ∞`. -/
theorem tendsto_factorComplexity_div_of_stammeringCriterion {b : ℕ} [NeZero b] (hb : 2 ≤ b)
    (hcrit : StammeringTranscendenceCriterion b) {x : ℝ}
    (halg : IsAlgebraic ℚ x) (hirr : Irrational x) :
    Tendsto (fun k => (factorComplexity (radixDigits b x) k : ℝ) / k) atTop atTop :=
  tendsto_factorComplexity_div_of_repetitionTranscendence halg
    (repetitionTranscendence_of_criterion hb hcrit hirr)

end Normality
