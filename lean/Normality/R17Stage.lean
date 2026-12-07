module

public import Normality.R17GoodPoint
public import Normality.LiouvilleAssembly
public import Mathlib.Analysis.Calculus.BumpFunction.Normed
public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

@[expose] public section

/-!
# One stage of the R17 construction (non-effective form)

Given a dyadic interval `I = [a/2^m, (a+1)/2^m]`, a Liouville exponent `k'` and a family of
Weyl-sum windows whose union-bound budget is below one, there is a dyadic subinterval of any
sufficiently large depth on which every point meets the Liouville condition for `k'` and every
window sum is below its threshold, up to a transfer error.
-/

namespace Normality

open MeasureTheory Finset Set
open scoped FourierTransform ContDiff

/-! ### The fixed bump -/

/-- The smooth bump used at every stage: supported in `(3/8, 5/8)`. -/
noncomputable def stageBumpData : ContDiffBump (1 / 2 : ℝ) :=
  ⟨1 / 16, 1 / 8, by norm_num, by norm_num⟩

noncomputable def stageBump (y : ℝ) : ℝ := stageBumpData y

theorem stageBump_contDiff : ContDiff ℝ ∞ stageBump := stageBumpData.contDiff

theorem stageBump_hasCompactSupport : HasCompactSupport stageBump :=
  stageBumpData.hasCompactSupport

theorem stageBump_nonneg (y : ℝ) : 0 ≤ stageBump y := stageBumpData.nonneg

theorem stageMass_pos : 0 < ∫ y, stageBump y := stageBumpData.integral_pos

theorem mem_of_stageBump_pos {y : ℝ} (hy : 0 < stageBump y) : 3 / 8 < y ∧ y < 5 / 8 := by
  have hs : y ∈ Function.support (stageBumpData : ℝ → ℝ) := hy.ne'
  rw [ContDiffBump.support_eq] at hs
  have hr : stageBumpData.rOut = 1 / 8 := rfl
  have : y ∈ Metric.ball (1 / 2 : ℝ) (1 / 8) := hr ▸ hs
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at this
  constructor <;> linarith [this.1, this.2]

theorem exists_stageK (k : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      (∫ y, stageBump y) / 2 ≤ ∫ y, bluhmDensity stageBump M k y ∧
      ∀ (L : ℕ) (c : ℕ → ℂ), (∀ j, ‖c j‖ ≤ 1) → ∀ ξ : ℕ → ℝ,
        (∀ j j', j ≠ j' → (2 : ℝ) ^ (max j j') ≤ |ξ j' - ξ j|) →
        ∫ y, bluhmDensity stageBump M k y *
            ‖∑ j ∈ range L, c j * polynomialPhase (ξ j * y)‖ ^ 2 ≤
          L * (∫ y, bluhmDensity stageBump M k y) + K :=
  exists_bluhmDensity_bounds stageBump_contDiff stageBump_hasCompactSupport stageBump_nonneg
    stageMass_pos k

/-- The mean-square constant used for Bluhm exponent `k`. -/
noncomputable def stageK (k : ℕ) : ℝ := Classical.choose (exists_stageK k)

theorem stageK_spec (k : ℕ) :
    0 ≤ stageK k ∧ ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      (∫ y, stageBump y) / 2 ≤ ∫ y, bluhmDensity stageBump M k y ∧
      ∀ (L : ℕ) (c : ℕ → ℂ), (∀ j, ‖c j‖ ≤ 1) → ∀ ξ : ℕ → ℝ,
        (∀ j j', j ≠ j' → (2 : ℝ) ^ (max j j') ≤ |ξ j' - ξ j|) →
        ∫ y, bluhmDensity stageBump M k y *
            ‖∑ j ∈ range L, c j * polynomialPhase (ξ j * y)‖ ^ 2 ≤
          L * (∫ y, bluhmDensity stageBump M k y) + stageK k :=
  Classical.choose_spec (exists_stageK k)

noncomputable def stageM0 (k : ℕ) : ℕ := Classical.choose (stageK_spec k).2

theorem stageM0_spec (k : ℕ) : ∀ M : ℕ, stageM0 k ≤ M →
      (∫ y, stageBump y) / 2 ≤ ∫ y, bluhmDensity stageBump M k y ∧
      ∀ (L : ℕ) (c : ℕ → ℂ), (∀ j, ‖c j‖ ≤ 1) → ∀ ξ : ℕ → ℝ,
        (∀ j j', j ≠ j' → (2 : ℝ) ^ (max j j') ≤ |ξ j' - ξ j|) →
        ∫ y, bluhmDensity stageBump M k y *
            ‖∑ j ∈ range L, c j * polynomialPhase (ξ j * y)‖ ^ 2 ≤
          L * (∫ y, bluhmDensity stageBump M k y) + stageK k :=
  Classical.choose_spec (stageK_spec k).2

/-! ### Windows -/

/-- A Weyl-sum window: base `b`, frequency `t`, positions `[p, p + ℓ)`, threshold `τ`. -/
structure RWindow where
  b : ℕ
  t : ℕ
  p : ℕ
  ℓ : ℕ
  τ : ℝ

noncomputable def windowSum (w : RWindow) (x : ℝ) : ℂ :=
  ∑ j ∈ range w.ℓ, polynomialPhase ((w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) * x)

/-- Admissibility of a window relative to a dyadic level `m`. -/
def RWindow.Admissible (m : ℕ) (w : RWindow) : Prop :=
  2 ≤ w.b ∧ 1 ≤ w.t ∧ 1 ≤ w.p ∧ (2 : ℝ) ^ m ≤ (w.b : ℝ) ^ (w.p - 1) ∧ 0 < w.τ

theorem norm_polynomialPhase_sub_le (u v : ℝ) :
    ‖polynomialPhase u - polynomialPhase v‖ ≤ 2 * Real.pi * |u - v| := by
  have h : polynomialPhase u - polynomialPhase v =
      polynomialPhase v * (Complex.exp (Complex.I * ((2 * Real.pi * (u - v) : ℝ) : ℂ)) - 1) := by
    rw [mul_sub, mul_one, ← show polynomialPhase (u - v) =
      Complex.exp (Complex.I * ((2 * Real.pi * (u - v) : ℝ) : ℂ)) from rfl,
      ← polynomialPhase_add]
    ring_nf
  rw [h, norm_mul, norm_polynomialPhase, one_mul]
  refine Real.norm_exp_I_mul_ofReal_sub_one_le.trans ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)]

theorem sum_pow_add_le_pow {b : ℕ} (hb : 2 ≤ b) (p ℓ : ℕ) :
    ∑ j ∈ range ℓ, (b : ℝ) ^ (p + j) ≤ (b : ℝ) ^ (p + ℓ) := by
  have hb' : (2 : ℝ) ≤ b := by exact_mod_cast hb
  induction ℓ with
  | zero => simp
  | succ ℓ ih =>
      rw [sum_range_succ, show p + (ℓ + 1) = (p + ℓ) + 1 by ring, pow_succ]
      have : 0 ≤ (b : ℝ) ^ (p + ℓ) := by positivity
      nlinarith

theorem norm_windowSum_sub_le (w : RWindow) (hb : 2 ≤ w.b) {x x' : ℝ} {η : ℝ}
    (hxx : |x' - x| ≤ η) :
    ‖windowSum w x' - windowSum w x‖ ≤ 2 * Real.pi * w.t * (w.b : ℝ) ^ (w.p + w.ℓ) * η := by
  unfold windowSum
  rw [← sum_sub_distrib]
  have hη : 0 ≤ η := (abs_nonneg _).trans hxx
  calc ‖∑ j ∈ range w.ℓ, (polynomialPhase ((w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) * x') -
          polynomialPhase ((w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) * x))‖
      ≤ ∑ j ∈ range w.ℓ, 2 * Real.pi * w.t * η * (w.b : ℝ) ^ (w.p + j) := by
        refine (norm_sum_le _ _).trans (sum_le_sum fun j _ => ?_)
        refine (norm_polynomialPhase_sub_le _ _).trans ?_
        rw [← mul_sub, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ w.t * (w.b : ℝ) ^ (w.p + j))]
        have := mul_le_mul_of_nonneg_left hxx (by positivity : (0 : ℝ) ≤ w.t * (w.b : ℝ) ^ (w.p + j))
        nlinarith [Real.pi_pos]
    _ = 2 * Real.pi * w.t * η * ∑ j ∈ range w.ℓ, (w.b : ℝ) ^ (w.p + j) := by rw [mul_sum]
    _ ≤ 2 * Real.pi * w.t * η * (w.b : ℝ) ^ (w.p + w.ℓ) :=
        mul_le_mul_of_nonneg_left (sum_pow_add_le_pow hb _ _) (by positivity)
    _ = _ := by ring

/-- Frequencies of a window seen through the affine chart `y ↦ (a + y) / 2^m`. -/
noncomputable def windowFreq (m : ℕ) (w : RWindow) (j : ℕ) : ℝ :=
  (w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) / 2 ^ m

noncomputable def windowCoeff (a m : ℕ) (w : RWindow) (j : ℕ) : ℂ :=
  polynomialPhase ((w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) * a / 2 ^ m)

theorem windowSum_chart (a m : ℕ) (w : RWindow) (y : ℝ) :
    windowSum w ((a + y) / 2 ^ m) =
      ∑ j ∈ range w.ℓ, windowCoeff a m w j * polynomialPhase (windowFreq m w j * y) := by
  unfold windowSum windowCoeff windowFreq
  refine sum_congr rfl fun j _ => ?_
  rw [← polynomialPhase_add]
  congr 1
  field_simp

theorem windowFreq_sep {m : ℕ} {w : RWindow} (hw : w.Admissible m) :
    ∀ j j', j ≠ j' → (2 : ℝ) ^ (max j j') ≤ |windowFreq m w j' - windowFreq m w j| := by
  obtain ⟨hb, ht, hp, hbm, -⟩ := hw
  have hb' : (2 : ℝ) ≤ w.b := by exact_mod_cast hb
  have ht' : (1 : ℝ) ≤ w.t := by exact_mod_cast ht
  have h2m : (0 : ℝ) < 2 ^ m := by positivity
  -- the key one-sided estimate for `j < j'`
  have key : ∀ j d : ℕ, (2 : ℝ) ^ (j + d + 1) ≤
      windowFreq m w (j + d + 1) - windowFreq m w j := by
    intro j d
    unfold windowFreq
    rw [← sub_div, le_div_iff₀ h2m]
    have hpow : (w.b : ℝ) ^ (w.p + (j + d + 1)) =
        (w.b : ℝ) ^ (w.p + j) * (w.b : ℝ) ^ (d + 1) := by rw [← pow_add]; ring_nf
    have hsplit : (w.b : ℝ) ^ (w.p + j) = (w.b : ℝ) ^ (w.p - 1) * (w.b : ℝ) ^ (j + 1) := by
      rw [← pow_add]; congr 1; omega
    have hd : (w.b : ℝ) ^ d ≤ (w.b : ℝ) ^ (d + 1) - 1 := by
      rw [pow_succ]
      have : (1 : ℝ) ≤ (w.b : ℝ) ^ d := one_le_pow₀ (by linarith)
      nlinarith
    have h2b : (2 : ℝ) ^ (j + d + 1) ≤ (w.b : ℝ) ^ (j + d + 1) :=
      pow_le_pow_left₀ (by norm_num) hb' _
    have hpos1 : (0 : ℝ) ≤ (w.b : ℝ) ^ (j + 1) := by positivity
    have hpos2 : (0 : ℝ) ≤ (w.b : ℝ) ^ d := by positivity
    calc (2 : ℝ) ^ (j + d + 1) * 2 ^ m ≤ (w.b : ℝ) ^ (j + d + 1) * (w.b : ℝ) ^ (w.p - 1) :=
          mul_le_mul h2b hbm (by positivity) (by positivity)
      _ = 1 * ((w.b : ℝ) ^ (w.p - 1) * (w.b : ℝ) ^ (j + 1)) * (w.b : ℝ) ^ d := by
          rw [show j + d + 1 = (j + 1) + d by ring, pow_add]; ring
      _ ≤ (w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) * ((w.b : ℝ) ^ (d + 1) - 1) := by
          rw [← hsplit]
          have : (0 : ℝ) ≤ (w.b : ℝ) ^ (w.p + j) := by positivity
          exact mul_le_mul (mul_le_mul_of_nonneg_right ht' this) hd hpos2 (by positivity)
      _ = (w.t : ℝ) * (w.b : ℝ) ^ (w.p + (j + d + 1)) - (w.t : ℝ) * (w.b : ℝ) ^ (w.p + j) := by
          rw [hpow]; ring
  intro j j' hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨d, rfl⟩ : ∃ d, j' = j + d + 1 := ⟨j' - j - 1, by omega⟩
    rw [max_eq_right (by omega)]
    exact (key j d).trans (le_abs_self _)
  · obtain ⟨d, rfl⟩ : ∃ d, j = j' + d + 1 := ⟨j - j' - 1, by omega⟩
    rw [max_eq_left (by omega), abs_sub_comm]
    exact (key j' d).trans (le_abs_self _)

theorem continuous_polynomialPhase : Continuous polynomialPhase := by
  unfold polynomialPhase
  fun_prop

/-! ### The Liouville certificate -/

theorem liouville_near_bluhm_point_explicit {a m k' P : ℕ} (hP : 2 ≤ P)
    (hPm : (2 : ℝ) ^ (m * k') ≤ P) {y : ℝ}
    (hy : Real.distToInt ((P : ℝ) * y) < (P : ℝ) ^ (-(1 + ((k' + 1 : ℕ) : ℤ))))
    {D : ℕ} (hD : 2 * ((2 : ℝ) ^ m * P) ^ (k' + 1) ≤ 2 ^ D) {x' : ℝ}
    (hx' : |x' - (a + y) / 2 ^ m| ≤ 1 / 2 ^ D) :
    |((2 : ℝ) ^ m * P) * x' - (((P : ℤ) * a + round ((P : ℝ) * y) : ℤ) : ℝ)| <
      1 / ((2 : ℝ) ^ m * P) ^ k' := by
  have hP' : (2 : ℝ) ≤ P := by exact_mod_cast hP
  have hP0 : (0 : ℝ) < P := by linarith
  set Q : ℝ := (2 : ℝ) ^ m * P with hQ
  have hQ0 : 0 < Q := by positivity
  have hdecomp : Q * x' - (((P : ℤ) * a + round ((P : ℝ) * y) : ℤ) : ℝ) =
      Q * (x' - (a + y) / 2 ^ m) + ((P : ℝ) * y - round ((P : ℝ) * y)) := by
    rw [hQ]
    push_cast
    field_simp
    ring
  have hzpow : (P : ℝ) ^ (-(1 + ((k' + 1 : ℕ) : ℤ))) = 1 / (P : ℝ) ^ (k' + 2) := by
    rw [show (-(1 + ((k' + 1 : ℕ) : ℤ))) = -((k' + 2 : ℕ) : ℤ) by push_cast; ring,
      zpow_neg, zpow_natCast, one_div]
  have hdist : |(P : ℝ) * y - round ((P : ℝ) * y)| < 1 / (P : ℝ) ^ (k' + 2) := by
    rw [← hzpow, ← Real.distToInt_def]; exact hy
  -- `2 Q^k' ≤ P^(k'+2)`
  have hQk : 2 * Q ^ k' ≤ (P : ℝ) ^ (k' + 2) := by
    have h1 : Q ^ k' = (2 : ℝ) ^ (m * k') * (P : ℝ) ^ k' := by rw [hQ, mul_pow, pow_mul]
    rw [h1]
    have hPk : (0 : ℝ) ≤ (P : ℝ) ^ k' := by positivity
    calc 2 * ((2 : ℝ) ^ (m * k') * (P : ℝ) ^ k') ≤ 2 * ((P : ℝ) * (P : ℝ) ^ k') := by
          gcongr
      _ ≤ (P : ℝ) * ((P : ℝ) * (P : ℝ) ^ k') := by
          have : 0 ≤ (P : ℝ) * (P : ℝ) ^ k' := by positivity
          nlinarith
      _ = (P : ℝ) ^ (k' + 2) := by ring
  have hQk0 : 0 < Q ^ k' := by positivity
  have hb1 : 1 / (P : ℝ) ^ (k' + 2) ≤ 1 / (2 * Q ^ k') :=
    one_div_le_one_div_of_le (by positivity) hQk
  have hb2 : Q * (1 / 2 ^ D) ≤ 1 / (2 * Q ^ k') := by
    rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    calc Q * (2 * Q ^ k') = 2 * Q ^ (k' + 1) := by ring
      _ ≤ 2 ^ D := hD
  calc |Q * x' - (((P : ℤ) * a + round ((P : ℝ) * y) : ℤ) : ℝ)|
      ≤ |Q * (x' - (a + y) / 2 ^ m)| + |(P : ℝ) * y - round ((P : ℝ) * y)| := by
        rw [hdecomp]; exact abs_add_le _ _
    _ < Q * (1 / 2 ^ D) + 1 / (P : ℝ) ^ (k' + 2) := by
        rw [abs_mul, abs_of_pos hQ0]
        exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hx' hQ0.le) hdist
    _ ≤ 1 / (2 * Q ^ k') + 1 / (2 * Q ^ k') := add_le_add hb2 hb1
    _ = 1 / Q ^ k' := by field_simp; ring

theorem liouville_near_bluhm_point {a m k' P : ℕ} (hP : 2 ≤ P)
    (hPm : (2 : ℝ) ^ (m * k') ≤ P) {y : ℝ}
    (hy : Real.distToInt ((P : ℝ) * y) < (P : ℝ) ^ (-(1 + ((k' + 1 : ℕ) : ℤ))))
    {D : ℕ} (hD : 2 * ((2 : ℝ) ^ m * P) ^ (k' + 1) ≤ 2 ^ D) {x' : ℝ}
    (hx' : |x' - (a + y) / 2 ^ m| ≤ 1 / 2 ^ D) :
    ∃ A q : ℤ, 1 < q ∧ |(q : ℝ) * x' - A| < 1 / (q : ℝ) ^ k' := by
  refine ⟨(P : ℤ) * a + round ((P : ℝ) * y), (2 : ℤ) ^ m * P, ?_, ?_⟩
  · have h1 : (1 : ℤ) ≤ 2 ^ m := one_le_pow₀ (by norm_num)
    have h2 : (2 : ℤ) ≤ P := by exact_mod_cast hP
    nlinarith
  have hqcast : (((2 : ℤ) ^ m * P : ℤ) : ℝ) = (2 : ℝ) ^ m * P := by push_cast; rfl
  rw [hqcast]
  exact liouville_near_bluhm_point_explicit hP hPm hy hD hx'

/-! ### The stage theorem -/

/-- **One R17 stage (non-effective).** -/
theorem exists_stage_interval (a m k' Dmin : ℕ) (W : ℕ → Finset RWindow)
    (hW : ∀ D, ∀ w ∈ W D, w.Admissible m)
    (hbudget : ∀ D, ∑ w ∈ W D, ((w.ℓ : ℝ) / w.τ ^ 2 +
        2 * stageK (k' + 1) / ((∫ y, stageBump y) * w.τ ^ 2)) < 1) :
    ∃ D c : ℕ, Dmin ≤ D ∧ m + 2 ≤ D ∧
      Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D) ⊆ Icc ((a : ℝ) / 2 ^ m) ((a + 1) / 2 ^ m) ∧
      MeetsLiouvilleCondition (Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D)) k' ∧
      ∀ x ∈ Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D), ∀ w ∈ W D,
        ‖windowSum w x‖ ≤ w.τ + 2 * Real.pi * w.t * (w.b : ℝ) ^ (w.p + w.ℓ) / 2 ^ D := by
  obtain ⟨hK0, M₀, hM₀⟩ := stageK_spec (k' + 1)
  set M : ℕ := max M₀ (2 ^ (m * k')) + 1 with hMdef
  have hMM₀ : M₀ ≤ M := by omega
  have hM1 : 1 ≤ M := by omega
  have hMk : (2 : ℝ) ^ (m * k') < M := by
    have : 2 ^ (m * k') < M := by omega
    exact_mod_cast this
  set D : ℕ := max Dmin (max (m + 2) ((m + M + 1) * (k' + 1) + 1)) with hDdef
  have hDmin : Dmin ≤ D := le_max_left _ _
  have hDm : m + 2 ≤ D := (le_max_left _ _).trans (le_max_right _ _)
  have hDL : (m + M + 1) * (k' + 1) + 1 ≤ D := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨hmass, hsm⟩ := hM₀ M hMM₀
  set mass : ℝ := ∫ y, stageBump y with hmassdef
  have hmass0 : 0 < mass := stageMass_pos
  set f : ℝ → ℝ := bluhmDensity stageBump M (k' + 1) with hfdef
  have hf0 : ∀ y, 0 ≤ f y := bluhmDensity_nonneg stageBump_nonneg M (k' + 1)
  have hfc : Continuous f := continuous_bluhmDensity stageBump_contDiff.continuous M (k' + 1)
  have hfs : HasCompactSupport f := hasCompactSupport_bluhmDensity stageBump_hasCompactSupport _ _
  have hfi : Integrable f := hfc.integrable_of_hasCompactSupport hfs
  set mf : ℝ := ∫ y, f y with hmfdef
  have hmf0 : 0 < mf := by
    have : mass / 2 ≤ mf := hmass
    linarith
  set S : RWindow → ℝ → ℂ := fun w y =>
    ∑ j ∈ range w.ℓ, windowCoeff a m w j * polynomialPhase (windowFreq m w j * y) with hSdef
  have hSc : ∀ w, Continuous (S w) := fun w => by
    refine continuous_finsetSum _ fun j _ => continuous_const.mul ?_
    exact continuous_polynomialPhase.comp (continuous_const.mul continuous_id)
  set F : RWindow → ℝ → ℝ := fun w y => ‖S w y‖ ^ 2 / w.τ ^ 2 with hFdef
  have hcoeff : ∀ w j, ‖windowCoeff a m w j‖ ≤ 1 := fun w j => by
    rw [windowCoeff, norm_polynomialPhase]
  have hFint : ∀ w ∈ W D, ∫ y, f y * F w y ≤ ((w.ℓ : ℝ) * mf + stageK (k' + 1)) / w.τ ^ 2 := by
    intro w hw
    have heq : (fun y => f y * F w y) = fun y => (f y * ‖S w y‖ ^ 2) / w.τ ^ 2 := by
      ext y; simp only [hFdef]; ring
    rw [heq, integral_div]
    exact div_le_div_of_nonneg_right (hsm w.ℓ (windowCoeff a m w) (hcoeff w) (windowFreq m w)
      (windowFreq_sep (hW D w hw))) (sq_nonneg _)
  have hFi : ∀ w ∈ W D, Integrable (fun y => f y * F w y) := fun w _ => by
    refine (hfc.mul ?_).integrable_of_hasCompactSupport hfs.mul_right
    exact ((hSc w).norm.pow 2).div_const _
  have hF0 : ∀ w y, 0 ≤ F w y := fun w y => by positivity
  have hsum : ∑ w ∈ W D, ∫ y, f y * F w y < ∫ y, f y := by
    calc ∑ w ∈ W D, ∫ y, f y * F w y
        ≤ ∑ w ∈ W D, ((w.ℓ : ℝ) * mf + stageK (k' + 1)) / w.τ ^ 2 :=
          sum_le_sum fun w hw => hFint w hw
      _ ≤ ∑ w ∈ W D, mf * ((w.ℓ : ℝ) / w.τ ^ 2 +
            2 * stageK (k' + 1) / (mass * w.τ ^ 2)) := by
          refine sum_le_sum fun w hw => ?_
          have hτ : 0 < w.τ := (hW D w hw).2.2.2.2
          have hτ2 : 0 < w.τ ^ 2 := by positivity
          have hKle : stageK (k' + 1) ≤ mf * (2 * stageK (k' + 1) / mass) := by
            rw [mul_div_assoc', le_div_iff₀ hmass0]
            have : mass / 2 ≤ mf := hmass
            nlinarith
          rw [div_le_iff₀ hτ2]
          calc (w.ℓ : ℝ) * mf + stageK (k' + 1) ≤ (w.ℓ : ℝ) * mf + mf * (2 * stageK (k' + 1) / mass) :=
                by linarith
            _ = mf * ((w.ℓ : ℝ) / w.τ ^ 2 + 2 * stageK (k' + 1) / (mass * w.τ ^ 2)) * w.τ ^ 2 := by
                field_simp
      _ = mf * ∑ w ∈ W D, ((w.ℓ : ℝ) / w.τ ^ 2 +
            2 * stageK (k' + 1) / (mass * w.τ ^ 2)) := by rw [mul_sum]
      _ < mf * 1 := mul_lt_mul_of_pos_left (hbudget D) hmf0
      _ = ∫ y, f y := mul_one _
  obtain ⟨y, hfy, hgood⟩ := exists_pos_forall_lt_one_of_sum_lt (W D) hf0 hfi F hF0 hFi hsum
  -- the point `y` lies in the bump and in the Bluhm support
  have hφy : 0 < stageBump y ∧ 0 < Fourier.bluhmPrimeKernel M (k' + 1) y := by
    have h := hfy
    simp only [hfdef, bluhmDensity] at h
    rcases (pos_and_pos_or_neg_and_neg_of_mul_pos h) with h' | h'
    · exact h'
    · exact absurd h'.1 (not_lt.mpr (stageBump_nonneg y))
  obtain ⟨hy1, hy2⟩ := mem_of_stageBump_pos hφy.1
  have hysupp : y ∈ Function.support (Fourier.bluhmPrimeKernel M (k' + 1)) := hφy.2.ne'
  have hyU := Fourier.support_bluhmPrimeKernel_subset hM1 hysupp
  simp only [mem_iUnion, mem_setOf_eq] at hyU
  obtain ⟨P, hPmem, hPy⟩ := hyU
  obtain ⟨hMP, hP2M, hPprime⟩ := Fourier.mem_primeInterval.mp hPmem
  have hP2 : 2 ≤ P := hPprime.two_le
  -- the point `x` and the dyadic interval
  set x : ℝ := (a + y) / 2 ^ m with hxdef
  have h2m : (0 : ℝ) < 2 ^ m := by positivity
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hx0 : 0 ≤ x := by
    rw [hxdef]; apply div_nonneg _ h2m.le; have : (0 : ℝ) ≤ a := Nat.cast_nonneg a; linarith
  set c : ℕ := ⌊(2 : ℝ) ^ D * x⌋₊ with hcdef
  have hc1 : (c : ℝ) ≤ 2 ^ D * x := Nat.floor_le (by positivity)
  have hc2 : 2 ^ D * x < c + 1 := Nat.lt_floor_add_one _
  have hclose : ∀ x' ∈ Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D), |x' - x| ≤ 1 / 2 ^ D := by
    intro x' hx'
    obtain ⟨h1, h2⟩ := hx'
    have hxl : (c : ℝ) / 2 ^ D ≤ x := by rw [div_le_iff₀ h2D]; linarith
    have hxu : x ≤ ((c : ℝ) + 1) / 2 ^ D := by rw [le_div_iff₀ h2D]; linarith
    have hw : ((c : ℝ) + 1) / 2 ^ D - (c : ℝ) / 2 ^ D = 1 / 2 ^ D := by field_simp; ring
    rw [abs_le]
    constructor <;> linarith
  have hDpow : (2 : ℝ) ^ m * 4 ≤ 2 ^ D := by
    calc (2 : ℝ) ^ m * 4 = 2 ^ (m + 2) := by ring
      _ ≤ 2 ^ D := pow_le_pow_right₀ (by norm_num) hDm
  refine ⟨D, c, hDmin, hDm, ?_, ?_, ?_⟩
  · -- containment
    intro x' hx'
    have hc := hclose x' hx'
    rw [abs_le] at hc
    have hsmall : 1 / (2 : ℝ) ^ D ≤ 1 / 4 / 2 ^ m := by
      rw [div_div, one_div_le_one_div (by positivity) (by positivity), mul_comm]; exact hDpow
    have hxa1 : (a : ℝ) / 2 ^ m + 1 / 4 / 2 ^ m ≤ x := by
      rw [hxdef, ← add_div]; gcongr; linarith
    have hxa2 : x ≤ ((a : ℝ) + 1) / 2 ^ m - 1 / 4 / 2 ^ m := by
      rw [hxdef, ← sub_div]; gcongr; linarith
    exact ⟨by linarith [hc.1], by linarith [hc.2]⟩
  · -- Liouville condition
    intro x' hx'
    refine liouville_near_bluhm_point (a := a) hP2 (hMk.le.trans (by exact_mod_cast hMP.le)) hPy ?_
      (hclose x' hx')
    have hP' : (P : ℝ) ≤ 2 * M := by exact_mod_cast hP2M
    have hMpow : (2 : ℝ) * M ≤ 2 ^ (M + 1) := by
      have : 2 * M < 2 ^ (M + 1) := by
        have := Nat.lt_two_pow_self (n := M)
        rw [pow_succ]; omega
      exact_mod_cast this.le
    calc 2 * ((2 : ℝ) ^ m * P) ^ (k' + 1) ≤ 2 * ((2 : ℝ) ^ m * 2 ^ (M + 1)) ^ (k' + 1) := by
          gcongr; exact hP'.trans hMpow
      _ = 2 ^ ((m + M + 1) * (k' + 1) + 1) := by
          rw [← pow_add, ← pow_mul, pow_succ]; ring_nf
      _ ≤ 2 ^ D := pow_le_pow_right₀ (by norm_num) hDL
  · -- window sums
    intro x' hx' w hw
    have hτ : 0 < w.τ := (hW D w hw).2.2.2.2
    have hSy : ‖windowSum w x‖ < w.τ := by
      have hF := hgood w hw
      simp only [hFdef] at hF
      rw [div_lt_one (by positivity)] at hF
      have hSx : windowSum w x = S w y := by rw [hxdef, windowSum_chart]
      rw [hSx]
      exact lt_of_pow_lt_pow_left₀ 2 hτ.le hF
    have hdiff := norm_windowSum_sub_le w (hW D w hw).1 (hclose x' hx')
    calc ‖windowSum w x'‖ ≤ ‖windowSum w x‖ + ‖windowSum w x' - windowSum w x‖ := by
          have := norm_add_le (windowSum w x) (windowSum w x' - windowSum w x)
          rwa [add_sub_cancel] at this
      _ ≤ w.τ + 2 * Real.pi * w.t * (w.b : ℝ) ^ (w.p + w.ℓ) * (1 / 2 ^ D) :=
          add_le_add hSy.le hdiff
      _ = _ := by ring

/-- **One R17 stage, with an explicit certificate and depth bound.** -/
theorem exists_stage_interval_strong (a m k' Dmin : ℕ) (W : ℕ → Finset RWindow)
    (hW : ∀ D, ∀ w ∈ W D, w.Admissible m)
    (hbudget : ∀ D, ∑ w ∈ W D, ((w.ℓ : ℝ) / w.τ ^ 2 +
        2 * stageK (k' + 1) / ((∫ y, stageBump y) * w.τ ^ 2)) < 1) :
    ∃ D c : ℕ, Dmin ≤ D ∧ m + 2 ≤ D ∧
      D ≤ Dmin + (m + stageM0 (k' + 1) + 2 ^ (m * k') + 2) * (k' + 1) + m + 3 ∧
      Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D) ⊆ Icc ((a : ℝ) / 2 ^ m) ((a + 1) / 2 ^ m) ∧
      (∃ A q : ℤ, 1 < q ∧ q ≤ 2 ^ D ∧ ∀ x ∈ Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D),
        |(q : ℝ) * x - A| < 1 / (q : ℝ) ^ k') ∧
      ∀ x ∈ Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D), ∀ w ∈ W D,
        ‖windowSum w x‖ ≤ w.τ + 2 * Real.pi * w.t * (w.b : ℝ) ^ (w.p + w.ℓ) / 2 ^ D := by
  have hK0 := (stageK_spec (k' + 1)).1
  set M₀ := stageM0 (k' + 1) with hM₀def
  have hM₀ := stageM0_spec (k' + 1)
  set M : ℕ := max M₀ (2 ^ (m * k')) + 1 with hMdef
  have hMM₀ : M₀ ≤ M := by omega
  have hM1 : 1 ≤ M := by omega
  have hMk : (2 : ℝ) ^ (m * k') < M := by
    have : 2 ^ (m * k') < M := by omega
    exact_mod_cast this
  set D : ℕ := max Dmin (max (m + 2) ((m + M + 1) * (k' + 1) + 1)) with hDdef
  have hDmin : Dmin ≤ D := le_max_left _ _
  have hDm : m + 2 ≤ D := (le_max_left _ _).trans (le_max_right _ _)
  have hDL : (m + M + 1) * (k' + 1) + 1 ≤ D := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨hmass, hsm⟩ := hM₀ M hMM₀
  set mass : ℝ := ∫ y, stageBump y with hmassdef
  have hmass0 : 0 < mass := stageMass_pos
  set f : ℝ → ℝ := bluhmDensity stageBump M (k' + 1) with hfdef
  have hf0 : ∀ y, 0 ≤ f y := bluhmDensity_nonneg stageBump_nonneg M (k' + 1)
  have hfc : Continuous f := continuous_bluhmDensity stageBump_contDiff.continuous M (k' + 1)
  have hfs : HasCompactSupport f := hasCompactSupport_bluhmDensity stageBump_hasCompactSupport _ _
  have hfi : Integrable f := hfc.integrable_of_hasCompactSupport hfs
  set mf : ℝ := ∫ y, f y with hmfdef
  have hmf0 : 0 < mf := by
    have : mass / 2 ≤ mf := hmass
    linarith
  set S : RWindow → ℝ → ℂ := fun w y =>
    ∑ j ∈ range w.ℓ, windowCoeff a m w j * polynomialPhase (windowFreq m w j * y) with hSdef
  have hSc : ∀ w, Continuous (S w) := fun w => by
    refine continuous_finsetSum _ fun j _ => continuous_const.mul ?_
    exact continuous_polynomialPhase.comp (continuous_const.mul continuous_id)
  set F : RWindow → ℝ → ℝ := fun w y => ‖S w y‖ ^ 2 / w.τ ^ 2 with hFdef
  have hcoeff : ∀ w j, ‖windowCoeff a m w j‖ ≤ 1 := fun w j => by
    rw [windowCoeff, norm_polynomialPhase]
  have hFint : ∀ w ∈ W D, ∫ y, f y * F w y ≤ ((w.ℓ : ℝ) * mf + stageK (k' + 1)) / w.τ ^ 2 := by
    intro w hw
    have heq : (fun y => f y * F w y) = fun y => (f y * ‖S w y‖ ^ 2) / w.τ ^ 2 := by
      ext y; simp only [hFdef]; ring
    rw [heq, integral_div]
    exact div_le_div_of_nonneg_right (hsm w.ℓ (windowCoeff a m w) (hcoeff w) (windowFreq m w)
      (windowFreq_sep (hW D w hw))) (sq_nonneg _)
  have hFi : ∀ w ∈ W D, Integrable (fun y => f y * F w y) := fun w _ => by
    refine (hfc.mul ?_).integrable_of_hasCompactSupport hfs.mul_right
    exact ((hSc w).norm.pow 2).div_const _
  have hF0 : ∀ w y, 0 ≤ F w y := fun w y => by positivity
  have hsum : ∑ w ∈ W D, ∫ y, f y * F w y < ∫ y, f y := by
    calc ∑ w ∈ W D, ∫ y, f y * F w y
        ≤ ∑ w ∈ W D, ((w.ℓ : ℝ) * mf + stageK (k' + 1)) / w.τ ^ 2 :=
          sum_le_sum fun w hw => hFint w hw
      _ ≤ ∑ w ∈ W D, mf * ((w.ℓ : ℝ) / w.τ ^ 2 +
            2 * stageK (k' + 1) / (mass * w.τ ^ 2)) := by
          refine sum_le_sum fun w hw => ?_
          have hτ : 0 < w.τ := (hW D w hw).2.2.2.2
          have hτ2 : 0 < w.τ ^ 2 := by positivity
          have hKle : stageK (k' + 1) ≤ mf * (2 * stageK (k' + 1) / mass) := by
            rw [mul_div_assoc', le_div_iff₀ hmass0]
            have : mass / 2 ≤ mf := hmass
            nlinarith
          rw [div_le_iff₀ hτ2]
          calc (w.ℓ : ℝ) * mf + stageK (k' + 1) ≤ (w.ℓ : ℝ) * mf + mf * (2 * stageK (k' + 1) / mass) :=
                by linarith
            _ = mf * ((w.ℓ : ℝ) / w.τ ^ 2 + 2 * stageK (k' + 1) / (mass * w.τ ^ 2)) * w.τ ^ 2 := by
                field_simp
      _ = mf * ∑ w ∈ W D, ((w.ℓ : ℝ) / w.τ ^ 2 +
            2 * stageK (k' + 1) / (mass * w.τ ^ 2)) := by rw [mul_sum]
      _ < mf * 1 := mul_lt_mul_of_pos_left (hbudget D) hmf0
      _ = ∫ y, f y := mul_one _
  obtain ⟨y, hfy, hgood⟩ := exists_pos_forall_lt_one_of_sum_lt (W D) hf0 hfi F hF0 hFi hsum
  -- the point `y` lies in the bump and in the Bluhm support
  have hφy : 0 < stageBump y ∧ 0 < Fourier.bluhmPrimeKernel M (k' + 1) y := by
    have h := hfy
    simp only [hfdef, bluhmDensity] at h
    rcases (pos_and_pos_or_neg_and_neg_of_mul_pos h) with h' | h'
    · exact h'
    · exact absurd h'.1 (not_lt.mpr (stageBump_nonneg y))
  obtain ⟨hy1, hy2⟩ := mem_of_stageBump_pos hφy.1
  have hysupp : y ∈ Function.support (Fourier.bluhmPrimeKernel M (k' + 1)) := hφy.2.ne'
  have hyU := Fourier.support_bluhmPrimeKernel_subset hM1 hysupp
  simp only [mem_iUnion, mem_setOf_eq] at hyU
  obtain ⟨P, hPmem, hPy⟩ := hyU
  obtain ⟨hMP, hP2M, hPprime⟩ := Fourier.mem_primeInterval.mp hPmem
  have hP2 : 2 ≤ P := hPprime.two_le
  -- the point `x` and the dyadic interval
  set x : ℝ := (a + y) / 2 ^ m with hxdef
  have h2m : (0 : ℝ) < 2 ^ m := by positivity
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hx0 : 0 ≤ x := by
    rw [hxdef]; apply div_nonneg _ h2m.le; have : (0 : ℝ) ≤ a := Nat.cast_nonneg a; linarith
  set c : ℕ := ⌊(2 : ℝ) ^ D * x⌋₊ with hcdef
  have hc1 : (c : ℝ) ≤ 2 ^ D * x := Nat.floor_le (by positivity)
  have hc2 : 2 ^ D * x < c + 1 := Nat.lt_floor_add_one _
  have hclose : ∀ x' ∈ Icc ((c : ℝ) / 2 ^ D) ((c + 1) / 2 ^ D), |x' - x| ≤ 1 / 2 ^ D := by
    intro x' hx'
    obtain ⟨h1, h2⟩ := hx'
    have hxl : (c : ℝ) / 2 ^ D ≤ x := by rw [div_le_iff₀ h2D]; linarith
    have hxu : x ≤ ((c : ℝ) + 1) / 2 ^ D := by rw [le_div_iff₀ h2D]; linarith
    have hw : ((c : ℝ) + 1) / 2 ^ D - (c : ℝ) / 2 ^ D = 1 / 2 ^ D := by field_simp; ring
    rw [abs_le]
    constructor <;> linarith
  have hDpow : (2 : ℝ) ^ m * 4 ≤ 2 ^ D := by
    calc (2 : ℝ) ^ m * 4 = 2 ^ (m + 2) := by ring
      _ ≤ 2 ^ D := pow_le_pow_right₀ (by norm_num) hDm
  have hDup : D ≤ Dmin + (m + stageM0 (k' + 1) + 2 ^ (m * k') + 2) * (k' + 1) + m + 3 := by
    have h1 : M ≤ M₀ + 2 ^ (m * k') + 1 := by
      rw [hMdef]; have := max_le_add_of_nonneg (Nat.zero_le M₀) (Nat.zero_le (2 ^ (m * k'))); omega
    have h2 : (m + M + 1) * (k' + 1) ≤ (m + M₀ + 2 ^ (m * k') + 2) * (k' + 1) :=
      Nat.mul_le_mul_right _ (by omega)
    rw [hDdef]
    refine max_le (by omega) (max_le (by omega) ?_)
    rw [← hM₀def]; omega
  refine ⟨D, c, hDmin, hDm, hDup, ?_, ?_, ?_⟩
  · -- containment
    intro x' hx'
    have hc := hclose x' hx'
    rw [abs_le] at hc
    have hsmall : 1 / (2 : ℝ) ^ D ≤ 1 / 4 / 2 ^ m := by
      rw [div_div, one_div_le_one_div (by positivity) (by positivity), mul_comm]; exact hDpow
    have hxa1 : (a : ℝ) / 2 ^ m + 1 / 4 / 2 ^ m ≤ x := by
      rw [hxdef, ← add_div]; gcongr; linarith
    have hxa2 : x ≤ ((a : ℝ) + 1) / 2 ^ m - 1 / 4 / 2 ^ m := by
      rw [hxdef, ← sub_div]; gcongr; linarith
    exact ⟨by linarith [hc.1], by linarith [hc.2]⟩
  · -- Liouville certificate
    have hP' : (P : ℝ) ≤ 2 * M := by exact_mod_cast hP2M
    have hMpow : (2 : ℝ) * M ≤ 2 ^ (M + 1) := by
      have : 2 * M < 2 ^ (M + 1) := by
        have := Nat.lt_two_pow_self (n := M)
        rw [pow_succ]; omega
      exact_mod_cast this.le
    have hDq : 2 * ((2 : ℝ) ^ m * P) ^ (k' + 1) ≤ 2 ^ D := by
      calc 2 * ((2 : ℝ) ^ m * P) ^ (k' + 1) ≤ 2 * ((2 : ℝ) ^ m * 2 ^ (M + 1)) ^ (k' + 1) := by
            gcongr; exact hP'.trans hMpow
        _ = 2 ^ ((m + M + 1) * (k' + 1) + 1) := by
            rw [← pow_add, ← pow_mul, pow_succ]; ring_nf
        _ ≤ 2 ^ D := pow_le_pow_right₀ (by norm_num) hDL
    have hqcast : (((2 : ℤ) ^ m * P : ℤ) : ℝ) = (2 : ℝ) ^ m * P := by push_cast; rfl
    refine ⟨(P : ℤ) * a + round ((P : ℝ) * y), (2 : ℤ) ^ m * P, ?_, ?_, ?_⟩
    · have h1 : (1 : ℤ) ≤ 2 ^ m := one_le_pow₀ (by norm_num)
      have h2 : (2 : ℤ) ≤ P := by exact_mod_cast hP2
      nlinarith
    · have hq1 : (1 : ℝ) ≤ (2 : ℝ) ^ m * P := by
        have : (1 : ℝ) ≤ 2 ^ m := one_le_pow₀ (by norm_num)
        have : (2 : ℝ) ≤ P := by exact_mod_cast hP2
        nlinarith
      have hle : (2 : ℝ) ^ m * P ≤ 2 ^ D := by
        calc (2 : ℝ) ^ m * P ≤ ((2 : ℝ) ^ m * P) ^ (k' + 1) := le_self_pow₀ hq1 (by omega)
          _ ≤ 2 * ((2 : ℝ) ^ m * P) ^ (k' + 1) := by
              have : 0 ≤ ((2 : ℝ) ^ m * P) ^ (k' + 1) := by positivity
              linarith
          _ ≤ 2 ^ D := hDq
      have : (((2 : ℤ) ^ m * P : ℤ) : ℝ) ≤ ((2 ^ D : ℤ) : ℝ) := by
        rw [hqcast]; push_cast; exact hle
      exact_mod_cast this
    · intro x' hx'
      rw [hqcast]
      exact liouville_near_bluhm_point_explicit (a := a) hP2
        (hMk.le.trans (by exact_mod_cast hMP.le)) hPy hDq (hclose x' hx')
  · -- window sums
    intro x' hx' w hw
    have hτ : 0 < w.τ := (hW D w hw).2.2.2.2
    have hSy : ‖windowSum w x‖ < w.τ := by
      have hF := hgood w hw
      simp only [hFdef] at hF
      rw [div_lt_one (by positivity)] at hF
      have hSx : windowSum w x = S w y := by rw [hxdef, windowSum_chart]
      rw [hSx]
      exact lt_of_pow_lt_pow_left₀ 2 hτ.le hF
    have hdiff := norm_windowSum_sub_le w (hW D w hw).1 (hclose x' hx')
    calc ‖windowSum w x'‖ ≤ ‖windowSum w x‖ + ‖windowSum w x' - windowSum w x‖ := by
          have := norm_add_le (windowSum w x) (windowSum w x' - windowSum w x)
          rwa [add_sub_cancel] at this
      _ ≤ w.τ + 2 * Real.pi * w.t * (w.b : ℝ) ^ (w.p + w.ℓ) * (1 / 2 ^ D) :=
          add_le_add hSy.le hdiff
      _ = _ := by ring


end Normality
