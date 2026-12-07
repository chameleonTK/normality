module

public import Normality.ContinuedFractionMeasure
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal

@[expose] public section

/-!
# Inverse branches of the Gauss map

The branch masses over a half-open interval telescope in the branch index.
-/

open Filter MeasureTheory Set
open scoped ENNReal Topology

namespace Normality

/-- The inverse image of `[a,b)` in the branch with digit `n+1`. -/
noncomputable def gaussInverseBranch (n : ℕ) (a b : ℝ) : Set ℝ :=
  Ioc ((n : ℝ) + 1 + b)⁻¹ ((n : ℝ) + 1 + a)⁻¹

local instance : NullSingletonClass gaussMeasure where
  measure_singleton x := gaussMeasure_absolutelyContinuous <|
    Measure.absolutelyContinuous_of_le Measure.restrict_le_self (measure_singleton x)

private noncomputable def branchBoundary (a b : ℝ) (n : ℕ) : ℝ :=
  Real.log (((n : ℝ) + 1 + b) / ((n : ℝ) + 1 + a))

private theorem log_one_add_inv {u : ℝ} (hu : 0 < u) :
    Real.log (1 + u⁻¹) = Real.log (u + 1) - Real.log u := by
  rw [show 1 + u⁻¹ = (u+1)/u by field_simp]
  exact Real.log_div (by positivity) hu.ne'

private theorem gaussInverseBranch_measure_formula {a b : ℝ}
    (ha : 0 ≤ a) (hab : a ≤ b) (n : ℕ) :
    gaussMeasure (gaussInverseBranch n a b) =
      ENNReal.ofReal ((Real.log 2)⁻¹ * (branchBoundary a b n - branchBoundary a b (n+1))) := by
  let u : ℝ := n + 1 + a
  let v : ℝ := n + 1 + b
  have hb := ha.trans hab
  have hu : 0 < u := by dsimp [u]; positivity
  have hv : 0 < v := by dsimp [v]; positivity
  have huv : u ≤ v := by dsimp [u, v]; linarith
  have hu₁ : u⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by
    dsimp [u]
    linarith [Nat.cast_nonneg (α := ℝ) n])
  change gaussMeasure (Ioc v⁻¹ u⁻¹) = _
  rw [measure_congr Ioc_ae_eq_Icc,
    gaussMeasure_Icc (inv_nonneg.mpr hv.le) ((inv_le_inv₀ hv hu).2 huv) hu₁]
  congr 2
  have hshift : branchBoundary a b (n+1) = Real.log ((v+1)/(u+1)) := by
    unfold branchBoundary
    push_cast
    congr 2 <;> dsimp [u, v] <;> ring
  rw [hshift]
  change Real.log ((1 + u⁻¹) / (1 + v⁻¹)) =
    Real.log (v/u) - Real.log ((v+1)/(u+1))
  rw [Real.log_div (by positivity) (by positivity), log_one_add_inv hu,
    log_one_add_inv hv, Real.log_div hv.ne' hu.ne',
    Real.log_div (by positivity : v + 1 ≠ 0) (by positivity : u + 1 ≠ 0)]
  ring

private theorem tendsto_branchBoundary {a b : ℝ} (ha : 0 ≤ a) :
    Tendsto (branchBoundary a b) atTop (𝓝 0) := by
  have hdenom : Tendsto (fun n : ℕ => (n : ℝ) + 1 + a) atTop atTop :=
    tendsto_atTop_add_const_right _ a
      (tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop)
  have hi := tendsto_inv_atTop_zero.comp hdenom
  have hr := (hi.const_mul (b-a)).const_add 1
  have hratio : Tendsto (fun n : ℕ => ((n : ℝ) + 1 + b) / ((n : ℝ) + 1 + a))
      atTop (𝓝 1) := by
    simp only [mul_zero, add_zero] at hr
    apply hr.congr
    intro n
    change 1 + (b-a) * ((n : ℝ) + 1 + a)⁻¹ = _
    have hpos : 0 < (n : ℝ) + 1 + a := by positivity
    field_simp
    ring
  have hlog := (Real.continuousAt_log one_ne_zero).tendsto.comp hratio
  change Tendsto (branchBoundary a b) atTop (𝓝 (Real.log 1)) at hlog
  simpa using hlog

/-- The inverse branches over a subinterval of the unit interval have total
mass equal to that of the subinterval itself. -/
theorem hasSum_gaussInverseBranch_measure {a b : ℝ} (ha : 0 ≤ a)
    (hab : a ≤ b) (hb : b ≤ 1) :
    HasSum (fun n : ℕ => gaussMeasure (gaussInverseBranch n a b))
      (gaussMeasure (Ico a b)) := by
  let K : ℝ := (Real.log 2)⁻¹
  have hK : 0 ≤ K := inv_nonneg.mpr (Real.log_nonneg (by norm_num))
  let f (n : ℕ) := K * (branchBoundary a b n - branchBoundary a b (n+1))
  have hf (n : ℕ) : gaussMeasure (gaussInverseBranch n a b) = ENNReal.ofReal (f n) :=
    gaussInverseBranch_measure_formula ha hab n
  have hf₀ (n : ℕ) : 0 ≤ f n := by
    have hb₀ := ha.trans hab
    dsimp [f]
    apply mul_nonneg hK
    apply sub_nonneg.mpr
    unfold branchBoundary
    push_cast
    have hp : 0 < (n : ℝ) + 1 + a := by positivity
    have hq : 0 < (n : ℝ) + 1 + 1 + a := by positivity
    apply Real.strictMonoOn_log.monotoneOn
      (show 0 < ((n : ℝ) + 1 + 1 + b) / ((n : ℝ) + 1 + 1 + a) by positivity)
      (show 0 < ((n : ℝ) + 1 + b) / ((n : ℝ) + 1 + a) by positivity)
    apply (div_le_div_iff₀ hq hp).2
    nlinarith only [hab]
  have hfinite (m : ℕ) : ∑ n ∈ Finset.range m, f n =
      K * (branchBoundary a b 0 - branchBoundary a b m) := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      dsimp [f]
      ring
  rw [ENNReal.hasSum_iff_tendsto_nat, measure_congr Ico_ae_eq_Icc,
    gaussMeasure_Icc ha hab hb]
  simp_rw [hf, ← ENNReal.ofReal_sum_of_nonneg (fun i _ => hf₀ i), hfinite]
  have hlim := (tendsto_const_nhds (x := branchBoundary a b 0)).sub
    (tendsto_branchBoundary (b := b) ha)
  have hscaled := hlim.const_mul K
  simpa [K, branchBoundary, Function.comp_def] using
    (ENNReal.continuous_ofReal.tendsto _).comp hscaled

/-- The Gauss preimage of a subinterval, restricted to positive arguments
within the unit interval, is exactly the union of its inverse branches. -/
theorem gaussMap_preimage_Ico_inter {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    Ioc 0 1 ∩ gaussMap ⁻¹' Ico a b = ⋃ n : ℕ, gaussInverseBranch n a b := by
  ext x
  constructor
  · rintro ⟨⟨hx₀, hx₁⟩, hx⟩
    have hx : a ≤ gaussMap x ∧ gaussMap x < b := hx
    have hi : 0 < x⁻¹ := inv_pos.mpr hx₀
    have hi₁ : 1 ≤ x⁻¹ := by
      simpa using (inv_le_inv₀ zero_lt_one hx₀).2 hx₁
    let d : ℕ := ⌊x⁻¹⌋₊
    have hd : 1 ≤ d := Nat.le_floor (by simpa using hi₁)
    let n := d - 1
    have hn : n + 1 = d := Nat.sub_add_cancel hd
    have hnR : (n : ℝ) + 1 = (d : ℝ) := by exact_mod_cast hn
    have hfract : gaussMap x = x⁻¹ - (d : ℝ) := by
      unfold gaussMap Int.fract
      rw [← natCast_floor_eq_intCast_floor hi.le]
    have hla : (n : ℝ) + 1 + a ≤ x⁻¹ := by rw [hnR]; linarith [hx.1]
    have hub : x⁻¹ < (n : ℝ) + 1 + b := by rw [hnR]; linarith [hx.2]
    have hp : 0 < (n : ℝ) + 1 + a := by positivity
    have hq : 0 < (n : ℝ) + 1 + b := hp.trans_le (by linarith)
    refine mem_iUnion.2 ⟨n, ?_, ?_⟩
    · simpa using (inv_lt_inv₀ hq hi).2 hub
    · simpa using (inv_le_inv₀ hi hp).2 hla
  · intro hx
    obtain ⟨n, hl, hu⟩ := mem_iUnion.1 hx
    have hp : 0 < (n : ℝ) + 1 + a := by positivity
    have hq : 0 < (n : ℝ) + 1 + b := hp.trans_le (by linarith)
    have hx₀ : 0 < x := (inv_pos.mpr hq).trans hl
    have hi : 0 < x⁻¹ := inv_pos.mpr hx₀
    have hx₁ : x ≤ 1 := hu.trans (inv_le_one_of_one_le₀ (by
      linarith [Nat.cast_nonneg (α := ℝ) n]))
    have hla : (n : ℝ) + 1 + a ≤ x⁻¹ := (inv_le_inv₀ hi hp).1 (by simpa using hu)
    have hub : x⁻¹ < (n : ℝ) + 1 + b := (inv_lt_inv₀ hq hi).1 (by simpa using hl)
    have hfrac : gaussMap x = x⁻¹ - ((n : ℝ) + 1) := by
      unfold gaussMap
      apply Int.fract_eq_iff.2
      refine ⟨by linarith, by linarith, ((n : ℤ) + 1), ?_⟩
      push_cast
      ring
    refine ⟨⟨hx₀, hx₁⟩, ?_⟩
    change a ≤ gaussMap x ∧ gaussMap x < b
    rw [hfrac]
    constructor <;> linarith

private theorem pairwise_disjoint_gaussInverseBranch {a b : ℝ}
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    Pairwise fun n m : ℕ => Disjoint (gaussInverseBranch n a b) (gaussInverseBranch m a b) := by
  have hordered {n m : ℕ} (hnm : n < m) :
      Disjoint (gaussInverseBranch n a b) (gaussInverseBranch m a b) := by
    refine Set.disjoint_left.2 fun x hxn hxm => ?_
    have hcast : (n : ℝ) + 1 ≤ m := by exact_mod_cast hnm
    have hp : 0 < (m : ℝ) + 1 + a := by positivity
    have hq : 0 < (n : ℝ) + 1 + b := by have := ha.trans hab; positivity
    have hends : ((m : ℝ) + 1 + a)⁻¹ ≤ ((n : ℝ) + 1 + b)⁻¹ :=
      (inv_le_inv₀ hp hq).2 (by linarith)
    exact (hxn.1.trans_le (hxm.2.trans hends)).false
  intro n m hnm
  rcases lt_or_gt_of_ne hnm with h | h
  · exact hordered h
  · exact (hordered h).symm

private theorem ae_gaussMeasure_Icc : ∀ᵐ x ∂gaussMeasure, x ∈ Icc (0 : ℝ) 1 :=
  gaussMeasure_absolutelyContinuous.ae_le (ae_restrict_mem measurableSet_Icc)

private theorem ae_gaussMeasure_ne (a : ℝ) : ∀ᵐ x ∂gaussMeasure, x ≠ a := by
  rw [ae_iff]
  simp

/-- Gauss measure is carried by the half-open unit interval. -/
theorem ae_gaussMeasure_Ico : ∀ᵐ x ∂gaussMeasure, x ∈ Ico (0 : ℝ) 1 := by
  filter_upwards [ae_gaussMeasure_Icc, ae_gaussMeasure_ne 1] with x hx hne
  exact ⟨hx.1, hx.2.lt_of_ne hne⟩

/-- Gauss preimages preserve the mass of half-open subintervals of the unit interval. -/
theorem gaussMeasure_preimage_Ico {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    gaussMeasure (gaussMap ⁻¹' Ico a b) = gaussMeasure (Ico a b) := by
  have hs : ∀ᵐ x ∂gaussMeasure, x ∈ Ioc (0 : ℝ) 1 := by
    filter_upwards [ae_gaussMeasure_Icc, ae_gaussMeasure_ne 0] with x hx hne
    exact ⟨hx.1.lt_of_ne hne.symm, hx.2⟩
  rw [← Measure.measure_inter_eq_of_ae hs, gaussMap_preimage_Ico_inter ha hab hb,
    measure_iUnion (pairwise_disjoint_gaussInverseBranch ha hab hb)]
  · exact (hasSum_gaussInverseBranch_measure ha hab hb).tsum_eq
  · exact fun _ => measurableSet_Ioc

end Normality
