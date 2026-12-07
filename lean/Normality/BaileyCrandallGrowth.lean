module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The normalized gaps in Bailey–Crandall's growth hypothesis, with the
first positive term indexed by zero. -/
noncomputable def baileyCrandallGapRatio (c : ℕ) (m n : ℕ → ℕ) (γ : ℝ) (j : ℕ) : ℝ :=
  ((m j - m (j-1) : ℕ) : ℝ) / (c : ℝ) ^ (γ * (n j : ℝ))

/-- Eventual monotonicity bounds the normalized gaps away from zero. -/
theorem baileyCrandall_gapRatio_eventually_pos {c : ℕ} (hc : 2 ≤ c) {m n : ℕ → ℕ}
    (hm : StrictMono m) (γ : ℝ)
    (hg : ∀ᶠ j : ℕ in atTop,
      baileyCrandallGapRatio c m n γ j ≤ baileyCrandallGapRatio c m n γ (j+1)) :
    ∃ a : ℝ, 0 < a ∧ ∀ᶠ j : ℕ in atTop,
      a * (c : ℝ) ^ (γ * (n j : ℝ)) ≤ ((m j - m (j-1) : ℕ) : ℝ) := by
  have hcR : 0 < (c : ℝ) := by exact_mod_cast (show 0 < c by omega)
  obtain ⟨k, hk⟩ := eventually_atTop.1 hg
  let K := max k 1
  let a := baileyCrandallGapRatio c m n γ K
  have hK : 0 < K := by dsimp [K]; omega
  have hgap : 0 < m K - m (K-1) := Nat.sub_pos_of_lt (hm (by omega))
  refine ⟨a, div_pos (Nat.cast_pos.mpr hgap) (Real.rpow_pos_of_pos hcR _), ?_⟩
  have hmono (j : ℕ) (hj : K ≤ j) : a ≤ baileyCrandallGapRatio c m n γ j := by
    induction j, hj using Nat.le_induction with
    | base => exact le_rfl
    | succ j hj ih => exact ih.trans (hk j ((le_max_left k 1).trans hj))
  filter_upwards [eventually_ge_atTop K] with j hj
  exact (le_div_iff₀ (Real.rpow_pos_of_pos hcR _)).1 (hmono j hj)

/-- The square-root modulus error is negligible compared with the preceding
gap. The frequency-dependent multiplier can be chosen before this limit. -/
theorem tendsto_baileyCrandall_halfPower_div_gap {c : ℕ} (hc : 2 ≤ c) {m n : ℕ → ℕ}
    (hm : StrictMono m) (hn : StrictMono n) {γ : ℝ} (hγ : 1/2 < γ)
    (hg : ∀ᶠ j : ℕ in atTop,
      baileyCrandallGapRatio c m n γ j ≤ baileyCrandallGapRatio c m n γ (j+1)) :
    Tendsto (fun j : ℕ => (c : ℝ) ^ (n j / 2 : ℕ) / ((m j-m (j-1) : ℕ) : ℝ))
      atTop (𝓝 0) := by
  obtain ⟨a, ha, hgrowth⟩ := baileyCrandall_gapRatio_eventually_pos hc hm γ hg
  have hcR : (1 : ℝ) < c := by exact_mod_cast (show 1 < c by omega)
  have hcpos : (0 : ℝ) < c := zero_lt_one.trans hcR
  have hdecay : (c : ℝ) ^ (1/2-γ : ℝ) < 1 :=
    Real.rpow_lt_one_of_one_lt_of_neg hcR (sub_neg.mpr hγ)
  have htop : Tendsto n atTop atTop := by
    apply tendsto_atTop.2
    intro N
    filter_upwards [eventually_ge_atTop N] with j hj
    exact hj.trans (hn.id_le j)
  have hlim : Tendsto (fun j : ℕ =>
      ((c : ℝ) ^ (1/2-γ : ℝ)) ^ n j / a) atTop (𝓝 0) := by
    simpa only [Function.comp_apply, zero_div] using
      ((tendsto_pow_atTop_nhds_zero_of_lt_one (Real.rpow_nonneg hcpos.le _) hdecay).comp htop).div_const a
  refine squeeze_zero' (Eventually.of_forall fun _ => by positivity) ?_ hlim
  filter_upwards [hgrowth] with j hj
  have hpow : (c : ℝ) ^ (n j / 2 : ℕ) ≤ (c : ℝ) ^ ((n j : ℝ)/2) := by
    rw [← Real.rpow_natCast]
    apply Real.rpow_le_rpow_of_exponent_le hcR.le
    have hnat : (n j / 2 : ℕ)*2 ≤ n j := Nat.div_mul_le_self _ _
    have hreal : ((n j / 2 : ℕ) : ℝ)*2 ≤ (n j : ℝ) := by exact_mod_cast hnat
    linarith
  have hden : 0 < a * (c : ℝ) ^ (γ * (n j : ℝ)) :=
    mul_pos ha (Real.rpow_pos_of_pos hcpos _)
  calc
    _ ≤ (c : ℝ) ^ (n j / 2 : ℕ) / (a * (c : ℝ) ^ (γ * (n j : ℝ))) :=
      div_le_div_of_nonneg_left (by positivity) hden hj
    _ ≤ (c : ℝ) ^ ((n j : ℝ)/2) / (a * (c : ℝ) ^ (γ * (n j : ℝ))) :=
      div_le_div_of_nonneg_right hpow hden.le
    _ = ((c : ℝ) ^ (1/2-γ : ℝ)) ^ n j / a := by
      rw [← Real.rpow_mul_natCast hcpos.le, div_mul_eq_div_div_swap, ← Real.rpow_sub hcpos]
      congr 2
      ring

end Normality
