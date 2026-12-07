module

public import Normality.BasePowers
public import Normality.Borel
public import Normality.RationalOrbits

@[expose] public section

namespace Normality

open MeasureTheory

/-- Integer radix bases eligible for the prescription theorem. -/
abbrev RadixBase := {b : ℕ // 2 ≤ b}

/-- Two eligible bases are equivalent when they have a common positive power. -/
def commonBasePower (a b : RadixBase) : Prop :=
  ∃ m n : ℕ, 0 < m ∧ 0 < n ∧ a.val ^ m = b.val ^ n

theorem commonBasePower_equivalence : Equivalence commonBasePower where
  refl a := ⟨1, 1, Nat.one_pos, Nat.one_pos, rfl⟩
  symm := by
    rintro a b ⟨m, n, hm, hn, he⟩
    exact ⟨n, m, hn, hm, he.symm⟩
  trans := by
    rintro a b c ⟨m, n, hm, hn, hab⟩ ⟨p, q, hp, hq, hbc⟩
    refine ⟨m * p, q * n, Nat.mul_pos hm hp, Nat.mul_pos hq hn, ?_⟩
    calc
      a.val ^ (m * p) = (a.val ^ m) ^ p := pow_mul _ _ _
      _ = (b.val ^ n) ^ p := by rw [hab]
      _ = (b.val ^ p) ^ n := by rw [← pow_mul, ← pow_mul, Nat.mul_comm n p]
      _ = (c.val ^ q) ^ n := by rw [hbc]
      _ = c.val ^ (q * n) := (pow_mul _ _ _).symm

/-- The set of radix bases in which a real is normal. -/
def normalBaseSpectrum (x : ℝ) : Set RadixBase :=
  {b | isNormalReal b.val x}

/-- Any realizable spectrum must contain whole common-power classes. -/
theorem normalBaseSpectrum_saturated (x : ℝ) {a b : RadixBase}
    (hab : commonBasePower a b) :
    a ∈ normalBaseSpectrum x ↔ b ∈ normalBaseSpectrum x := by
  obtain ⟨m, n, hm, hn, he⟩ := hab
  exact isNormalReal_iff_of_common_basePow a.property b.property hm hn he x

/-- The empty set of normal bases is realized by a rational. -/
theorem normalBaseSpectrum_ratCast (q : ℚ) : normalBaseSpectrum (q : ℝ) = ∅ := by
  ext b
  simp only [normalBaseSpectrum, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
  exact not_isNormalReal_ratCast b.property q

/-- Almost every real realizes the full set of normal bases. -/
theorem ae_normalBaseSpectrum_eq_univ : ∀ᵐ x : ℝ, normalBaseSpectrum x = Set.univ := by
  filter_upwards [ae_isAbsolutelyNormal] with x hx
  exact Set.eq_univ_of_forall fun b => hx b.val b.property

end Normality
