module

public import Normality.ConcatenationGrowth
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

/-- The number of selected integers strictly below an integer cutoff. For a
strictly increasing positive sequence, indices at least the cutoff cannot contribute. -/
noncomputable def selectedNumeralCount (a : ℕ → ℕ) (X : ℕ) : ℕ :=
  ((Finset.range X).filter fun i => a i < X).card

/-- The number of positions up to the cutoff that satisfy the exceptional predicate. -/
noncomputable def exceptionalNumeralCount (bad : ℕ → Prop) (X : ℕ) : ℕ :=
  ((Finset.range X).filter bad).card

private theorem succ_le_of_positive_strictMono {a : ℕ → ℕ} (ha : 0 < a 0)
    (hmono : StrictMono a) (n : ℕ) : n + 1 ≤ a n := by
  induction n with
  | zero => exact ha
  | succ n ih => exact Nat.succ_le_of_lt (ih.trans_lt (hmono (Nat.lt_succ_self n)))

theorem selectedNumeralCount_at_term {a : ℕ → ℕ} (ha : 0 < a 0)
    (hmono : StrictMono a) (n : ℕ) : selectedNumeralCount a (a n) = n := by
  have hfilter : ((Finset.range (a n)).filter fun i => a i < a n) = Finset.range n := by
    ext i
    simp only [Finset.mem_filter, Finset.mem_range, hmono.lt_iff_lt]
    exact ⟨And.right, fun hi => ⟨hi.trans_le (Nat.le_of_succ_le
      (succ_le_of_positive_strictMono ha hmono n)), hi⟩⟩
  simp [selectedNumeralCount, hfilter]

/-- The Copeland–Erdős counting hypothesis gives an eventual power bound
with each exponent greater than one. -/
theorem eventually_le_rpow_of_selectedNumeralCount {a : ℕ → ℕ} (ha : 0 < a 0)
    (hmono : StrictMono a)
    (hdense : ∀ θ : ℝ, 0 < θ → θ < 1 →
      ∀ᶠ X : ℕ in atTop, (X : ℝ) ^ θ ≤ (selectedNumeralCount a X : ℝ))
    {p : ℝ} (hp : 1 < p) :
    ∀ᶠ n : ℕ in atTop, (a n : ℝ) ≤ (n : ℝ) ^ p := by
  have hpa : 0 < p := zero_lt_one.trans hp
  have ht : Tendsto a atTop atTop := by
    apply tendsto_atTop.2
    intro N
    filter_upwards [eventually_ge_atTop N] with n hn
    exact hn.trans (Nat.le_of_succ_le (succ_le_of_positive_strictMono ha hmono n))
  filter_upwards [ht.eventually (hdense p⁻¹ (inv_pos.mpr hpa) (inv_lt_one_of_one_lt₀ hp))]
    with n hn
  rw [selectedNumeralCount_at_term ha hmono] at hn
  calc
    (a n : ℝ) = ((a n : ℝ) ^ p⁻¹) ^ p := by
      rw [← Real.rpow_mul (Nat.cast_nonneg _), inv_mul_cancel₀ hpa.ne', Real.rpow_one]
    _ ≤ (n : ℝ) ^ p := Real.rpow_le_rpow (by positivity) hn hpa.le

/-- A power-saving bound in the ambient integers gives zero exceptional-index
density for a selection satisfying the Copeland–Erdős hypothesis. -/
theorem tendsto_exceptionalIndexDensity_of_count_bound {a : ℕ → ℕ} (ha : 0 < a 0)
    (hmono : StrictMono a)
    (hdense : ∀ θ : ℝ, 0 < θ → θ < 1 →
      ∀ᶠ X : ℕ in atTop, (X : ℝ) ^ θ ≤ (selectedNumeralCount a X : ℝ))
    (bad : ℕ → Prop) {α C : ℝ} (hα : 0 < α) (hαone : α < 1) (hC : 0 ≤ C)
    (hcount : ∀ᶠ X : ℕ in atTop, (exceptionalNumeralCount bad X : ℝ) ≤ C * (X : ℝ) ^ α) :
    Tendsto (fun N : ℕ => (exceptionalNumeralCount (fun i => bad (a i)) N : ℝ) / (N : ℝ))
      atTop (𝓝 0) := by
  let p : ℝ := (1 + α⁻¹) / 2
  have hp : 1 < p := by
    have hinv : 1 < α⁻¹ := (one_lt_inv₀ hα).2 hαone
    dsimp [p]
    linarith
  have hexp : p * α < 1 := by
    dsimp [p]
    rw [div_mul_eq_mul_div, add_mul, inv_mul_cancel₀ hα.ne', one_mul]
    linarith
  have hcast : Tendsto (fun N : ℕ => (N : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have hlim : Tendsto (fun N : ℕ => C * (N : ℝ) ^ (p * α - 1)) atTop (𝓝 0) := by
    simpa only [neg_sub, mul_zero, Function.comp_def] using
      ((tendsto_rpow_neg_atTop (sub_pos.mpr hexp)).comp hcast).const_mul C
  have ht : Tendsto a atTop atTop := by
    apply tendsto_atTop.2
    intro N
    filter_upwards [eventually_ge_atTop N] with n hn
    exact hn.trans (Nat.le_of_succ_le (succ_le_of_positive_strictMono ha hmono n))
  have hsub (N : ℕ) :
      exceptionalNumeralCount (fun i => bad (a i)) N ≤ exceptionalNumeralCount bad (a N) := by
    unfold exceptionalNumeralCount
    apply Finset.card_le_card_of_injOn a _ hmono.injective.injOn
    intro i hi
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range] at hi ⊢
    exact ⟨hmono hi.1, hi.2⟩
  refine squeeze_zero' (Eventually.of_forall fun _ => by positivity) ?_ hlim
  filter_upwards [ht.eventually hcount, eventually_le_rpow_of_selectedNumeralCount ha hmono hdense hp,
    eventually_gt_atTop (0 : ℕ)] with N hN hg hpos
  have hposR : 0 < (N : ℝ) := Nat.cast_pos.mpr hpos
  calc
    (exceptionalNumeralCount (fun i => bad (a i)) N : ℝ) / (N : ℝ) ≤
        (exceptionalNumeralCount bad (a N) : ℝ) / (N : ℝ) :=
      div_le_div_of_nonneg_right (by exact_mod_cast hsub N) hposR.le
    _ ≤ (C * ((a N : ℝ) ^ α)) / (N : ℝ) :=
      div_le_div_of_nonneg_right hN hposR.le
    _ ≤ (C * (((N : ℝ) ^ p) ^ α)) / (N : ℝ) :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow (Nat.cast_nonneg _) hg hα.le) hC) hposR.le
    _ = C * (N : ℝ) ^ (p * α - 1) := by
      rw [← Real.rpow_mul hposR.le, Real.rpow_sub hposR, Real.rpow_one, mul_div_assoc]

/-- A numeral is atypical when its internal count misses the expected count
by more than the prescribed fraction of its digit length. -/
noncomputable def atypicalNumeral {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (ε : ℝ) (a : ℕ) : Prop :=
  ε * ((b.digits a).length : ℝ) <
    |(finiteWordOccurrenceCount (numeralWord b hb a) w : ℝ) -
      (1 / (b : ℝ) ^ k) * ((b.digits a).length : ℝ)|

/-- The Copeland–Erdős reduction from the fixed-word power-saving estimate
to symbolic normality at every prefix. -/
theorem isNormalStream_of_selectedNumeralCount_of_count_bound {b : ℕ} (hb : 2 ≤ b)
    (a : ℕ → ℕ) (hmono : StrictMono a) (ha : ∀ i, 0 < a i)
    (hdense : ∀ θ : ℝ, 0 < θ → θ < 1 →
      ∀ᶠ X : ℕ in atTop, (X : ℝ) ^ θ ≤ (selectedNumeralCount a X : ℝ))
    (hbound : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      ∃ α : ℝ, 0 < α ∧ α < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧
        ∀ᶠ X : ℕ in atTop,
          (exceptionalNumeralCount (atypicalNumeral hb w ε) X : ℝ) ≤ C * (X : ℝ) ^ α) :
    isNormalStream b (concatenateWords (fun i => (b.digits (a i)).length)
      (fun i => numeralLength_pos b hb (ha i)) (fun i => numeralWord b hb (a i))) := by
  apply isNormalStream_concatenateNumerals_of_exceptionalDensity hb a hmono ha 2
  · filter_upwards [eventually_le_rpow_of_selectedNumeralCount (ha 0) hmono hdense
      (show (1 : ℝ) < 2 by norm_num)] with n hn
    exact hn.trans (Real.rpow_le_rpow (Nat.cast_nonneg _) (by linarith) (by norm_num))
  · intro k hk w ε hε
    obtain ⟨α, hα, hαone, C, hC, hc⟩ := hbound k hk w ε hε
    exact tendsto_exceptionalIndexDensity_of_count_bound
      (ha 0) hmono hdense (atypicalNumeral hb w ε) hα hαone hC hc

end Normality
