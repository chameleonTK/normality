module

public import Normality.AlgebraicComplexity
import DiophantineApproximation.TranscendenceCriterion

@[expose] public section

namespace Normality

open Filter

/-- The pinned integer-base stammering theorem uses the same digit value,
zero-based period window, and ceiling convention as the local criterion. -/
theorem stammeringTranscendenceCriterion_of_two_le {b : ℕ} (hb : 2 ≤ b) :
    StammeringTranscendenceCriterion b := by
  intro a hirr w C hw hC r s hs hrs hper
  exact Real.transcendental_ofDigits_of_forall_periodic hb hirr hw hC hs hrs hper

/-- Adamczewski–Bugeaud in the local canonical digit convention. -/
theorem tendsto_factorComplexity_div_of_irrational_algebraic {b : ℕ} [NeZero b]
    (hb : 2 ≤ b) {x : ℝ} (halg : IsAlgebraic ℚ x) (hirr : Irrational x) :
    Tendsto (fun k => (factorComplexity (radixDigits b x) k : ℝ) / k) atTop atTop :=
  tendsto_factorComplexity_div_of_stammeringCriterion hb
    (stammeringTranscendenceCriterion_of_two_le hb) halg hirr

end Normality
