module

public import Normality.AbsoluteNormalBorel
public import Normality.RationalAffine
public import Mathlib.Probability.Distributions.Bernoulli
public import Mathlib.Probability.ProductMeasure
public import Mathlib.Topology.Instances.CantorSet

@[expose] public section

namespace Normality

open MeasureTheory ProbabilityTheory

/-- Independent fair binary coordinates. -/
noncomputable def fairBitStreamMeasure : Measure (ℕ → Bool) :=
  Measure.infinitePi (fun _ : ℕ =>
    bernoulliMeasure false true
      (⟨(1 : ℝ) / 2, by constructor <;> norm_num⟩ : unitInterval))

instance : IsProbabilityMeasure fairBitStreamMeasure := by
  unfold fairBitStreamMeasure
  infer_instance

/-- The ternary number using Cassels's digits zero and one. -/
noncomputable def cantorPoint01 (s : ℕ → Bool) : ℝ :=
  Real.ofDigits (fun n => cond (s n) (1 : Fin 3) 0)

/-- The usual ternary Cantor number using digits zero and two. -/
noncomputable def cantorPoint02 (s : ℕ → Bool) : ℝ :=
  Real.ofDigits (fun n => cond (s n) (2 : Fin 3) 0)

theorem measurable_cantorPoint01 : Measurable cantorPoint01 :=
  (Real.continuous_ofDigits.comp (by fun_prop : Continuous
    (fun s : ℕ → Bool => fun n => cond (s n) (1 : Fin 3) 0))).measurable

theorem measurable_cantorPoint02 : Measurable cantorPoint02 :=
  (Real.continuous_ofDigits.comp (by fun_prop : Continuous
    (fun s : ℕ → Bool => fun n => cond (s n) (2 : Fin 3) 0))).measurable

/-- The pushforward of the fair product law for the ternary digits zero and one. -/
noncomputable def cantorMeasure01 : Measure ℝ :=
  fairBitStreamMeasure.map cantorPoint01

/-- The usual ternary Cantor probability measure. -/
noncomputable def cantorMeasure02 : Measure ℝ :=
  fairBitStreamMeasure.map cantorPoint02

instance : IsProbabilityMeasure cantorMeasure01 := by
  unfold cantorMeasure01
  infer_instance

instance : IsProbabilityMeasure cantorMeasure02 := by
  unfold cantorMeasure02
  infer_instance

theorem cantorPoint02_eq_two_mul (s : ℕ → Bool) :
    cantorPoint02 s = 2 * cantorPoint01 s := by
  unfold cantorPoint02 cantorPoint01 Real.ofDigits
  rw [← tsum_mul_left]
  apply tsum_congr
  intro n
  cases h : s n <;> simp [Real.ofDigitsTerm, h]

theorem cantorMeasure01_map_two_mul :
    cantorMeasure01.map (fun x : ℝ => 2 * x) = cantorMeasure02 := by
  unfold cantorMeasure01 cantorMeasure02
  rw [Measure.map_map (by fun_prop) measurable_cantorPoint01]
  congr 1
  funext s
  exact (cantorPoint02_eq_two_mul s).symm

theorem ae_cantorMeasure02_mem_cantorSet :
    ∀ᵐ x ∂cantorMeasure02, x ∈ cantorSet := by
  apply (ae_map_iff measurable_cantorPoint02.aemeasurable isClosed_cantorSet.measurableSet).2
  exact Filter.Eventually.of_forall ofDigits_bool_to_fin_three_mem_cantorSet

/-- Either of the two fair ternary conventions gives the same
almost-everywhere normality assertion for each fixed integer base. -/
theorem ae_isNormalReal_cantorMeasure02_iff {b : ℕ} (hb : 2 ≤ b) :
    (∀ᵐ x ∂cantorMeasure02, isNormalReal b x) ↔
      ∀ᵐ x ∂cantorMeasure01, isNormalReal b x := by
  obtain ⟨F, hF, he⟩ := normalReal_isPi03 hb
  have hmeas : MeasurableSet {x : ℝ | isNormalReal b x} := by
    rw [he]
    exact MeasurableSet.iInter fun i => MeasurableSet.iUnion fun n => (hF i n).measurableSet
  rw [← cantorMeasure01_map_two_mul, ae_map_iff (by fun_prop) hmeas]
  apply Filter.eventually_congr
  exact Filter.Eventually.of_forall fun x => by
    simpa only [Rat.cast_ofNat] using isNormalReal_rat_mul_iff hb (2 : ℚ) (by norm_num) x

end Normality
