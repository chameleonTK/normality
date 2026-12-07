module

public import Mathlib

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- A floor budget for the cumulative count after a base-power band. -/
noncomputable def powerBandBudget (g θ C : ℝ) (j : ℕ) : ℕ :=
  ⌊C * (g ^ j) ^ θ⌋₊

/-- Band budgets are nondecreasing in the band index. -/
theorem monotone_powerBandBudget {g θ C : ℝ} (hg : 1 ≤ g) (hθ : 0 ≤ θ)
    (hC : 0 ≤ C) : Monotone (powerBandBudget g θ C) := by
  intro i j hij
  exact Nat.floor_mono <| mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) (pow_le_pow_right₀ hg hij) hθ) hC

/-- Positive power-band budgets grow without bound. -/
theorem tendsto_powerBandBudget_atTop {g θ C : ℝ} (hg : 1 < g) (hθ : 0 < θ)
    (hC : 0 < C) : Tendsto (powerBandBudget g θ C) atTop atTop := by
  have htop := (tendsto_rpow_atTop hθ).comp (tendsto_pow_atTop_atTop_of_one_lt hg)
  have hscaled := htop.const_mul_atTop hC
  refine tendsto_atTop.2 (fun n => ?_)
  filter_upwards [hscaled.eventually_ge_atTop (n : ℝ)] with j hj
  exact Nat.le_floor hj

/-- Successive budgets are strictly increasing from some band onward. -/
theorem eventually_powerBandBudget_lt_succ {g θ C : ℝ} (hg : 1 < g) (hθ : 0 < θ)
    (hC : 0 < C) :
    ∀ᶠ j : ℕ in atTop, powerBandBudget g θ C j < powerBandBudget g θ C (j+1) := by
  have hg₀ : 0 < g := zero_lt_one.trans hg
  have hgθ : 1 < g ^ θ := Real.one_lt_rpow hg hθ
  have htop := (tendsto_rpow_atTop hθ).comp (tendsto_pow_atTop_atTop_of_one_lt hg)
  have hscaled := htop.const_mul_atTop (mul_pos hC (sub_pos.mpr hgθ))
  filter_upwards [hscaled.eventually_ge_atTop (1 : ℝ)] with j hj
  have hj₀ : 0 ≤ g ^ j := pow_nonneg hg₀.le _
  have hstep : C * (g ^ j) ^ θ + 1 ≤ C * (g ^ (j+1)) ^ θ := by
    rw [pow_succ, Real.mul_rpow hj₀ hg₀.le]
    change 1 ≤ C * (g ^ θ - 1) * (g ^ j) ^ θ at hj
    nlinarith only [hj]
  apply Nat.lt_of_succ_le
  apply Nat.le_floor
  push_cast
  have hfloor := Nat.floor_le (by positivity : 0 ≤ C * (g ^ j) ^ θ)
  change (powerBandBudget g θ C j : ℝ) ≤ C * (g ^ j) ^ θ at hfloor
  linarith only [hfloor, hstep]

/-- Band widths eventually fit in a suffix shorter than any prescribed
power with exponent above the counting exponent. -/
theorem eventually_powerBandBudget_width_lt {b : ℕ} {θ η C : ℝ} (hb : 2 ≤ b)
    (hθη : θ < η) (hC : 0 ≤ C) :
    ∀ᶠ j : ℕ in atTop,
      powerBandBudget (b : ℝ) θ C (j+1) - powerBandBudget (b : ℝ) θ C j <
        b ^ ⌊η * ((j+1 : ℕ) : ℝ)⌋₊ := by
  have hb₁ : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hb₀ : 0 < (b : ℝ) := zero_lt_one.trans hb₁
  have hs : Tendsto (fun j : ℕ => j+1) atTop atTop :=
    tendsto_atTop.2 fun j => eventually_atTop.2 ⟨j, fun i hi => by omega⟩
  have htop := ((tendsto_rpow_atTop (sub_pos.mpr hθη)).comp
    (tendsto_pow_atTop_atTop_of_one_lt hb₁)).comp hs
  filter_upwards [htop.eventually_gt_atTop (C * (b : ℝ))] with j hj
  let n := j+1
  let y := (b : ℝ) ^ n
  let k := ⌊η * (n : ℝ)⌋₊
  have hy : 0 < y := pow_pos hb₀ _
  have hyθ : 0 < y ^ θ := Real.rpow_pos_of_pos hy _
  have hfirst : C * y ^ θ < y ^ η / (b : ℝ) := by
    change C * (b : ℝ) < y ^ (η - θ) at hj
    rw [Real.rpow_sub hy] at hj
    apply (lt_div_iff₀ hb₀).2
    linarith only [(lt_div_iff₀ hyθ).1 hj]
  have hsecond : y ^ η / (b : ℝ) ≤ (b : ℝ) ^ k := by
    have hfloor := Nat.lt_floor_add_one (η * (n : ℝ))
    change η * (n : ℝ) < (k : ℝ) + 1 at hfloor
    have hexponent : (n : ℝ) * η - 1 ≤ (k : ℝ) := by
      rw [mul_comm (n : ℝ) η]
      linarith
    calc
      y ^ η / (b : ℝ) = (b : ℝ) ^ ((n : ℝ) * η - 1) := by
        rw [Real.rpow_sub hb₀, Real.rpow_one, Real.rpow_natCast_mul hb₀.le]
      _ ≤ (b : ℝ) ^ k := by
        rw [← Real.rpow_natCast]
        exact Real.rpow_le_rpow_of_exponent_le hb₁.le hexponent
  have hwidth : (powerBandBudget (b : ℝ) θ C n : ℝ) ≤ C * y ^ θ :=
    Nat.floor_le (mul_nonneg hC hyθ.le)
  have hbudget : powerBandBudget (b : ℝ) θ C n < b ^ k := by
    exact_mod_cast hwidth.trans_lt (hfirst.trans_le hsecond)
  exact (Nat.sub_le _ _).trans_lt hbudget

/-- The floor budget, minus any fixed initial offset, has the prescribed
normalized limit. -/
theorem tendsto_powerBandBudget_div {g θ C : ℝ} (hg : 1 < g) (hθ : 0 < θ)
    (hC : 0 ≤ C) (offset : ℝ) :
    Tendsto (fun j : ℕ => ((powerBandBudget g θ C j : ℝ) - offset) / (g ^ j) ^ θ)
      atTop (𝓝 C) := by
  have htop := (tendsto_rpow_atTop hθ).comp (tendsto_pow_atTop_atTop_of_one_lt hg)
  have hsmall : Tendsto (fun j : ℕ => (1 + |offset|) / (g ^ j) ^ θ) atTop (𝓝 0) :=
    (tendsto_const_nhds (x := 1 + |offset|)).div_atTop htop
  apply tendsto_iff_dist_tendsto_zero.2
  apply squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ hsmall
  filter_upwards [] with j
  let z := (g ^ j) ^ θ
  have hz : 0 < z := by dsimp [z]; positivity
  have hfloor := Nat.floor_le (mul_nonneg hC hz.le)
  have hlt := Nat.lt_floor_add_one (C * z)
  change (powerBandBudget g θ C j : ℝ) ≤ C * z at hfloor
  change C * z < (powerBandBudget g θ C j : ℝ) + 1 at hlt
  rw [Real.dist_eq]
  change |((powerBandBudget g θ C j : ℝ) - offset) / z - C| ≤ (1 + |offset|) / z
  have hdiff : ((powerBandBudget g θ C j : ℝ) - offset) / z - C =
      ((powerBandBudget g θ C j : ℝ) - offset - C * z) / z := by
    field_simp
  rw [hdiff, abs_div, abs_of_pos hz]
  apply div_le_div_of_nonneg_right _ hz.le
  apply abs_le.2
  constructor <;> linarith [abs_nonneg offset, le_abs_self offset, neg_abs_le offset]

/-- A polynomial-sized initial interval shifts the normalized lower
power cutoff by a factor tending to one. -/
theorem tendsto_powerBand_initialCutoff {g θ C : ℝ} (hg : 1 < g)
    (hθ : 0 < θ) (hθ₁ : θ < 1) (hC : 0 ≤ C) :
    Tendsto (fun j : ℕ => (g ^ j + C * (g ^ j) ^ θ) ^ θ / (g ^ j) ^ θ)
      atTop (𝓝 1) := by
  have hsmall := ((tendsto_rpow_neg_atTop (sub_pos.mpr hθ₁)).comp
      (tendsto_pow_atTop_atTop_of_one_lt hg)).const_mul C
  simp only [neg_sub, mul_zero] at hsmall
  have hlim := hsmall.const_add 1
  simp only [add_zero] at hlim
  have hr := (Real.continuousAt_rpow_const 1 θ (.inr hθ.le)).tendsto.comp hlim
  rw [Real.one_rpow] at hr
  apply hr.congr'
  filter_upwards [] with j
  let y := g ^ j
  have hy : 0 < y := by dsimp [y]; positivity
  have hnonneg : 0 ≤ y + C * y ^ θ := by positivity
  change (1 + C * y ^ (θ - 1)) ^ θ = (y + C * y ^ θ) ^ θ / y ^ θ
  rw [← Real.div_rpow hnonneg hy.le]
  congr 1
  rw [add_div, div_self hy.ne', Real.rpow_sub hy, Real.rpow_one, mul_div_assoc]

/-- A band count bounded above by the current budget and below by the
previous budget before the selected interval ends, or by the current
budget afterwards, obeys the desired strict envelope at every large cutoff.
The fixed offset accounts for the first band used in the construction. -/
theorem powerBand_count_envelope {g θ C : ℝ} (hg : 1 < g) (hθ : 0 < θ)
    (hθ₁ : θ < 1) (hlo : g ^ θ < C) (hhi : C < g ^ (2 : ℕ))
    (offset : ℝ) (hoff : 0 ≤ offset) :
    ∀ᶠ j : ℕ in atTop, ∀ x A : ℝ, g ^ (j+1) ≤ x → x < g ^ (j+2) →
      A ≤ (powerBandBudget g θ C (j+1) : ℝ) - offset →
      (if x ≤ g ^ (j+1) + C * (g ^ (j+1)) ^ θ then
        (powerBandBudget g θ C j : ℝ) - offset
      else (powerBandBudget g θ C (j+1) : ℝ) - offset) ≤ A →
      x ^ θ < A ∧ A < g ^ (2 : ℕ) * x ^ θ := by
  have hg0 : 0 < g := by linarith
  have hgt : 0 < g ^ θ := Real.rpow_pos_of_pos hg0 _
  have hC := (hgt.trans hlo).le
  have hs : Tendsto (fun j : ℕ => j + 1) atTop atTop :=
    tendsto_atTop.2 fun j => eventually_atTop.2 ⟨j, fun i hi => by omega⟩
  have hbudget := tendsto_powerBandBudget_div hg hθ hC offset
  have hcurrent := hbudget.comp hs
  have hprevious : Tendsto (fun j : ℕ =>
      ((powerBandBudget g θ C j : ℝ) - offset) / (g ^ (j+1)) ^ θ)
      atTop (𝓝 (C / g ^ θ)) := by
    refine (hbudget.div_const (g ^ θ)).congr' ?_
    filter_upwards [] with j
    rw [pow_succ, Real.mul_rpow (by positivity) hg0.le, div_div]
  have hone : 1 < C / g ^ θ := (lt_div_iff₀ hgt).2 (by simpa using hlo)
  obtain ⟨r, hr₁, hr₂⟩ := exists_between hone
  have hstart := (tendsto_powerBand_initialCutoff hg hθ hθ₁ hC).comp hs
  filter_upwards [hstart.eventually_lt_const hr₁, hprevious.eventually_const_lt hr₂,
    hcurrent.eventually_const_lt hlo] with j hstartj hprevj hcurj
  intro x A hx hx' hA hAlower
  let y := g ^ (j+1)
  have hy : 0 < y := by dsimp [y]; positivity
  have hyt := Real.rpow_pos_of_pos hy θ
  have hx0 : 0 ≤ x := hy.le.trans hx
  have hfloor := Nat.floor_le (mul_nonneg hC hyt.le)
  change (powerBandBudget g θ C (j+1) : ℝ) ≤ C * y ^ θ at hfloor
  constructor
  · split_ifs at hAlower with hnear
    · have hpowx := Real.rpow_le_rpow hx0 hnear hθ.le
      exact (hpowx.trans_lt (((div_lt_iff₀ hyt).1 hstartj).trans
        ((lt_div_iff₀ hyt).1 hprevj))).trans_le hAlower
    · have hpowx := Real.rpow_le_rpow hx0 hx'.le hθ.le
      rw [show g ^ (j+2) = y * g by rw [pow_succ], Real.mul_rpow hy.le hg0.le] at hpowx
      exact (hpowx.trans_lt (by simpa only [mul_comm] using (lt_div_iff₀ hyt).1 hcurj)).trans_le
        hAlower
  · calc
      A ≤ C * y ^ θ := hA.trans ((sub_le_self _ hoff).trans hfloor)
      _ < g ^ (2 : ℕ) * y ^ θ := mul_lt_mul_of_pos_right hhi hyt
      _ ≤ g ^ (2 : ℕ) * x ^ θ :=
        mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hy.le hx hθ.le) (by positivity)

end Normality
