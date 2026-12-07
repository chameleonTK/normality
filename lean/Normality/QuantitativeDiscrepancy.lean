module

public import Normality.Wall
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The signed count error on a time segment and a half-open spatial interval. -/
noncomputable def intervalCountError (s : ℕ → ℝ) (M N : ℕ) (a b : ℝ) : ℝ :=
  (∑ j ∈ Finset.range N, if a ≤ s (M + j) ∧ s (M + j) < b then (1 : ℝ) else 0) -
    (b - a) * N

theorem intervalCountError_append (s : ℕ → ℝ) (M N K : ℕ) (a b : ℝ) :
    intervalCountError s M (N + K) a b =
      intervalCountError s M N a b + intervalCountError s (M + N) K a b := by
  simp only [intervalCountError, Finset.sum_range_add, Nat.add_assoc, Nat.cast_add]
  ring

theorem intervalCountError_split (s : ℕ → ℝ) (M N : ℕ) {a b c : ℝ}
    (hab : a ≤ b) (hbc : b ≤ c) :
    intervalCountError s M N a c =
      intervalCountError s M N a b + intervalCountError s M N b c := by
  have hsign (x : ℝ) :
      (if a ≤ x ∧ x < c then (1 : ℝ) else 0) =
      (if a ≤ x ∧ x < b then (1 : ℝ) else 0) +
        (if b ≤ x ∧ x < c then (1 : ℝ) else 0) := by
    by_cases hx : x < b
    · have hxc := hx.trans_le hbc
      simp [hx, hxc, not_le_of_gt hx]
    · have hxb := le_of_not_gt hx
      have hxa := hab.trans hxb
      simp [hx, hxb, hxa]
  simp only [intervalCountError, hsign, Finset.sum_add_distrib]
  ring

theorem intervalCountError_eq_card (s : ℕ → ℝ) (M N : ℕ) (a b : ℝ) :
    intervalCountError s M N a b =
      (((Finset.range N).filter (fun j => a ≤ s (M + j) ∧ s (M + j) < b)).card : ℝ) -
        (b - a) * N := by
  simp only [intervalCountError, Finset.sum_boole]

/-- A fixed-base square-root bound for the signed count error implies
normality via the interval criterion. The constant and cutoff can depend
on the base, and the bound is for all sufficiently large prefix lengths. -/
theorem isNormalReal_of_sqrt_intervalCountError {b : ℕ} (hb : 2 ≤ b) (x C : ℝ)
    (h : ∀ᶠ N : ℕ in atTop, ∀ a d : ℝ, 0 ≤ a → a < d → d ≤ 1 →
      |intervalCountError (radixOrbit b x) 0 N a d| ≤ C * Real.sqrt N) :
    isNormalReal b x := by
  apply (isNormalReal_iff_isUniformlyDistributed_radixOrbit hb x).2
  refine ⟨fun n => radixOrbit_mem_Ico b x n, fun a d ha had hd => ?_⟩
  let f (N : ℕ) := ((((Finset.range N).filter fun j =>
    a ≤ radixOrbit b x j ∧ radixOrbit b x j < d).card : ℝ) / (N : ℝ))
  have hlim : Tendsto (fun N : ℕ => C / Real.sqrt (N : ℝ)) atTop (𝓝 0) :=
    (tendsto_const_nhds (x := C)).div_atTop
      (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
  change Tendsto f atTop (𝓝 (d - a))
  apply tendsto_iff_dist_tendsto_zero.2
  apply squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ hlim
  filter_upwards [h, eventually_gt_atTop (0 : ℕ)] with N hN hpos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hpos
  have hs : 0 < Real.sqrt (N : ℝ) := Real.sqrt_pos.2 hNpos
  rw [Real.dist_eq]
  have hdiff : f N - (d - a) = intervalCountError (radixOrbit b x) 0 N a d / (N : ℝ) := by
    rw [intervalCountError_eq_card]
    simp only [f, Nat.zero_add]
    field_simp
  rw [hdiff, abs_div, abs_of_pos hNpos]
  calc
    _ ≤ (C * Real.sqrt (N : ℝ)) / N := div_le_div_of_nonneg_right (hN a d ha had hd) hNpos.le
    _ = C / Real.sqrt (N : ℝ) := by
      apply (div_eq_div_iff hNpos.ne' hs.ne').2
      rw [mul_assoc, Real.mul_self_sqrt hNpos.le]

/-- The simultaneous signed count-error bound from the construction
suffices for the absolute normality part of its conclusion. -/
theorem isAbsolutelyNormal_of_sqrt_intervalCountError (x : ℝ) (C : ℕ → ℝ)
    (h : ∀ b : ℕ, 2 ≤ b →
      ∀ᶠ N : ℕ in atTop, ∀ a d : ℝ, 0 ≤ a → a < d → d ≤ 1 →
        |intervalCountError (radixOrbit b x) 0 N a d| ≤ C b * Real.sqrt N) :
    isAbsolutelyNormal x :=
  fun b hb => isNormalReal_of_sqrt_intervalCountError hb x (C b) (h b hb)

end Normality
