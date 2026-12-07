module

public import Normality.FourierLimits
public import Mathlib.Data.Nat.Find

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The Bailey–Crandall series, with index zero denoting the first positive term. -/
noncomputable def baileyCrandallTerm (b c : ℕ) (m n : ℕ → ℕ) (j : ℕ) : ℝ :=
  (c : ℝ)⁻¹ ^ (n j) * (b : ℝ)⁻¹ ^ (m j)

/-- The real encoded by the Bailey–Crandall series. -/
noncomputable def baileyCrandallSeries (b c : ℕ) (m n : ℕ → ℕ) : ℝ :=
  ∑' j, baileyCrandallTerm b c m n j

/-- The numerator of the rescaled partial sum at cutoff m j. -/
def baileyCrandallNumerator (b c : ℕ) (m n : ℕ → ℕ) (j : ℕ) : ℕ :=
  ∑ i ∈ Finset.range (j+1), c^(n j-n i) * b^(m j-m i)

theorem summable_baileyCrandallTerm {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (m n : ℕ → ℕ) (hn : StrictMono n) :
    Summable (baileyCrandallTerm b c m n) := by
  have hbR : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hcR : 1 < (c : ℝ) := by exact_mod_cast (show 1 < c by omega)
  have hg := summable_geometric_of_lt_one
    (inv_nonneg.mpr (Nat.cast_nonneg c)) (inv_lt_one_of_one_lt₀ hcR)
  refine Summable.of_nonneg_of_le (fun j => ?_) (fun j => ?_) hg
  · unfold baileyCrandallTerm
    positivity
  · unfold baileyCrandallTerm
    calc
      _ ≤ (c : ℝ)⁻¹ ^ (n j) :=
        mul_le_of_le_one_right (by positivity)
          (pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hbR.le))
      _ ≤ _ := pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀ hcR.le) (hn.id_le j)

theorem baileyCrandallNumerator_modEq_one (b c : ℕ) (m n : ℕ → ℕ)
    (hn : StrictMono n) (j : ℕ) : baileyCrandallNumerator b c m n j ≡ 1 [MOD c] := by
  rw [baileyCrandallNumerator, Finset.sum_range_succ]
  have hd : c ∣ ∑ i ∈ Finset.range j, c^(n j-n i) * b^(m j-m i) := by
    apply Finset.dvd_sum
    intro i hi
    have hlt := hn (Finset.mem_range.mp hi)
    have hs : 1 ≤ n j-n i := by omega
    exact dvd_mul_of_dvd_left (by simpa only [pow_one] using Nat.pow_dvd_pow c hs) _
  simpa only [Nat.sub_self, pow_zero, mul_one] using
    hd.modEq_zero_nat.add (show (1 : ℕ) ≡ 1 [MOD c] from rfl)

theorem baileyCrandallNumerator_coprime (b c : ℕ) (m n : ℕ → ℕ)
    (hn : StrictMono n) (j : ℕ) : (baileyCrandallNumerator b c m n j).Coprime c := by
  apply Nat.coprime_of_mul_modEq_one 1
  simpa only [mul_one] using baileyCrandallNumerator_modEq_one b c m n hn j

/-- An exact rational representative of the scaled initial terms on a range. -/
theorem baileyCrandall_scaled_prefix {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    {m n : ℕ → ℕ} (hm : Monotone m) (hn : Monotone n) {j N : ℕ} (hN : m j ≤ N) :
    (b : ℝ)^N * (∑ i ∈ Finset.range (j+1), baileyCrandallTerm b c m n i) =
      (b : ℝ)^(N-m j) * (baileyCrandallNumerator b c m n j : ℝ) / (c : ℝ)^(n j) := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  have hc0 : (c : ℝ) ≠ 0 := by positivity
  rw [baileyCrandallNumerator, Nat.cast_sum, Finset.mul_sum, Finset.mul_sum, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i hi
  have hij : i ≤ j := Nat.le_of_lt_succ (Finset.mem_range.mp hi)
  have hmi := hm hij
  have hni := hn hij
  have hce : n j = (n j-n i) + n i := by omega
  have hbe : N = (N-m j) + (m j-m i) + m i := by omega
  simp only [baileyCrandallTerm, inv_pow, Nat.cast_mul, Nat.cast_pow]
  conv_lhs => rw [hbe, pow_add, pow_add]
  conv_rhs => congr; rfl; rw [hce, pow_add]
  field_simp

/-- Before the next cutoff the scaled tail is bounded by a vanishing geometric term. -/
theorem baileyCrandall_scaled_tail {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    {m n : ℕ → ℕ} (hm : StrictMono m) (hn : StrictMono n) {j N : ℕ} (hN : N < m (j+1)) :
    (b : ℝ)^N * (baileyCrandallSeries b c m n -
      ∑ i ∈ Finset.range (j+1), baileyCrandallTerm b c m n i) ∈
      Set.Icc 0 (((c : ℝ)⁻¹)^j / ((b : ℝ)*((c : ℝ)-1))) := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  have hbR : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  have hcR : 1 < (c : ℝ) := by exact_mod_cast (show 1 < c by omega)
  have hsum := summable_baileyCrandallTerm hb hc m n hn
  have ht : baileyCrandallSeries b c m n -
      ∑ i ∈ Finset.range (j+1), baileyCrandallTerm b c m n i =
      ∑' i : ℕ, baileyCrandallTerm b c m n (i+(j+1)) := by
    unfold baileyCrandallSeries
    rw [← hsum.sum_add_tsum_nat_add (j+1), add_sub_cancel_left]
  rw [ht, ← tsum_mul_left]
  constructor
  · exact tsum_nonneg (fun i => by unfold baileyCrandallTerm; positivity)
  · let K : ℝ := (c : ℝ)⁻¹ ^ (j+1) * (b : ℝ)⁻¹
    have hg := summable_geometric_of_lt_one (inv_nonneg.mpr (Nat.cast_nonneg c))
      (inv_lt_one_of_one_lt₀ hcR)
    calc
      _ ≤ ∑' i : ℕ, K * (c : ℝ)⁻¹ ^ i := by
        apply ((summable_nat_add_iff (j+1)).2 hsum |>.mul_left ((b : ℝ)^N)).tsum_le_tsum
          _ (hg.mul_left K)
        intro i
        have hpowN : N+1 ≤ m (i+(j+1)) := (Nat.succ_le_of_lt hN).trans
          (hm.monotone (by omega))
        have hinv : (b : ℝ)⁻¹ ^ (m (i+(j+1))) ≤ (b : ℝ)⁻¹ ^ (N+1) :=
          pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀ hbR.le) hpowN
        have hcpow : (c : ℝ)⁻¹ ^ (n (i+(j+1))) ≤ (c : ℝ)⁻¹ ^ (i+(j+1)) :=
          pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀ hcR.le) (hn.id_le _)
        have hscale : (b : ℝ)^N * (b : ℝ)⁻¹ ^ (N+1) = (b : ℝ)⁻¹ := by
          rw [pow_succ, inv_pow, ← mul_assoc, mul_inv_cancel₀ (pow_ne_zero _ hb0), one_mul]
        unfold baileyCrandallTerm
        calc
          _ ≤ (b : ℝ)^N * ((c : ℝ)⁻¹ ^ (i+(j+1)) * (b : ℝ)⁻¹ ^ (N+1)) := by gcongr
          _ = _ := by
            rw [Nat.add_comm i (j+1), pow_add]
            dsimp [K]
            rw [show ∀ a d e f : ℝ, a*(d*e*f) = a*f*(d*e) by intros; ring, hscale]
            ring
      _ = _ := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one (by positivity) (inv_lt_one_of_one_lt₀ hcR)]
        dsimp [K]
        rw [pow_succ]
        field_simp

/-- The last range cutoff at or before the observation time, with default zero. -/
def baileyCrandallRangeIndex (m : ℕ → ℕ) (N : ℕ) : ℕ :=
  Nat.findGreatest (fun j => m j ≤ N) N

private theorem baileyCrandallRangeIndex_spec {m : ℕ → ℕ} (hm : StrictMono m) {N : ℕ}
    (hN : m 0 ≤ N) :
    m (baileyCrandallRangeIndex m N) ≤ N ∧ N < m (baileyCrandallRangeIndex m N+1) := by
  let P := fun j => m j ≤ N
  let j := baileyCrandallRangeIndex m N
  have hj : P j := Nat.findGreatest_spec (P := P) (Nat.zero_le N) hN
  refine ⟨hj, ?_⟩
  by_contra! hh
  exact Nat.findGreatest_is_greatest (P := P) (Nat.lt_succ_self j)
    ((hm.id_le (j+1)).trans hh) hh

private theorem baileyCrandallRangeIndex_eq {m : ℕ → ℕ} (hm : StrictMono m) {j N : ℕ}
    (hlo : m j ≤ N) (hhi : N < m (j+1)) : baileyCrandallRangeIndex m N = j := by
  apply Nat.findGreatest_eq_iff.2
  refine ⟨(hm.id_le j).trans hlo, fun _ => hlo, ?_⟩
  intro i hi _
  exact (hhi.trans_le (hm.monotone hi)).not_ge

/-- Rational orbit using only the terms forced by the observation time. -/
noncomputable def baileyCrandallTruncatedOrbit (b c : ℕ) (m n : ℕ → ℕ) (N : ℕ) :
    UnitAddCircle :=
  if N < m 0 then 0 else
    let j := baileyCrandallRangeIndex m N
    (((b : ℝ)^(N-m j) * (baileyCrandallNumerator b c m n j : ℝ) / (c : ℝ)^(n j) : ℝ) :
      UnitAddCircle)

theorem baileyCrandallTruncatedOrbit_on_range {b c : ℕ} {m n : ℕ → ℕ}
    (hm : StrictMono m) {j u : ℕ} (hu : m j+u < m (j+1)) :
    baileyCrandallTruncatedOrbit b c m n (m j+u) =
      (((b : ℝ)^u * (baileyCrandallNumerator b c m n j : ℝ) / (c : ℝ)^(n j) : ℝ) :
        UnitAddCircle) := by
  have hi := baileyCrandallRangeIndex_eq hm (Nat.le_add_right _ _) hu
  have hz : m 0 ≤ m j+u := (hm.monotone (Nat.zero_le j)).trans (Nat.le_add_right _ _)
  simp only [baileyCrandallTruncatedOrbit, ite_eq_right hz.not_gt, hi, Nat.add_sub_cancel_left]

/-- The distance from the truncated rational orbit to the true orbit tends to zero. -/
theorem tendsto_dist_baileyCrandallTruncatedOrbit {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    {m n : ℕ → ℕ} (hm : StrictMono m) (hn : StrictMono n) :
    Tendsto (fun N => dist (b^N • (baileyCrandallSeries b c m n : UnitAddCircle))
      (baileyCrandallTruncatedOrbit b c m n N)) atTop (𝓝 0) := by
  have hcR : 1 < (c : ℝ) := by exact_mod_cast (show 1 < c by omega)
  have hidx : Tendsto (baileyCrandallRangeIndex m) atTop atTop := by
    apply tendsto_atTop.2
    intro j
    filter_upwards [eventually_ge_atTop (m j)] with N hN
    exact Nat.le_findGreatest ((hm.id_le j).trans hN) hN
  have hlim := ((tendsto_pow_atTop_nhds_zero_of_lt_one (inv_nonneg.mpr (Nat.cast_nonneg c))
    (inv_lt_one_of_one_lt₀ hcR)).comp hidx).div_const ((b : ℝ)*((c : ℝ)-1))
  simp only [zero_div] at hlim
  refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ hlim
  filter_upwards [eventually_ge_atTop (m 0)] with N hN
  let j := baileyCrandallRangeIndex m N
  let s : ℝ := ∑ i ∈ Finset.range (j+1), baileyCrandallTerm b c m n i
  have hj := baileyCrandallRangeIndex_spec hm hN
  have hprefix := baileyCrandall_scaled_prefix (b := b) (c := c) hb hc hm.monotone hn.monotone hj.1
  have htail := baileyCrandall_scaled_tail (b := b) (c := c) hb hc hm hn hj.2
  change (b : ℝ)^N * (baileyCrandallSeries b c m n - s) ∈ Set.Icc 0 _ at htail
  change dist _ (_ : UnitAddCircle) ≤ _
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_pow]
  have htr : baileyCrandallTruncatedOrbit b c m n N = (((b : ℝ)^N * s : ℝ) : UnitAddCircle) := by
    unfold baileyCrandallTruncatedOrbit
    rw [ite_eq_right hN.not_gt, hprefix]
  rw [htr, dist_eq_norm, ← AddCircle.coe_sub, ← mul_sub]
  exact QuotientAddGroup.norm_mk_le_norm.trans
    (by simpa only [Real.norm_eq_abs, abs_of_nonneg htail.1, Function.comp_apply, j]
      using htail.2)

private theorem baileyCrandall_prefix_average {m : ℕ → ℕ} (hm : StrictMono m)
    (z : ℕ → ℂ)
    (hcancel : ∀ ε : ℝ, 0 < ε → ∀ᶠ j : ℕ in atTop,
      ∀ J ≤ m (j+1)-m j,
        ‖∑ u ∈ Finset.range J, z (m j+u)‖ ≤
          ε*((J : ℝ)+((m j-m (j-1) : ℕ) : ℝ))) :
    Tendsto (fun N : ℕ => (∑ k ∈ Finset.range N, z k) / (N : ℂ)) atTop (𝓝 0) := by
  let S (N : ℕ) := ∑ k ∈ Finset.range N, z k
  apply Metric.tendsto_atTop.2
  intro δ hδ
  let ε := δ/4
  have hε : 0 < ε := by dsimp [ε]; positivity
  obtain ⟨K, hK⟩ := eventually_atTop.1 (hcancel ε hε)
  let B := ‖S (m K)‖
  have hcast (j : ℕ) : ((m j-m (j-1) : ℕ) : ℝ) = (m j : ℝ) - (m (j-1) : ℝ) :=
    Nat.cast_sub (hm.monotone (by omega))
  have hprefix (j : ℕ) (hj : K ≤ j) :
      ‖S (m j)‖ ≤ B + ε * ((m j : ℝ) + (m (j-1) : ℝ)) := by
    induction j, hj using Nat.le_induction with
    | base => exact le_add_of_nonneg_right (by positivity)
    | succ j hj ih =>
      have hle : m j ≤ m (j+1) := hm.monotone (Nat.le_succ j)
      have hstep : m j + (m (j+1)-m j) = m (j+1) := by omega
      have hsplit : S (m (j+1)) = S (m j) +
          ∑ u ∈ Finset.range (m (j+1)-m j), z (m j+u) := by
        conv_lhs => rw [← hstep]
        exact Finset.sum_range_add z _ _
      rw [hsplit]
      have hlast := hK j hj _ le_rfl
      rw [hcast, Nat.cast_sub hle] at hlast
      calc
        _ ≤ ‖S (m j)‖ + ‖∑ u ∈ Finset.range (m (j+1)-m j), z (m j+u)‖ := norm_add_le _ _
        _ ≤ B + ε*((m j : ℝ)+(m (j-1) : ℝ)) +
              ε*((m (j+1) : ℝ)-(m j : ℝ)+((m j : ℝ)-(m (j-1) : ℝ))) :=
          add_le_add ih hlast
        _ = _ := by simp only [Nat.add_sub_cancel]; ring
  obtain ⟨N₀, hN₀⟩ := exists_nat_gt (2*B/δ)
  refine ⟨max (max N₀ (m K)) 1, fun N hN => ?_⟩
  have hNpos : 0 < N := by omega
  have hNr : 0 < (N : ℝ) := Nat.cast_pos.mpr hNpos
  let j := baileyCrandallRangeIndex m N
  have hNK : m K ≤ N := by omega
  have hj : K ≤ j := Nat.le_findGreatest ((hm.id_le K).trans hNK) hNK
  obtain ⟨hlo, hhi⟩ := baileyCrandallRangeIndex_spec hm
    ((hm.monotone (Nat.zero_le K)).trans hNK)
  have hlo' : m j ≤ N := hlo
  have hhi' : N < m (j+1) := hhi
  have hmr : (m j : ℝ) ≤ N := by exact_mod_cast hlo'
  have hsplit : S N = S (m j) + ∑ u ∈ Finset.range (N-m j), z (m j+u) := by
    conv_lhs => rw [show N = m j+(N-m j) by omega]
    exact Finset.sum_range_add z _ _
  have hlast := hK j hj (N-m j) (by omega)
  rw [hcast, Nat.cast_sub hlo'] at hlast
  have hbound : ‖S N‖ ≤ B + 2*ε*(N : ℝ) := by
    rw [hsplit]
    calc
      _ ≤ ‖S (m j)‖ + ‖∑ u ∈ Finset.range (N-m j), z (m j+u)‖ := norm_add_le _ _
      _ ≤ B + ε*((m j : ℝ)+(m (j-1) : ℝ)) +
            ε*((N : ℝ)-(m j : ℝ)+((m j : ℝ)-(m (j-1) : ℝ))) :=
        add_le_add (hprefix j hj) hlast
      _ ≤ _ := by linarith [mul_le_mul_of_nonneg_left hmr hε.le]
  have hB : B < δ * (N : ℝ) / 2 := by
    have hcastN : (N₀ : ℝ) ≤ N := by exact_mod_cast (show N₀ ≤ N by omega)
    have := (div_lt_iff₀ hδ).1 (hN₀.trans_le hcastN)
    linarith
  change dist (S N / (N : ℂ)) 0 < δ
  rw [dist_zero_right, norm_div, Complex.norm_natCast, div_lt_iff₀ hNr]
  dsimp [ε] at hbound
  linarith

/-- Fixed-frequency bounds with preceding-gap allowances suffice for every
prefix of the Bailey–Crandall series, including the last incomplete range. -/
theorem isNormalReal_baileyCrandall_of_range_cancellation {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (m n : ℕ → ℕ) (hm : StrictMono m) (hn : StrictMono n)
    (hcancel : ∀ h : ℤ, h ≠ 0 → ∀ ε : ℝ, 0 < ε → ∀ᶠ j : ℕ in atTop,
      ∀ J ≤ m (j+1)-m j,
        ‖∑ u ∈ Finset.range J, fourier h
          (((b : ℝ)^u * (baileyCrandallNumerator b c m n j : ℝ) /
            (c : ℝ)^(n j) : ℝ) : UnitAddCircle)‖ ≤
          ε*((J : ℝ)+((m j-m (j-1) : ℕ) : ℝ))) :
    isNormalReal b (baileyCrandallSeries b c m n) := by
  have hu : isUniformlyDistributedCircle (baileyCrandallTruncatedOrbit b c m n) := by
    apply (isUniformlyDistributedCircle_iff_fourier_average _).2
    intro h hh
    apply baileyCrandall_prefix_average hm
    intro ε hε
    filter_upwards [hcancel h hh ε hε] with j hj
    intro J hJ
    have hs : (∑ u ∈ Finset.range J, fourier h (baileyCrandallTruncatedOrbit b c m n (m j+u))) =
        ∑ u ∈ Finset.range J, fourier h (((b : ℝ)^u *
          (baileyCrandallNumerator b c m n j : ℝ) / (c : ℝ)^(n j) : ℝ) : UnitAddCircle) := by
      apply Finset.sum_congr rfl
      intro u hu
      rw [baileyCrandallTruncatedOrbit_on_range hm (by have := Finset.mem_range.mp hu; omega)]
    rw [hs]
    exact hj J hJ
  apply (isNormalReal_iff_isUniformlyDistributedCircle_power hb _).2
  let : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
  exact (tendsto_empiricalSequenceMeasure_iff_of_tendsto_dist _ _ _
    (tendsto_dist_baileyCrandallTruncatedOrbit hb hc hm hn)).2 hu

end Normality
