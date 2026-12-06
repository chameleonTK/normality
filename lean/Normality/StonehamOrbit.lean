module

public import Normality.FourierLimits
public import Mathlib.Data.Nat.Log

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The Stoneham summand at positive index i+1. -/
noncomputable def stonehamTerm (b c i : ℕ) : ℝ :=
  (c : ℝ)⁻¹ ^ (i+1) * (b : ℝ)⁻¹ ^ (c ^ (i+1) : ℕ)

/-- The Stoneham series with construction base b and denominator base c. -/
noncomputable def stoneham (b c : ℕ) : ℝ :=
  ∑' i : ℕ, stonehamTerm b c i

/-- The integer numerator at the beginning of the jth Stoneham range. -/
def stonehamNumerator (b c j : ℕ) : ℕ :=
  ∑ i ∈ Finset.range j, c^(j-(i+1)) * b^(c^j-c^(i+1))

theorem summable_stonehamTerm {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c) :
    Summable (stonehamTerm b c) := by
  have hbR : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hcR : 1 < (c : ℝ) := by exact_mod_cast (show 1 < c by omega)
  have hg := (summable_geometric_of_lt_one
    (inv_nonneg.mpr (Nat.cast_nonneg c)) (inv_lt_one_of_one_lt₀ hcR)).mul_left (c : ℝ)⁻¹
  refine Summable.of_nonneg_of_le (fun i => ?_) (fun i => ?_) hg
  · unfold stonehamTerm
    positivity
  · simp only [stonehamTerm, pow_succ' (c : ℝ)⁻¹ i]
    exact mul_le_of_le_one_right (by positivity)
      (pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hbR.le))

theorem stonehamNumerator_modEq_one (b c j : ℕ) (hj : 0 < j) :
    stonehamNumerator b c j ≡ 1 [MOD c] := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj.ne'
  rw [stonehamNumerator, Finset.sum_range_succ]
  have hd : c ∣ ∑ i ∈ Finset.range k, c^(k+1-(i+1)) * b^(c^(k+1)-c^(i+1)) := by
    apply Finset.dvd_sum
    intro i hi
    have hs : 1 ≤ k+1-(i+1) := by have := Finset.mem_range.mp hi; omega
    exact dvd_mul_of_dvd_left (by simpa only [pow_one] using Nat.pow_dvd_pow c hs) _
  simpa only [Nat.succ_eq_add_one, Nat.sub_self, pow_zero, mul_one] using
    hd.modEq_zero_nat.add (show (1 : ℕ) ≡ 1 [MOD c] from rfl)

theorem stonehamNumerator_coprime (b c j : ℕ) (hj : 0 < j) :
    (stonehamNumerator b c j).Coprime c := by
  apply Nat.coprime_of_mul_modEq_one 1
  simpa only [mul_one] using stonehamNumerator_modEq_one b c j hj

/-- The scaled truncation throughout a Stoneham range is the rational
phase with denominator c^j and a numerator multiplied by a power of b. -/
theorem stoneham_scaled_prefix {b c j n : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hn : c^j ≤ n) :
    (b : ℝ)^n * (∑ i ∈ Finset.range j, stonehamTerm b c i) =
      (b : ℝ)^(n-c^j) * (stonehamNumerator b c j : ℝ) / (c : ℝ)^j := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  have hc0 : (c : ℝ) ≠ 0 := by positivity
  rw [stonehamNumerator, Nat.cast_sum, Finset.mul_sum, Finset.mul_sum, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i hi
  have hij : i+1 ≤ j := Finset.mem_range.mp hi
  have hci : c^(i+1) ≤ c^j := pow_le_pow_right₀ (by omega) hij
  have hce : j = (j-(i+1)) + (i+1) := by omega
  have hbe : n = (n-c^j) + (c^j-c^(i+1)) + c^(i+1) := by omega
  simp only [stonehamTerm, inv_pow, Nat.cast_mul, Nat.cast_pow]
  conv_lhs => rw [hbe, pow_add, pow_add]
  conv_rhs => congr; rfl; rw [hce, pow_add]
  field_simp

/-- The error in a scaled Stoneham partial sum before the next forcing
position is bounded by a constant times c⁻ʲ. -/
theorem stoneham_scaled_tail {b c j n : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hn : n < c^(j+1)) :
    (b : ℝ)^n * (stoneham b c - ∑ i ∈ Finset.range j, stonehamTerm b c i) ∈
      Set.Icc 0 (((c : ℝ)⁻¹)^j / ((b : ℝ)*((c : ℝ)-1))) := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  have hbR : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hcR : 1 < (c : ℝ) := by exact_mod_cast (show 1 < c by omega)
  have hsum := summable_stonehamTerm hb hc
  have ht : stoneham b c - ∑ i ∈ Finset.range j, stonehamTerm b c i =
      ∑' i : ℕ, stonehamTerm b c (i+j) := by
    unfold stoneham
    rw [← hsum.sum_add_tsum_nat_add j, add_sub_cancel_left]
  rw [ht, ← tsum_mul_left]
  constructor
  · exact tsum_nonneg (fun i => by unfold stonehamTerm; positivity)
  · let K : ℝ := (c : ℝ)⁻¹ ^ (j+1) * (b : ℝ)⁻¹
    have hg := summable_geometric_of_lt_one (inv_nonneg.mpr (Nat.cast_nonneg c))
      (inv_lt_one_of_one_lt₀ hcR)
    calc
      _ ≤ ∑' i : ℕ, K * (c : ℝ)⁻¹ ^ i := by
        apply ((summable_nat_add_iff j).2 hsum |>.mul_left ((b : ℝ)^n)).tsum_le_tsum
          _ (hg.mul_left K)
        intro i
        have hpowN : n+1 ≤ c^(i+j+1) := (Nat.succ_le_of_lt hn).trans
          (pow_le_pow_right₀ (by omega) (by omega))
        have hinv : (b : ℝ)⁻¹ ^ (c^(i+j+1) : ℕ) ≤ (b : ℝ)⁻¹ ^ (n+1) :=
          pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀ hbR.le) hpowN
        have hscale : (b : ℝ)^n * (b : ℝ)⁻¹ ^ (n+1) = (b : ℝ)⁻¹ := by
          rw [pow_succ, inv_pow, ← mul_assoc, mul_inv_cancel₀ (pow_ne_zero _ hb0), one_mul]
        unfold stonehamTerm
        calc
          _ ≤ (b : ℝ)^n * ((c : ℝ)⁻¹ ^ (i+j+1) * (b : ℝ)⁻¹ ^ (n+1)) := by gcongr
          _ = _ := by
            rw [show i+j+1 = (j+1)+i by omega, pow_add]
            dsimp [K]
            rw [show ∀ a d e f : ℝ, a*(d*e*f) = a*f*(d*e) by intros; ring, hscale]
            ring
      _ = _ := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one (by positivity) (inv_lt_one_of_one_lt₀ hcR)]
        dsimp [K]
        rw [pow_succ]
        field_simp

/-- The rational phase supplied by the last complete Stoneham truncation. -/
noncomputable def stonehamTruncatedOrbit (b c n : ℕ) : UnitAddCircle :=
  let j := Nat.log c n
  (((b : ℝ)^(n-c^j) * (stonehamNumerator b c j : ℝ) / (c : ℝ)^j : ℝ) : UnitAddCircle)

theorem stonehamTruncatedOrbit_on_range {b c j u : ℕ} (hu : c^j+u < c^(j+1)) :
    stonehamTruncatedOrbit b c (c^j+u) =
      (((b : ℝ)^u * (stonehamNumerator b c j : ℝ) / (c : ℝ)^j : ℝ) : UnitAddCircle) := by
  have h := Nat.log_eq_of_pow_le_of_lt_pow (Nat.le_add_right _ _) hu
  simp only [stonehamTruncatedOrbit, h, Nat.add_sub_cancel_left]

/-- The rational orbit and the actual circle orbit have vanishing distance. -/
theorem tendsto_dist_stonehamTruncatedOrbit {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c) :
    Tendsto (fun n => dist (b^n • (stoneham b c : UnitAddCircle))
      (stonehamTruncatedOrbit b c n)) atTop (𝓝 0) := by
  have hcR : 1 < (c : ℝ) := by exact_mod_cast (show 1 < c by omega)
  have hlog : Tendsto (Nat.log c) atTop atTop := by
    apply tendsto_atTop.2
    intro j
    filter_upwards [eventually_ge_atTop (c^j)] with n hn
    exact Nat.le_log_of_pow_le (by omega) hn
  have hlim := ((tendsto_pow_atTop_nhds_zero_of_lt_one (inv_nonneg.mpr (Nat.cast_nonneg c))
    (inv_lt_one_of_one_lt₀ hcR)).comp hlog).div_const ((b : ℝ)*((c : ℝ)-1))
  simp only [zero_div] at hlim
  refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ hlim
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
  let j := Nat.log c n
  let s : ℝ := ∑ i ∈ Finset.range j, stonehamTerm b c i
  have hprefix := stoneham_scaled_prefix (b := b) hb hc (Nat.pow_log_le_self c hn.ne')
  have htail := stoneham_scaled_tail (b := b) (j := j) hb hc
    (Nat.lt_pow_succ_log_self (by omega) n)
  change (b : ℝ)^n * (stoneham b c - s) ∈ Set.Icc 0 _ at htail
  change dist _ (_ : UnitAddCircle) ≤ _
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_pow]
  have htr : stonehamTruncatedOrbit b c n = (((b : ℝ)^n * s : ℝ) : UnitAddCircle) := by
    unfold stonehamTruncatedOrbit
    rw [hprefix]
  rw [htr, dist_eq_norm, ← AddCircle.coe_sub, ← mul_sub]
  exact QuotientAddGroup.norm_mk_le_norm.trans
    (by simpa only [Real.norm_eq_abs, abs_of_nonneg htail.1, Function.comp_apply, j]
      using htail.2)

private theorem stoneham_prefix_average_of_range_estimates {c : ℕ} (hc : 2 ≤ c)
    (z : ℕ → ℂ)
    (hcancel : ∀ ε : ℝ, 0 < ε → ∀ᶠ j : ℕ in atTop,
      ∀ J ≤ c^(j+1)-c^j, ‖∑ u ∈ Finset.range J, z (c^j+u)‖ ≤ ε * (c : ℝ)^j) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, z n) / (N : ℂ)) atTop (𝓝 0) := by
  let S (N : ℕ) := ∑ n ∈ Finset.range N, z n
  apply Metric.tendsto_atTop.2
  intro δ hδ
  let ε := δ/4
  have hε : 0 < ε := by dsimp [ε]; positivity
  obtain ⟨K, hK⟩ := eventually_atTop.1 (hcancel ε hε)
  let B := ‖S (c^K)‖
  have hprefix (j : ℕ) (hj : K ≤ j) : ‖S (c^j)‖ ≤ B + ε * (c : ℝ)^j := by
    induction j, hj using Nat.le_induction with
    | base => exact le_add_of_nonneg_right (by positivity)
    | succ j hj ih =>
      have hstep : c^j + (c^(j+1)-c^j) = c^(j+1) := by
        have hle : c^j ≤ c^(j+1) := pow_le_pow_right₀ (by omega) (by omega)
        omega
      have hsplit : S (c^(j+1)) = S (c^j) + ∑ u ∈ Finset.range (c^(j+1)-c^j), z (c^j+u) := by
        conv_lhs => rw [← hstep]
        exact Finset.sum_range_add z _ _
      rw [hsplit]
      calc
        _ ≤ ‖S (c^j)‖ + ‖∑ u ∈ Finset.range (c^(j+1)-c^j), z (c^j+u)‖ := norm_add_le _ _
        _ ≤ (B + ε * (c : ℝ)^j) + ε * (c : ℝ)^j := add_le_add ih (hK j hj _ le_rfl)
        _ ≤ B + ε * (c : ℝ)^(j+1) := by
          rw [pow_succ]
          have hcr : (2 : ℝ) ≤ c := by exact_mod_cast hc
          nlinarith [mul_nonneg (sub_nonneg.mpr hcr) (mul_nonneg hε.le
            (pow_nonneg (Nat.cast_nonneg c) j))]
  obtain ⟨N₀, hN₀⟩ := exists_nat_gt (2*B/δ)
  refine ⟨max (max N₀ (c^K)) 1, fun N hN => ?_⟩
  have hNpos : 0 < N := by omega
  have hNr : 0 < (N : ℝ) := Nat.cast_pos.mpr hNpos
  let j := Nat.log c N
  have hj : K ≤ j := Nat.le_log_of_pow_le (by omega) (by omega)
  have hpow : c^j ≤ N := Nat.pow_log_le_self c hNpos.ne'
  have hpowr : (c : ℝ)^j ≤ (N : ℝ) := by exact_mod_cast hpow
  have hNlt : N < c^(j+1) := Nat.lt_pow_succ_log_self (by omega) N
  have hsplit : S N = S (c^j) + ∑ u ∈ Finset.range (N-c^j), z (c^j+u) := by
    conv_lhs => rw [show N = c^j+(N-c^j) by omega]
    exact Finset.sum_range_add z _ _
  have hbound : ‖S N‖ ≤ B + 2*ε*(N : ℝ) := by
    rw [hsplit]
    calc
      _ ≤ ‖S (c^j)‖ + ‖∑ u ∈ Finset.range (N-c^j), z (c^j+u)‖ := norm_add_le _ _
      _ ≤ (B + ε * (c : ℝ)^j) + ε * (c : ℝ)^j :=
        add_le_add (hprefix j hj) (hK j hj _ (by omega))
      _ ≤ _ := by linarith [mul_le_mul_of_nonneg_left hpowr hε.le]
  have hB : B < δ * (N : ℝ) / 2 := by
    have hcast : (N₀ : ℝ) ≤ N := by exact_mod_cast (show N₀ ≤ N by omega)
    have := (div_lt_iff₀ hδ).1 (hN₀.trans_le hcast)
    linarith
  change dist (S N / (N : ℂ)) 0 < δ
  rw [dist_zero_right, norm_div, Complex.norm_natCast, div_lt_iff₀ hNr]
  dsimp [ε] at hbound
  linarith

/-- Uniform fixed-frequency cancellation within each rational range suffices
for Stoneham normality, including prefixes ending inside a range. -/
theorem isNormalReal_stoneham_of_range_cancellation {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcancel : ∀ h : ℤ, h ≠ 0 → ∀ ε : ℝ, 0 < ε → ∀ᶠ j : ℕ in atTop,
      ∀ J ≤ c^(j+1)-c^j,
        ‖∑ u ∈ Finset.range J, fourier h
          (((b : ℝ)^u * (stonehamNumerator b c j : ℝ) / (c : ℝ)^j : ℝ) : UnitAddCircle)‖ ≤
          ε * (c : ℝ)^j) :
    isNormalReal b (stoneham b c) := by
  have hu : isUniformlyDistributedCircle (stonehamTruncatedOrbit b c) := by
    apply (isUniformlyDistributedCircle_iff_fourier_average _).2
    intro h hh
    apply stoneham_prefix_average_of_range_estimates hc
    intro ε hε
    filter_upwards [hcancel h hh ε hε] with j hj
    intro J hJ
    have hs : (∑ u ∈ Finset.range J, fourier h (stonehamTruncatedOrbit b c (c^j + u))) =
        ∑ u ∈ Finset.range J, fourier h
          (((b : ℝ)^u * (stonehamNumerator b c j : ℝ) / (c : ℝ)^j : ℝ) : UnitAddCircle) := by
      apply Finset.sum_congr rfl
      intro u hu
      rw [stonehamTruncatedOrbit_on_range (by have := Finset.mem_range.mp hu; omega)]
    rw [hs]
    exact hj J hJ
  apply (isNormalReal_iff_isUniformlyDistributedCircle_power hb _).2
  let : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
  exact (tendsto_empiricalSequenceMeasure_iff_of_tendsto_dist _ _ _
    (tendsto_dist_stonehamTruncatedOrbit hb hc)).2 hu

end Normality
