module

public import Normality.ClassicalConcatenation
public import Normality.ConcatenationBias
public import Normality.ConcatenationBandCounts
public import Normality.ConcatenationBandEnumeration

@[expose] public section

namespace Normality

open Filter
open scoped Topology

private theorem tendsto_boundaryRatio_of_mono (length : ℕ → ℕ)
    (hlen : ∀ i, 0 < length i) (hmono : Monotone length)
    (hgrow : Tendsto length atTop atTop) :
    Tendsto (fun N : ℕ => (N : ℝ) / (concatenationCutoff length N : ℝ)) atTop (𝓝 0) := by
  have hcut := strictMono_concatenationCutoff length hlen
  have hhalf : Tendsto (fun N : ℕ => N / 2) atTop atTop := by
    apply tendsto_atTop.2
    intro j
    filter_upwards [eventually_ge_atTop (j * 2)] with N hN
    exact (Nat.le_div_iff_mul_le (by decide)).2 hN
  have hg : Tendsto (fun N => (length (N / 2) : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (hgrow.comp hhalf)
  refine squeeze_zero' (Eventually.of_forall fun _ => by positivity) ?_
    ((tendsto_const_nhds (x := (2 : ℝ))).div_atTop hg)
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
  apply (div_le_div_iff₀ (Nat.cast_pos.mpr (hN.trans_le (hcut.id_le N)))
    (Nat.cast_pos.mpr (hlen (N / 2)))).2
  exact_mod_cast mul_halfLength_le_twice_concatenationCutoff length hmono N

/-- If every selected integer is in a base-power band and its offset
uses only a fixed fraction of the band exponent, the concatenation is
nonnormal. The positive fraction of zero digits is uniform over terms. -/
theorem not_isNormalReal_concatenateNumerals_of_small_offsets {b : ℕ} (hb : 2 ≤ b)
    (a j r : ℕ → ℕ) (hstrict : StrictMono a) (ha : ∀ i, 0 < a i)
    (hj : ∀ i, 1 ≤ j i) {η : ℝ} (hη : 0 ≤ η) (hη' : η < 1)
    (haeq : ∀ i, a i = b ^ j i + r i)
    (hr : ∀ i, r i < b ^ ⌊η * (j i : ℝ)⌋₊) :
    ¬ isNormalReal b (numeralConcatenationReal b hb a ha) := by
  let len := fun i => (b.digits (a i)).length
  let u := fun i => ⌊η * (j i : ℝ)⌋₊
  let run := fun i => j i - u i
  let δ := (1 - η) / 2
  let d : Fin b := ⟨0, by omega⟩
  have hlen (i : ℕ) : 0 < len i := numeralLength_pos b hb (ha i)
  have huReal (i : ℕ) : (u i : ℝ) ≤ η * (j i : ℝ) :=
    Nat.floor_le (mul_nonneg hη (Nat.cast_nonneg _))
  have hu (i : ℕ) : u i ≤ j i := by
    exact_mod_cast (huReal i).trans (mul_le_of_le_one_left (Nat.cast_nonneg _) hη'.le)
  have hword (i : ℕ) := numeralWord_pow_add_zero_run hb (hu i) (hr i)
  have hlenEq (i : ℕ) : len i = j i + 1 := by
    change (b.digits (a i)).length = _
    rw [haeq]
    exact (hword i).1
  have hmon : Monotone len := fun _ _ hi => Nat.le_length_digits_le b _ _ (hstrict.monotone hi)
  have hgrow : Tendsto len atTop atTop := by
    apply tendsto_atTop.2
    intro l
    filter_upwards [hstrict.tendsto_atTop.eventually (eventually_ge_atTop (b ^ l))] with i hi
    exact ((Nat.lt_digits_length_iff (by omega : 1 < b) (a i)).2 hi).le
  have hδ : 0 < δ := by dsimp [δ]; linarith
  have hmass (i : ℕ) : δ * (len i : ℝ) ≤ (run i : ℝ) := by
    have hji : (1 : ℝ) ≤ (j i : ℝ) := by exact_mod_cast hj i
    have hq : (len i : ℝ) ≤ 2 * (j i : ℝ) := by
      rw [hlenEq, Nat.cast_add, Nat.cast_one]
      linarith
    calc
      δ * (len i : ℝ) ≤ δ * (2 * (j i : ℝ)) := mul_le_mul_of_nonneg_left hq hδ.le
      _ = (j i : ℝ) - η * (j i : ℝ) := by dsimp [δ]; ring
      _ ≤ (run i : ℝ) := by rw [show run i = j i - u i from rfl, Nat.cast_sub (hu i)]; linarith [huReal i]
  have hpositive (i : ℕ) : 0 < run i := by
    exact Nat.cast_pos.mp ((mul_pos hδ (Nat.cast_pos.mpr (hlen i))).trans_le (hmass i))
  change ¬ isNormalReal b (Real.ofDigits
    (concatenateWords len hlen (fun i => numeralWord b hb (a i))))
  refine not_isNormalReal_ofDigits_concatenateWords_of_constantRuns hb len hlen
    (fun i => numeralWord b hb (a i)) d (fun _ => 1) run
    (fun i => ?_) (fun i pos hlow hhigh => ?_) (by dsimp [d]; omega)
    (Eventually.of_forall hpositive).frequently
    (tendsto_boundaryRatio_of_mono len hlen hmon hgrow) ⟨δ, hδ, ?_⟩
  · rw [hlenEq]
    dsimp [run]
    omega
  · have hp : pos.val ≤ j i - u i := by dsimp [run] at hhigh; omega
    have hdigit {x : ℕ} (he : x = b ^ j i + r i) :
        ∀ p : Fin (b.digits x).length, 1 ≤ p.val → p.val ≤ j i - u i →
          numeralWord b hb x p = d := by
      subst x
      exact (hword i).2
    exact hdigit (haeq i) pos hlow hp
  · apply Eventually.frequently
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    have hc := (strictMono_concatenationCutoff len hlen).id_le N
    apply (le_div_iff₀ (Nat.cast_pos.mpr (hN.trans_le hc))).2
    rw [concatenationCutoff, Nat.cast_sum, Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => hmass i

private theorem exists_powerBand_at_real_cutoff {b J : ℕ} (hb : 2 ≤ b) {x : ℝ}
    (hx : (b : ℝ) ^ (J + 1) ≤ x) :
    ∃ i : ℕ, (b : ℝ) ^ (J + i + 1) ≤ x ∧ x < (b : ℝ) ^ (J + i + 2) := by
  let n := ⌊x⌋₊
  have hbn : b ^ (J + 1) ≤ n := Nat.le_floor (by exact_mod_cast hx)
  have hn : n ≠ 0 := ne_of_gt ((pow_pos (by omega : 0 < b) _).trans_le hbn)
  have hnlog := (Nat.le_log_iff_pow_le (by omega : 1 < b) hn).2 hbn
  let i := Nat.log b n - (J + 1)
  have hi₁ : J + i + 1 = Nat.log b n := by dsimp [i]; omega
  have hi₂ : J + i + 2 = (Nat.log b n).succ := by omega
  have hx0 : 0 ≤ x := (by positivity : 0 ≤ (b : ℝ) ^ (J + 1)).trans hx
  refine ⟨i, ?_, ?_⟩
  · rw [hi₁]
    exact (show (b : ℝ) ^ Nat.log b n ≤ (n : ℝ) by
      exact_mod_cast Nat.pow_log_le_self b hn).trans (Nat.floor_le hx0)
  · rw [hi₂]
    have h := Nat.lt_pow_succ_log_self (by omega : 1 < b) n
    exact_mod_cast (Nat.floor_lt hx0).1 h

private theorem cutoff_sub_budgets (B : ℕ → ℕ) (hB : Monotone B) (J i : ℕ) :
    concatenationCutoff (fun t => B (J + t + 1) - B (J + t)) i = B (J + i) - B J := by
  induction i with
  | zero => simp [concatenationCutoff]
  | succ i ih =>
    change (∑ t ∈ Finset.range (i + 1), (B (J + t + 1) - B (J + t))) =
      B (J + i + 1) - B J
    rw [Finset.sum_range_succ, ← concatenationCutoff, ih]
    have h₁ : B J ≤ B (J + i) := hB (by omega)
    have h₂ : B (J + i) ≤ B (J + i + 1) := hB (by omega)
    omega

/-- For any fixed exponent strictly between zero and one, the selected
numerals have that power-law count within the specified strict bounds,
yet their concatenation is nonnormal in the same base. The inclusive real
cutoff counts integers up to `x` using a strict cutoff at `⌊x⌋₊ + 1`. -/
theorem exists_nonnormalConcatenation_powerCounts {b : ℕ} (hb : 2 ≤ b)
    {θ : ℝ} (hθ : 0 < θ) (hθ₁ : θ < 1) :
    ∃ (a : ℕ → ℕ) (ha : ∀ i, 0 < a i), StrictMono a ∧
      ¬ isNormalReal b (numeralConcatenationReal b hb a ha) ∧
      ∀ᶠ x : ℝ in atTop,
        x ^ θ < (selectedNumeralCount a (⌊x⌋₊ + 1) : ℝ) ∧
          (selectedNumeralCount a (⌊x⌋₊ + 1) : ℝ) < (b : ℝ) ^ (2 : ℕ) * x ^ θ := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hpower : (b : ℝ) ^ θ < (b : ℝ) ^ (2 : ℕ) := by
    rw [← Real.rpow_natCast]
    exact Real.rpow_lt_rpow_of_exponent_lt hbR (by norm_num; linarith)
  obtain ⟨C, hlo, hhi⟩ := exists_between hpower
  have hC : 0 < C := (Real.rpow_pos_of_pos (by positivity) _).trans hlo
  let η := (θ + 1) / 2
  have hθη : θ < η := by dsimp [η]; linarith
  have hη : 0 ≤ η := by dsimp [η]; linarith
  have hη₁ : η < 1 := by dsimp [η]; linarith
  obtain ⟨J, hJ⟩ := eventually_atTop.1 (eventually_powerBandBudget_width_lt hb hθη hC.le)
  let B := powerBandBudget (b : ℝ) θ C
  have hB : Monotone B := monotone_powerBandBudget hbR.le hθ.le hC.le
  let width := fun i => B (J + i + 1) - B (J + i)
  have hwidth (i : ℕ) : width i < b ^ ⌊η * ((J + i + 1 : ℕ) : ℝ)⌋₊ :=
    hJ (J + i) (Nat.le_add_right _ _)
  have hufit (i : ℕ) : ⌊η * ((J + i + 1 : ℕ) : ℝ)⌋₊ ≤ J + i + 1 := by
    exact_mod_cast
      (Nat.floor_le (mul_nonneg hη (Nat.cast_nonneg _))).trans
        (mul_le_of_le_one_left (Nat.cast_nonneg _) hη₁.le)
  have hwidth' (i : ℕ) : width i ≤ b ^ (J + i + 1) :=
    (hwidth i).le.trans (Nat.pow_le_pow_right (by omega) (hufit i))
  have hfit (i : ℕ) : b ^ (J + i + 1) + width i ≤ b ^ (J + i + 2) := by
    rw [show J + i + 2 = (J + i + 1) + 1 by omega, pow_succ b (J + i + 1)]
    calc
      _ ≤ b ^ (J + i + 1) * 2 := by have := hwidth' i; omega
      _ ≤ _ := Nat.mul_le_mul_left _ hb
  have hcut (i : ℕ) : concatenationCutoff width i = B (J + i) - B J :=
    cutoff_sub_budgets B hB J i
  have hunbounded (n : ℕ) : ∃ i, n < concatenationCutoff width (i + 1) := by
    obtain ⟨K, hK⟩ := eventually_atTop.1
      ((tendsto_powerBandBudget_atTop hbR hθ hC).eventually_ge_atTop (n + B J + 1))
    refine ⟨K, ?_⟩
    rw [hcut]
    have h : n + B J + 1 ≤ B (J + (K + 1)) := hK _ (by omega)
    omega
  let a := powerBandNumeral b J width hunbounded
  let ind := powerBandTermIndex width hunbounded
  let exponent := fun n => J + ind n + 1
  let offset := fun n => n - concatenationCutoff width (ind n)
  have haeq (n : ℕ) : a n = b ^ exponent n + offset n := rfl
  have ha (n : ℕ) : 0 < a n := by rw [haeq]; positivity
  have haMono : StrictMono a := powerBandNumeral_strictMono hb J width hunbounded hfit
  have hoff (n : ℕ) : offset n < b ^ ⌊η * (exponent n : ℝ)⌋₊ := by
    exact (powerBandNumeral_offset_lt width hunbounded n).trans (hwidth (ind n))
  refine ⟨a, ha, haMono,
    not_isNormalReal_concatenateNumerals_of_small_offsets hb a exponent offset haMono ha
      (fun n => Nat.succ_le_succ (Nat.zero_le _)) hη hη₁ haeq hoff, ?_⟩
  obtain ⟨L, hL⟩ := eventually_atTop.1
    (powerBand_count_envelope hbR hθ hθ₁ hlo hhi (B J : ℝ) (Nat.cast_nonneg _))
  filter_upwards [eventually_ge_atTop ((b : ℝ) ^ (J + L + 1))] with x hx
  have hx' : (b : ℝ) ^ (J + 1) ≤ x :=
    (pow_le_pow_right₀ hbR.le (by omega : J + 1 ≤ J + L + 1)).trans hx
  obtain ⟨i, hi₁, hi₂⟩ := exists_powerBand_at_real_cutoff hb hx'
  have hiL : L ≤ J + i := by
    by_contra! h
    have hpow : (b : ℝ) ^ (J + i + 2) ≤ (b : ℝ) ^ (J + L + 1) :=
      pow_le_pow_right₀ hbR.le (by omega)
    exact (not_lt_of_ge (hpow.trans hx)) hi₂
  have hbounds := selectedNumeralCount_powerBandNumeral_bounds_inclusive hb J width hunbounded hfit
    i x hi₁ hi₂
  have hbefore : (B (J + i) : ℝ) - (B J : ℝ) = (concatenationCutoff width i : ℝ) := by
    rw [hcut, Nat.cast_sub (hB (Nat.le_add_right _ _))]
  have hafter : (B (J + i + 1) : ℝ) - (B J : ℝ) =
      (concatenationCutoff width (i + 1) : ℝ) := by
    rw [hcut, Nat.cast_sub (hB (Nat.le_add_right _ _)), Nat.add_assoc]
  have hsize : (width i : ℝ) ≤ C * ((b : ℝ) ^ (J + i + 1)) ^ θ := by
    calc
      _ ≤ (B (J + i + 1) : ℝ) := by exact_mod_cast Nat.sub_le _ _
      _ ≤ _ := Nat.floor_le (mul_nonneg hC.le (by positivity))
  apply hL (J + i) hiL x _ hi₁ hi₂
  · change (selectedNumeralCount a (⌊x⌋₊ + 1) : ℝ) ≤ (B (J + i + 1) : ℝ) - (B J : ℝ)
    rw [hafter]
    exact_mod_cast hbounds.1
  · split_ifs with hnear
    · change (B (J + i) : ℝ) - (B J : ℝ) ≤ (selectedNumeralCount a (⌊x⌋₊ + 1) : ℝ)
      rw [hbefore]
      exact_mod_cast hbounds.2.1
    · change (B (J + i + 1) : ℝ) - (B J : ℝ) ≤ (selectedNumeralCount a (⌊x⌋₊ + 1) : ℝ)
      rw [hafter]
      exact_mod_cast hbounds.2.2 (by linarith)

end Normality
