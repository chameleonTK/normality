module

public import Normality.R17Stage
public import Normality.SchmidtStages

@[expose] public section

/-!
# The R17 construction, non-effective form

Iterating `exists_stage_interval` along cube blocks gives nested dyadic intervals whose common
point is absolutely normal and Liouville (Bugeaud's theorem, in Becher–Heiber–Slaman's form).
-/

namespace Normality

open Finset Filter
open scoped Topology

/-! ### Window starts -/

/-- The first position `p ≥ 1` with `2^m ≤ b^(p-1)`. -/
def wstart (b m : ℕ) : ℕ := Nat.clog b (2 ^ m) + 1

theorem one_le_wstart (b m : ℕ) : 1 ≤ wstart b m := Nat.le_add_left 1 _

theorem two_pow_le_pow_wstart {b : ℕ} (hb : 2 ≤ b) (m : ℕ) :
    (2 : ℝ) ^ m ≤ (b : ℝ) ^ (wstart b m - 1) := by
  rw [wstart, Nat.add_sub_cancel]
  exact_mod_cast Nat.le_pow_clog (by omega) _

theorem wstart_mono (b : ℕ) {m m' : ℕ} (h : m ≤ m') : wstart b m ≤ wstart b m' := by
  unfold wstart
  have := Nat.clog_mono_right b (Nat.pow_le_pow_right (by norm_num : 0 < 2) h)
  omega

theorem le_mul_wstart {b : ℕ} (hb : 2 ≤ b) (m : ℕ) : m ≤ b * wstart b m := by
  have h1 : 2 ^ m ≤ b ^ Nat.clog b (2 ^ m) := Nat.le_pow_clog (by omega) _
  have h2 : b ^ Nat.clog b (2 ^ m) ≤ (2 ^ b) ^ Nat.clog b (2 ^ m) :=
    Nat.pow_le_pow_left (Nat.lt_two_pow_self).le _
  rw [← pow_mul] at h2
  have h3 : m ≤ b * Nat.clog b (2 ^ m) :=
    (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).mp (h1.trans h2)
  unfold wstart
  nlinarith

theorem wstart_le {b : ℕ} (hb : 2 ≤ b) (m : ℕ) : wstart b m ≤ m + 1 := by
  unfold wstart
  have : Nat.clog b (2 ^ m) ≤ m := Nat.clog_le_of_le_pow (Nat.pow_le_pow_left hb m)
  omega

theorem pow_wstart_le {b : ℕ} (hb : 2 ≤ b) {D : ℕ} (hD : 1 ≤ D) :
    (b : ℝ) ^ wstart b D ≤ (b : ℝ) ^ 2 * 2 ^ D := by
  have h2D : 1 < 2 ^ D := Nat.one_lt_two_pow (by omega)
  have hlt := Nat.pow_pred_clog_lt_self (b := b) (by omega) h2D
  have hc : 1 ≤ Nat.clog b (2 ^ D) := by
    by_contra h
    push Not at h
    have := Nat.le_pow_clog (b := b) (by omega) (2 ^ D)
    rw [Nat.lt_one_iff.mp h, pow_zero] at this
    omega
  have hnat : b ^ wstart b D ≤ b ^ 2 * 2 ^ D := by
    unfold wstart
    have : b ^ (Nat.clog b (2 ^ D) + 1) = b ^ 2 * b ^ (Nat.clog b (2 ^ D)).pred := by
      rw [← pow_add]; congr 1; rw [Nat.pred_eq_sub_one]; omega
    rw [this]
    exact Nat.mul_le_mul_left _ hlt.le
  exact_mod_cast hnat

/-! ### Cube blocks -/

/-- Length of the cube block `[n^3, (n+1)^3)`. -/
def blen (n : ℕ) : ℕ := (n + 1) ^ 3 - n ^ 3

theorem cube_lt_succ_cube (n : ℕ) : n ^ 3 < (n + 1) ^ 3 :=
  Nat.pow_lt_pow_left (Nat.lt_succ_self n) (by norm_num)

theorem blen_ge (n : ℕ) : n * (n + 1) + 1 ≤ blen n := by
  unfold blen
  have : (n + 1) ^ 3 = n ^ 3 + (3 * n ^ 2 + 3 * n + 1) := by ring
  rw [this, Nat.add_sub_cancel_left]
  nlinarith

theorem one_le_blen (n : ℕ) : 1 ≤ blen n := (Nat.le_add_left 1 _).trans (blen_ge n)

theorem sum_Ico_inv_mul_succ_le {a : ℕ} (ha : 1 ≤ a) (N : ℕ) :
    ∑ n ∈ Ico a N, (1 : ℝ) / ((n : ℝ) * (n + 1)) ≤ 1 / a := by
  have key : ∀ N, ∑ n ∈ Ico a N, (1 : ℝ) / ((n : ℝ) * (n + 1)) ≤ 1 / a - 1 / (max a N) := by
    intro N
    induction N with
    | zero => simp
    | succ N ih =>
        by_cases h : N < a
        · rw [Ico_eq_empty (by omega)]
          simp only [sum_empty]
          rw [max_eq_left (by omega)]; simp
        · push Not at h
          rw [sum_Ico_succ_top h, max_eq_right (by omega)]
          rw [max_eq_right h] at ih
          have hN : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
          have : (1 : ℝ) / ((N : ℝ) * (N + 1)) = 1 / N - 1 / ((N + 1 : ℕ) : ℝ) := by
            push_cast; field_simp; ring
          rw [this]; linarith
  refine (key N).trans ?_
  have : (0 : ℝ) < max a N := by exact_mod_cast (show 0 < max a N by omega)
  have : 0 ≤ (1 : ℝ) / max a N := by positivity
  linarith

/-! ### Stage windows -/

/-- The window of stage `σ` (old depth `m`, new depth `D`) for base `b`, frequency `t` and
cube block `n`: the part of the block inside `[wstart b m, wstart b D)`. -/
noncomputable def stageWin (σ m D : ℕ) (i : (ℕ × ℕ) × ℕ) : RWindow :=
  ⟨i.1.1, i.1.2, max (i.2 ^ 3) (wstart i.1.1 m),
    min ((i.2 + 1) ^ 3) (wstart i.1.1 D) - max (i.2 ^ 3) (wstart i.1.1 m),
    (blen i.2 : ℝ) / (σ + 1)⟩

noncomputable def stageIdx (σ m D : ℕ) : Finset ((ℕ × ℕ) × ℕ) :=
  ((Icc 2 (σ + 1) ×ˢ Icc 1 σ) ×ˢ range (D + 2)).filter
    fun i => max (i.2 ^ 3) (wstart i.1.1 m) < min ((i.2 + 1) ^ 3) (wstart i.1.1 D)

open scoped Classical in
noncomputable def stageWindows (σ m D : ℕ) : Finset RWindow :=
  (stageIdx σ m D).image (stageWin σ m D)

theorem stageWin_admissible {σ m D : ℕ} {i : (ℕ × ℕ) × ℕ} (hi : i ∈ stageIdx σ m D) :
    (stageWin σ m D i).Admissible m := by
  simp only [stageIdx, mem_filter, mem_product, mem_Icc, mem_range] at hi
  obtain ⟨⟨⟨⟨hb, -⟩, ht, -⟩, -⟩, -⟩ := hi
  refine ⟨hb, ht, (one_le_wstart _ _).trans (le_max_right _ _), ?_, ?_⟩
  · refine (two_pow_le_pow_wstart hb m).trans ?_
    have hb' : (1 : ℝ) ≤ i.1.1 := by exact_mod_cast (show 1 ≤ i.1.1 by omega)
    exact pow_le_pow_right₀ hb' (by simp only [stageWin]; omega)
  · simp only [stageWin]
    have : (0 : ℝ) < blen i.2 := by exact_mod_cast one_le_blen i.2
    positivity

theorem stageWindows_admissible (σ m D : ℕ) : ∀ w ∈ stageWindows σ m D, w.Admissible m := by
  intro w hw
  classical
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hw
  exact stageWin_admissible hi

/-! ### The union-bound budget -/

/-- Block index threshold making the stage-`σ` budget smaller than one. -/
noncomputable def Rreq (σ : ℕ) : ℕ :=
  ⌈(σ : ℝ) ^ 2 * (((σ : ℝ) + 1) ^ 2 * (1 + 2 * stageK (σ + 1) / ∫ y, stageBump y))⌉₊

theorem stage_budget (σ m D : ℕ) (hm : (σ + 1) * (Rreq σ + 1) ^ 3 ≤ m) :
    ∑ w ∈ stageWindows σ m D, ((w.ℓ : ℝ) / w.τ ^ 2 +
      2 * stageK (σ + 1) / ((∫ y, stageBump y) * w.τ ^ 2)) < 1 := by
  classical
  set mass : ℝ := ∫ y, stageBump y with hmass
  have hmass0 : 0 < mass := stageMass_pos
  set K : ℝ := stageK (σ + 1) with hKdef
  have hK0 : 0 ≤ K := (stageK_spec (σ + 1)).1
  set C : ℝ := ((σ : ℝ) + 1) ^ 2 * (1 + 2 * K / mass) with hC
  have hC0 : 0 ≤ C := by positivity
  set R : ℕ := Rreq σ
  set g : RWindow → ℝ := fun w => (w.ℓ : ℝ) / w.τ ^ 2 + 2 * K / (mass * w.τ ^ 2) with hg
  have hg0 : ∀ w, 0 ≤ g w := fun w => by positivity
  -- each term
  have hterm : ∀ i ∈ stageIdx σ m D,
      R + 1 ≤ i.2 ∧ g (stageWin σ m D i) ≤ C * (1 / ((i.2 : ℝ) * (i.2 + 1))) := by
    intro i hi
    have hi' := hi
    simp only [stageIdx, mem_filter, mem_product, mem_Icc, mem_range] at hi'
    obtain ⟨⟨⟨⟨hb, hbσ⟩, -⟩, -⟩, hlt⟩ := hi'
    set n := i.2
    have hn : R + 1 ≤ n := by
      have h1 : m ≤ i.1.1 * wstart i.1.1 m := le_mul_wstart hb m
      have h2 : i.1.1 * wstart i.1.1 m ≤ (σ + 1) * wstart i.1.1 m := Nat.mul_le_mul_right _ hbσ
      have h3 : (R + 1) ^ 3 ≤ wstart i.1.1 m := by
        have := hm.trans (h1.trans h2)
        exact Nat.le_of_mul_le_mul_left this (by omega)
      have h4 : wstart i.1.1 m < (n + 1) ^ 3 :=
        (le_max_right _ _).trans_lt (hlt.trans_le (min_le_left _ _))
      have := (Nat.pow_lt_pow_iff_left (by norm_num : 3 ≠ 0)).mp (h3.trans_lt h4)
      omega
    refine ⟨hn, ?_⟩
    have hB1 : (1 : ℝ) ≤ blen n := by exact_mod_cast one_le_blen n
    have hB0 : (0 : ℝ) < blen n := by linarith
    have hℓ : ((stageWin σ m D i).ℓ : ℝ) ≤ blen n := by
      simp only [stageWin]
      have : min ((n + 1) ^ 3) (wstart i.1.1 D) - max (n ^ 3) (wstart i.1.1 m) ≤ blen n := by
        unfold blen
        have := min_le_left ((n + 1) ^ 3) (wstart i.1.1 D)
        have := le_max_left (n ^ 3) (wstart i.1.1 m)
        omega
      exact_mod_cast this
    have hτ : (stageWin σ m D i).τ = (blen n : ℝ) / (σ + 1) := rfl
    have hσ0 : (0 : ℝ) < σ + 1 := by positivity
    have hnn : (0 : ℝ) < (n : ℝ) * (n + 1) := by
      have : (1 : ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
      positivity
    have hBn : (n : ℝ) * (n + 1) ≤ blen n := by
      have := blen_ge n
      exact_mod_cast (show n * (n + 1) ≤ blen n by omega)
    simp only [hg, hτ]
    have e1 : ((stageWin σ m D i).ℓ : ℝ) / ((blen n : ℝ) / (σ + 1)) ^ 2 =
        ((stageWin σ m D i).ℓ : ℝ) * (σ + 1) ^ 2 / (blen n : ℝ) ^ 2 := by
      field_simp
    have e2 : 2 * K / (mass * ((blen n : ℝ) / (σ + 1)) ^ 2) =
        2 * K * (σ + 1) ^ 2 / (mass * (blen n : ℝ) ^ 2) := by
      field_simp
    rw [e1, e2]
    have b1 : ((stageWin σ m D i).ℓ : ℝ) * (σ + 1) ^ 2 / (blen n : ℝ) ^ 2 ≤
        ((σ : ℝ) + 1) ^ 2 / blen n := by
      rw [div_le_div_iff₀ (by positivity) hB0]
      have : ((stageWin σ m D i).ℓ : ℝ) * (σ + 1) ^ 2 * blen n ≤
          (blen n : ℝ) * (σ + 1) ^ 2 * blen n := by gcongr
      nlinarith
    have b2 : 2 * K * (σ + 1) ^ 2 / (mass * (blen n : ℝ) ^ 2) ≤
        ((σ : ℝ) + 1) ^ 2 * (2 * K / mass) / blen n := by
      rw [div_le_div_iff₀ (by positivity) hB0]
      have : 0 ≤ 2 * K * ((σ : ℝ) + 1) ^ 2 := by positivity
      have hh : (2 * K * ((σ : ℝ) + 1) ^ 2) * blen n * mass ≤
          (2 * K * ((σ : ℝ) + 1) ^ 2) * (blen n * blen n) * mass := by
        gcongr; nlinarith
      field_simp
      nlinarith
    calc ((stageWin σ m D i).ℓ : ℝ) * (σ + 1) ^ 2 / (blen n : ℝ) ^ 2 +
          2 * K * (σ + 1) ^ 2 / (mass * (blen n : ℝ) ^ 2)
        ≤ ((σ : ℝ) + 1) ^ 2 / blen n + ((σ : ℝ) + 1) ^ 2 * (2 * K / mass) / blen n :=
          add_le_add b1 b2
      _ = C / blen n := by rw [hC]; ring
      _ ≤ C / ((n : ℝ) * (n + 1)) := div_le_div_of_nonneg_left hC0 hnn hBn
      _ = C * (1 / ((n : ℝ) * (n + 1))) := by ring
  have hsub : stageIdx σ m D ⊆ (Icc 2 (σ + 1) ×ˢ Icc 1 σ) ×ˢ Ico (R + 1) (D + 2) := by
    intro i hi
    have hn := (hterm i hi).1
    simp only [stageIdx, mem_filter, mem_product, mem_range] at hi
    simp only [mem_product, mem_Ico]
    exact ⟨hi.1.1, hn, hi.1.2⟩
  calc ∑ w ∈ stageWindows σ m D, g w
      ≤ ∑ i ∈ stageIdx σ m D, g (stageWin σ m D i) :=
        Finset.sum_image_le_of_nonneg fun w _ => hg0 w
    _ ≤ ∑ i ∈ stageIdx σ m D, C * (1 / ((i.2 : ℝ) * (i.2 + 1))) :=
        sum_le_sum fun i hi => (hterm i hi).2
    _ ≤ ∑ i ∈ (Icc 2 (σ + 1) ×ˢ Icc 1 σ) ×ˢ Ico (R + 1) (D + 2),
          C * (1 / ((i.2 : ℝ) * (i.2 + 1))) :=
        sum_le_sum_of_subset_of_nonneg hsub fun i _ _ => by positivity
    _ = ((Icc 2 (σ + 1) ×ˢ Icc 1 σ).card : ℝ) *
          (C * ∑ n ∈ Ico (R + 1) (D + 2), (1 / ((n : ℝ) * (n + 1)))) := by
        rw [sum_product]
        simp only [← mul_sum]
        rw [sum_const, nsmul_eq_mul]
        ring
    _ ≤ ((σ : ℝ) * σ) * (C * (1 / ((R : ℝ) + 1))) := by
        have hcard : ((Icc 2 (σ + 1) ×ˢ Icc 1 σ).card : ℝ) = (σ : ℝ) * σ := by
          rw [card_product, Nat.card_Icc, Nat.card_Icc]
          rw [show σ + 1 + 1 - 2 = σ by omega, show σ + 1 - 1 = σ by omega]
          push_cast; ring
        rw [hcard]
        gcongr
        have := sum_Ico_inv_mul_succ_le (a := R + 1) (by omega) (D + 2)
        simpa using this
    _ < 1 := by
        have hR : (σ : ℝ) ^ 2 * C < R + 1 := by
          have := Nat.le_ceil ((σ : ℝ) ^ 2 * C)
          have h' : (R : ℝ) = ⌈(σ : ℝ) ^ 2 * C⌉₊ := rfl
          linarith
        rw [mul_one_div, ← mul_div_assoc, div_lt_one (by positivity)]
        nlinarith

/-! ### The recursion -/

/-- Minimal depth of stage `σ` over an interval of depth `m`: large enough for the budget of
stage `σ + 1` and for window starts to double. -/
noncomputable def Dmin (σ m : ℕ) : ℕ := (σ + 2) * (Rreq (σ + 1) + 1) ^ 3 + (σ + 3) * (2 * m + 2)

noncomputable def stepW (σ m D : ℕ) : Finset RWindow :=
  if (σ + 1) * (Rreq σ + 1) ^ 3 ≤ m then stageWindows σ m D else ∅

theorem stepW_admissible (σ m : ℕ) : ∀ D, ∀ w ∈ stepW σ m D, w.Admissible m := by
  intro D w hw
  unfold stepW at hw
  split_ifs at hw
  · exact stageWindows_admissible σ m D w hw
  · simp at hw

theorem stepW_budget (σ m D : ℕ) :
    ∑ w ∈ stepW σ m D, ((w.ℓ : ℝ) / w.τ ^ 2 +
      2 * stageK (σ + 1) / ((∫ y, stageBump y) * w.τ ^ 2)) < 1 := by
  unfold stepW
  split_ifs with h
  · exact stage_budget σ m D h
  · simp

/-- The dyadic interval with numerator `c` and depth `D`. -/
noncomputable def dyI (c D : ℕ) : Set ℝ := Set.Icc ((c : ℝ) / 2 ^ D) (((c : ℝ) + 1) / 2 ^ D)

def StageOK (σ c m : ℕ) (q : ℕ × ℕ) : Prop :=
  Dmin σ m ≤ q.2 ∧ m + 2 ≤ q.2 ∧ dyI q.1 q.2 ⊆ dyI c m ∧
  MeetsLiouvilleCondition (dyI q.1 q.2) σ ∧
  ∀ x ∈ dyI q.1 q.2, ∀ w ∈ stepW σ m q.2,
    ‖windowSum w x‖ ≤ w.τ + 2 * Real.pi * w.t * (w.b : ℝ) ^ (w.p + w.ℓ) / 2 ^ q.2

theorem exists_stageOK (σ c m : ℕ) : ∃ q, StageOK σ c m q := by
  obtain ⟨D, c', h1, h2, h3, h4, h5⟩ := exists_stage_interval c m σ (Dmin σ m) (stepW σ m)
    (stepW_admissible σ m) (stepW_budget σ m)
  exact ⟨(c', D), h1, h2, h3, h4, h5⟩

/-- The non-effective R17 sequence of dyadic intervals `(numerator, depth)`. -/
noncomputable def stState : ℕ → ℕ × ℕ
  | 0 => (0, 0)
  | σ + 1 => Classical.choose (exists_stageOK (σ + 1) (stState σ).1 (stState σ).2)

theorem stState_ok (σ : ℕ) :
    StageOK (σ + 1) (stState σ).1 (stState σ).2 (stState (σ + 1)) :=
  Classical.choose_spec (exists_stageOK (σ + 1) (stState σ).1 (stState σ).2)

/-- Depth of the `σ`-th interval. -/
noncomputable def stD (σ : ℕ) : ℕ := (stState σ).2

theorem stD_succ_ge (σ : ℕ) : stD σ + 2 ≤ stD (σ + 1) := (stState_ok σ).2.1

theorem stD_ge (σ : ℕ) : 2 * σ ≤ stD σ := by
  induction σ with
  | zero => simp [stD, stState]
  | succ σ ih => have := stD_succ_ge σ; omega

theorem stD_mono : Monotone stD :=
  monotone_nat_of_le_succ fun σ => (Nat.le_add_right _ 2).trans (stD_succ_ge σ)

theorem stD_succ_ge_Dmin (σ : ℕ) : Dmin (σ + 1) (stD σ) ≤ stD (σ + 1) := (stState_ok σ).1

/-- From stage two on, the windows are active. -/
theorem active (σ : ℕ) : (σ + 3) * (Rreq (σ + 2) + 1) ^ 3 ≤ stD (σ + 1) := by
  have := stD_succ_ge_Dmin σ
  unfold Dmin at this
  have h : (σ + 1 + 2) * (Rreq (σ + 1 + 1) + 1) ^ 3 = (σ + 3) * (Rreq (σ + 2) + 1) ^ 3 := by
    ring_nf
  omega

theorem stepW_eq (σ : ℕ) :
    stepW (σ + 2) (stD (σ + 1)) (stD (σ + 2)) = stageWindows (σ + 2) (stD (σ + 1)) (stD (σ + 2)) := by
  unfold stepW
  rw [if_pos (active σ)]

theorem wstart_double {b σ : ℕ} (hb : 2 ≤ b) (hbσ : b ≤ σ + 4) :
    2 * wstart b (stD σ) ≤ wstart b (stD (σ + 1)) := by
  have h1 := stD_succ_ge_Dmin σ
  unfold Dmin at h1
  have h2 := le_mul_wstart hb (stD (σ + 1))
  have h3 := wstart_le hb (stD σ)
  have h4 : b * (2 * stD σ + 2) ≤ b * wstart b (stD (σ + 1)) := by
    have : b * (2 * stD σ + 2) ≤ (σ + 1 + 3) * (2 * stD σ + 2) :=
      Nat.mul_le_mul_right _ (by omega)
    omega
  have h5 := Nat.le_of_mul_le_mul_left h4 (by omega)
  omega

theorem stD_tendsto : Tendsto stD atTop atTop :=
  tendsto_atTop_mono stD_ge (tendsto_id.const_mul_atTop' (by norm_num : 0 < 2))

/-- The intervals. -/
noncomputable def stI (σ : ℕ) : Set ℝ := dyI (stState σ).1 (stD σ)

theorem stI_succ_subset (σ : ℕ) : stI (σ + 1) ⊆ stI σ := (stState_ok σ).2.2.1

theorem stI_liouville (σ : ℕ) : MeetsLiouvilleCondition (stI σ) σ := by
  cases σ with
  | zero =>
      intro x hx
      refine ⟨round (2 * x), 2, by norm_num, ?_⟩
      have := abs_sub_round (2 * x)
      push_cast
      simp only [pow_zero, div_one]
      linarith
  | succ σ => exact (stState_ok σ).2.2.2.1

/-- Window bound inherited by every point of the later intervals. -/
theorem window_bound {σ b t n : ℕ} {x : ℝ} (hx : x ∈ stI (σ + 2))
    (hi : ((b, t), n) ∈ stageIdx (σ + 2) (stD (σ + 1)) (stD (σ + 2))) :
    ‖windowSum (stageWin (σ + 2) (stD (σ + 1)) (stD (σ + 2)) ((b, t), n)) x‖ ≤
      (blen n : ℝ) / (σ + 3) + 2 * Real.pi * t * (b : ℝ) ^ 2 := by
  classical
  have hok := (stState_ok (σ + 1)).2.2.2.2 x hx
  have hw : stageWin (σ + 2) (stD (σ + 1)) (stD (σ + 2)) ((b, t), n) ∈
      stepW (σ + 2) (stD (σ + 1)) (stD (σ + 2)) := by
    rw [stepW_eq]
    exact Finset.mem_image_of_mem _ hi
  have h := hok _ hw
  have hi' := hi
  simp only [stageIdx, mem_filter, mem_product, mem_Icc, mem_range] at hi'
  obtain ⟨⟨⟨⟨hb, -⟩, -⟩, -⟩, hlt⟩ := hi'
  have hD1 : 1 ≤ stD (σ + 2) := by have := stD_ge (σ + 2); omega
  have hend : max (n ^ 3) (wstart b (stD (σ + 1))) +
      (min ((n + 1) ^ 3) (wstart b (stD (σ + 2))) - max (n ^ 3) (wstart b (stD (σ + 1)))) ≤
      wstart b (stD (σ + 2)) := by
    have := min_le_right ((n + 1) ^ 3) (wstart b (stD (σ + 2)))
    omega
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have hpow : (b : ℝ) ^ (max (n ^ 3) (wstart b (stD (σ + 1))) +
      (min ((n + 1) ^ 3) (wstart b (stD (σ + 2))) - max (n ^ 3) (wstart b (stD (σ + 1))))) ≤
      (b : ℝ) ^ 2 * 2 ^ stD (σ + 2) :=
    (pow_le_pow_right₀ hb1 hend).trans (pow_wstart_le hb hD1)
  have h2D : (0 : ℝ) < 2 ^ stD (σ + 2) := by positivity
  have htr : 2 * Real.pi * t * (b : ℝ) ^ (max (n ^ 3) (wstart b (stD (σ + 1))) +
      (min ((n + 1) ^ 3) (wstart b (stD (σ + 2))) - max (n ^ 3) (wstart b (stD (σ + 1))))) /
      2 ^ stD (σ + 2) ≤ 2 * Real.pi * t * (b : ℝ) ^ 2 := by
    rw [div_le_iff₀ h2D]
    have : 0 ≤ 2 * Real.pi * t := by positivity
    calc 2 * Real.pi * t * (b : ℝ) ^ _ ≤ 2 * Real.pi * t * ((b : ℝ) ^ 2 * 2 ^ stD (σ + 2)) :=
          mul_le_mul_of_nonneg_left hpow this
      _ = _ := by ring
  have h' : ‖windowSum (stageWin (σ + 2) (stD (σ + 1)) (stD (σ + 2)) ((b, t), n)) x‖ ≤
      (blen n : ℝ) / (((σ + 2 : ℕ) : ℝ) + 1) + 2 * Real.pi * t * (b : ℝ) ^ (max (n ^ 3) (wstart b (stD (σ + 1))) +
      (min ((n + 1) ^ 3) (wstart b (stD (σ + 2))) - max (n ^ 3) (wstart b (stD (σ + 1))))) /
      2 ^ stD (σ + 2) := h
  have h3 : (((σ + 2 : ℕ) : ℝ) + 1) = (σ : ℝ) + 3 := by push_cast; ring
  rw [h3] at h'
  linarith

theorem windowSum_stageWin_eq (σ m D b t n : ℕ) (x : ℝ)
    (hp : max (n ^ 3) (wstart b m) ≤ min ((n + 1) ^ 3) (wstart b D)) :
    windowSum (stageWin σ m D ((b, t), n)) x =
      ∑ j ∈ Ico (max (n ^ 3) (wstart b m)) (min ((n + 1) ^ 3) (wstart b D)),
        polynomialPhase ((t : ℝ) * (b : ℝ) ^ j * x) := by
  rw [Finset.sum_Ico_eq_sum_range]
  rfl

/-- Window starts in a fixed base. -/
noncomputable def stA (b σ : ℕ) : ℕ := wstart b (stD σ)

theorem stA_mono (b : ℕ) : Monotone (stA b) := fun _ _ h => wstart_mono b (stD_mono h)

theorem exists_lt_stA {b : ℕ} (hb : 2 ≤ b) (N : ℕ) : ∃ s, N < stA b (s + 2) := by
  refine ⟨b * N, ?_⟩
  have h1 := le_mul_wstart hb (stD (b * N + 2))
  have h2 := stD_ge (b * N + 2)
  unfold stA
  by_contra h
  push Not at h
  have : b * wstart b (stD (b * N + 2)) ≤ b * N := Nat.mul_le_mul_left _ h
  nlinarith

theorem cube_succ_le_two_mul {n : ℕ} (hn : 4 ≤ n) : (n + 1) ^ 3 ≤ 2 * n ^ 3 := by
  have : 3 * n ^ 2 + 3 * n + 1 ≤ n ^ 3 := by nlinarith
  nlinarith

/-- **Block cancellation at the common point.** -/
theorem stI_block_bound {x : ℝ} (hx : ∀ σ, x ∈ stI σ) {b t : ℕ} (hb : 2 ≤ b) (ht : 1 ≤ t)
    {σ₁ n : ℕ} (hσb : b ≤ σ₁) (hσt : t ≤ σ₁) (hn4 : 4 ≤ n) (hnA : stA b (σ₁ + 1) ≤ n ^ 3) :
    ‖∑ j ∈ Ico (n ^ 3) ((n + 1) ^ 3), polynomialPhase ((t : ℝ) * (b : ℝ) ^ j * x)‖ ≤
      2 * (blen n : ℝ) / (σ₁ + 3) + 4 * Real.pi * t * (b : ℝ) ^ 2 := by
  classical
  have hex := exists_lt_stA hb (n ^ 3)
  set s := Nat.find hex with hsdef
  have hs1 : n ^ 3 < stA b (s + 2) := Nat.find_spec hex
  have hsσ : σ₁ ≤ s := by
    by_contra h
    push Not at h
    have := stA_mono b (show s + 2 ≤ σ₁ + 1 by omega)
    omega
  have hs0 : stA b (s + 1) ≤ n ^ 3 := by
    have := Nat.find_min hex (show s - 1 < s by omega)
    rw [show s - 1 + 2 = s + 1 by omega] at this
    omega
  set f : ℕ → ℂ := fun j => polynomialPhase ((t : ℝ) * (b : ℝ) ^ j * x)
  set e1 := min ((n + 1) ^ 3) (stA b (s + 2)) with he1
  have hlt := cube_lt_succ_cube n
  have hcube : n ^ 3 ≤ n ^ 3 := le_rfl
  have hnn3 : n ≤ n ^ 3 := by nlinarith
  have hsplit := Finset.sum_Ico_consecutive f (show n ^ 3 ≤ e1 by omega)
    (show e1 ≤ (n + 1) ^ 3 from min_le_left _ _)
  rw [← hsplit]
  -- first piece: stage `s + 2`
  have hD2 := stD_ge (s + 2)
  have hA2le : stA b (s + 2) ≤ stD (s + 2) + 1 := wstart_le hb _
  have hi1 : ((b, t), n) ∈ stageIdx (s + 2) (stD (s + 1)) (stD (s + 2)) := by
    simp only [stageIdx, mem_filter, mem_product, mem_Icc, mem_range]
    refine ⟨⟨⟨⟨hb, by omega⟩, ht, by omega⟩, by omega⟩, ?_⟩
    rw [max_eq_left (show wstart b (stD (s + 1)) ≤ n ^ 3 from hs0)]
    exact lt_min hlt hs1
  have hw1 := window_bound (σ := s) (hx (s + 2)) hi1
  rw [windowSum_stageWin_eq _ _ _ _ _ _ _ (by
      rw [max_eq_left (show wstart b (stD (s + 1)) ≤ n ^ 3 from hs0)]; exact le_min hlt.le hs1.le),
    max_eq_left (show wstart b (stD (s + 1)) ≤ n ^ 3 from hs0)] at hw1
  have hb0 : (0 : ℝ) ≤ blen n := Nat.cast_nonneg _
  have hfrac1 : (blen n : ℝ) / (s + 3) ≤ (blen n : ℝ) / (σ₁ + 3) := by
    apply div_le_div_of_nonneg_left hb0 (by positivity)
    have : (σ₁ : ℝ) ≤ s := by exact_mod_cast hsσ
    linarith
  -- second piece
  have hsecond : ‖∑ j ∈ Ico e1 ((n + 1) ^ 3), f j‖ ≤
      (blen n : ℝ) / (σ₁ + 3) + 2 * Real.pi * t * (b : ℝ) ^ 2 := by
    have hc0 : 0 ≤ 2 * Real.pi * t * (b : ℝ) ^ 2 := by positivity
    by_cases hcase : stA b (s + 2) < (n + 1) ^ 3
    · have he1' : e1 = stA b (s + 2) := min_eq_right hcase.le
      have hdbl : 2 * stA b (s + 2) ≤ stA b (s + 3) := wstart_double (σ := s + 2) hb (by omega)
      have h2n := cube_succ_le_two_mul hn4
      have hA3 : (n + 1) ^ 3 ≤ stA b (s + 3) := by omega
      have hA3le : stA b (s + 3) ≤ stD (s + 3) + 1 := wstart_le hb _
      have hD3 := stD_ge (s + 3)
      have hi2 : ((b, t), n) ∈ stageIdx (s + 3) (stD (s + 2)) (stD (s + 3)) := by
        simp only [stageIdx, mem_filter, mem_product, mem_Icc, mem_range]
        refine ⟨⟨⟨⟨hb, by omega⟩, ht, by omega⟩, by unfold stA at hA3 hA3le; omega⟩, ?_⟩
        rw [max_eq_right (show n ^ 3 ≤ wstart b (stD (s + 2)) from hs1.le),
          min_eq_left (show (n + 1) ^ 3 ≤ wstart b (stD (s + 3)) from hA3)]
        exact hcase
      have hw2 := window_bound (σ := s + 1) (hx (s + 1 + 2)) hi2
      rw [windowSum_stageWin_eq _ _ _ _ _ _ _ (by
          rw [max_eq_right (show n ^ 3 ≤ wstart b (stD (s + 2)) from hs1.le),
            min_eq_left (show (n + 1) ^ 3 ≤ wstart b (stD (s + 3)) from hA3)]; exact hcase.le),
        max_eq_right (show n ^ 3 ≤ wstart b (stD (s + 2)) from hs1.le),
        min_eq_left (show (n + 1) ^ 3 ≤ wstart b (stD (s + 3)) from hA3)] at hw2
      rw [he1']
      have hfrac2 : (blen n : ℝ) / ((s + 1 : ℕ) + 3) ≤ (blen n : ℝ) / (σ₁ + 3) := by
        apply div_le_div_of_nonneg_left hb0 (by positivity)
        have : (σ₁ : ℝ) ≤ s := by exact_mod_cast hsσ
        push_cast; linarith
      exact hw2.trans (by push_cast at hfrac2 ⊢; linarith)
    · push Not at hcase
      have he1' : e1 = (n + 1) ^ 3 := min_eq_left hcase
      rw [he1', Ico_self, sum_empty, norm_zero]
      have : 0 ≤ (blen n : ℝ) / (σ₁ + 3) := by positivity
      linarith
  calc ‖∑ j ∈ Ico (n ^ 3) e1, f j + ∑ j ∈ Ico e1 ((n + 1) ^ 3), f j‖
      ≤ ‖∑ j ∈ Ico (n ^ 3) e1, f j‖ + ‖∑ j ∈ Ico e1 ((n + 1) ^ 3), f j‖ := norm_add_le _ _
    _ ≤ ((blen n : ℝ) / (σ₁ + 3) + 2 * Real.pi * t * (b : ℝ) ^ 2) +
        ((blen n : ℝ) / (σ₁ + 3) + 2 * Real.pi * t * (b : ℝ) ^ 2) := by
        refine add_le_add ?_ hsecond
        have : ((s : ℝ) + 3) = ((s : ℕ) : ℝ) + 3 := rfl
        exact hw1.trans (by linarith)
    _ = 2 * (blen n : ℝ) / (σ₁ + 3) + 4 * Real.pi * t * (b : ℝ) ^ 2 := by ring

theorem blen_cast (n : ℕ) : (blen n : ℝ) = 3 * (n : ℝ) ^ 2 + 3 * n + 1 := by
  unfold blen
  rw [Nat.cast_sub (cube_lt_succ_cube n).le]
  push_cast; ring

theorem isNormalReal_of_mem_stI {x : ℝ} (hx : ∀ σ, x ∈ stI σ) {b : ℕ} (hb : 2 ≤ b) :
    isNormalReal b x := by
  refine schmidt_isNormalReal_of_stages hb x (a := fun n => n ^ 3) (by simp)
    (fun m n h => Nat.pow_le_pow_left h 3) (tendsto_pow_atTop (by norm_num)) ?_ ?_
  · -- sublinear gaps
    refine Asymptotics.isLittleO_iff.mpr fun c hc => ?_
    filter_upwards [eventually_ge_atTop (⌈7 / c⌉₊ + 1)] with n hn
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
    have hnc : 7 / c ≤ n := by
      have := Nat.le_ceil (7 / c)
      have : ((⌈7 / c⌉₊ : ℕ) : ℝ) + 1 ≤ n := by exact_mod_cast hn
      linarith
    have hgap : (((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ) = 3 * (n : ℝ) ^ 2 + 3 * n + 1 := blen_cast n
    simp only [hgap, Real.norm_eq_abs, Nat.cast_pow]
    rw [abs_of_nonneg (by positivity), abs_of_nonneg (by positivity)]
    have h7 : 7 ≤ c * n := by rw [div_le_iff₀ hc] at hnc; linarith
    nlinarith
  · intro t ht
    refine Asymptotics.isLittleO_iff.mpr fun ε hε => ?_
    set σ₁ : ℕ := b + t + ⌈4 / ε⌉₊ with hσ₁
    set N : ℕ := max (max 4 (stA b (σ₁ + 1))) (⌈8 * Real.pi * t * (b : ℝ) ^ 2 / ε⌉₊ + 1)
    filter_upwards [eventually_ge_atTop N] with n hn
    have hn4 : 4 ≤ n := (le_max_left _ _).trans ((le_max_left _ _).trans hn)
    have hnA : stA b (σ₁ + 1) ≤ n ^ 3 := by
      have h1 : stA b (σ₁ + 1) ≤ n := (le_max_right _ _).trans ((le_max_left _ _).trans hn)
      have : n ≤ n ^ 3 := by calc n = n ^ 1 := (pow_one n).symm
          _ ≤ n ^ 3 := Nat.pow_le_pow_right (by omega) (by norm_num)
      omega
    have hbound := stI_block_bound hx hb ht (σ₁ := σ₁) (by omega) (by omega) hn4 hnA
    show ‖∑ j ∈ Ico (n ^ 3) ((n + 1) ^ 3), polynomialPhase ((t : ℝ) * (b : ℝ) ^ j * x)‖ ≤
      ε * ‖(((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ)‖
    have hblen : (((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ) = blen n := rfl
    rw [hblen, Real.norm_eq_abs, abs_of_nonneg (Nat.cast_nonneg _)]
    refine hbound.trans ?_
    have hB : (n : ℝ) ≤ blen n := by rw [blen_cast]; nlinarith
    have hσε : 4 / ε ≤ σ₁ := by
      have := Nat.le_ceil (4 / ε)
      have : ((⌈4 / ε⌉₊ : ℕ) : ℝ) ≤ σ₁ := by exact_mod_cast (show ⌈4 / ε⌉₊ ≤ σ₁ by omega)
      linarith
    have h1 : 2 * (blen n : ℝ) / (σ₁ + 3) ≤ ε / 2 * blen n := by
      rw [div_le_iff₀ (by positivity)]
      have : 4 ≤ ε * σ₁ := by rw [div_le_iff₀ hε] at hσε; linarith
      have hb0 : (0 : ℝ) ≤ blen n := Nat.cast_nonneg _
      nlinarith
    have hnε : 8 * Real.pi * t * (b : ℝ) ^ 2 / ε ≤ n := by
      have := Nat.le_ceil (8 * Real.pi * t * (b : ℝ) ^ 2 / ε)
      have : ((⌈8 * Real.pi * t * (b : ℝ) ^ 2 / ε⌉₊ : ℕ) : ℝ) + 1 ≤ n := by
        exact_mod_cast (le_max_right _ _).trans hn
      linarith
    have h2 : 4 * Real.pi * t * (b : ℝ) ^ 2 ≤ ε / 2 * blen n := by
      rw [div_le_iff₀ hε] at hnε
      nlinarith
    linarith

/-- **Bugeaud's theorem (non-effective R17 construction).** Some real number is both absolutely
normal and Liouville; it is the common point of the nested dyadic intervals `stI`. -/
theorem exists_absolutelyNormal_liouville_stI :
    ∃ x : ℝ, (∀ σ, x ∈ stI σ) ∧ isAbsolutelyNormal x ∧ Liouville x := by
  obtain ⟨x, hx, -⟩ := existsUnique_absolutelyNormal_liouville_of_intervals
    (fun σ => ((stState σ).1 : ℝ) / 2 ^ stD σ) (fun σ => (((stState σ).1 : ℝ) + 1) / 2 ^ stD σ)
    (fun σ => div_le_div_of_nonneg_right (by linarith) (by positivity))
    (antitone_nat_of_succ_le fun σ => stI_succ_subset σ)
    (by
      have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
        (by norm_num : (1 / 2 : ℝ) < 1)).comp stD_tendsto
      refine h.congr fun σ => ?_
      simp only [Function.comp, one_div, inv_pow]
      field_simp
      ring)
    stI_liouville
    (fun x hx b hb => isNormalReal_of_mem_stI hx hb)
  exact ⟨x, hx.1, hx.2⟩

theorem exists_absolutelyNormal_liouville : ∃ x : ℝ, isAbsolutelyNormal x ∧ Liouville x := by
  obtain ⟨x, -, h⟩ := exists_absolutelyNormal_liouville_stI
  exact ⟨x, h⟩

end Normality
