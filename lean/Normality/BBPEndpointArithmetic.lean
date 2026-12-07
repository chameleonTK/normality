module

public import Normality.RadixEndpointApproximation

@[expose] public section

namespace Normality

open Set

/-- The signed BBP residue evaluated in exact rational arithmetic. -/
def bbpResidueRat (n : ℕ) : ℚ :=
  let remainder (j s : ℕ) : ℚ := ((16^(n-j) % (8*j+s) : ℕ) : ℚ) / (8*j+s : ℕ)
  ∑ j ∈ Finset.range (n+1),
    (4 * remainder j 1 - 2 * remainder j 4 - remainder j 5 - remainder j 6)

theorem bbpResidueRat_cast (n : ℕ) : (bbpResidueRat n : ℝ) = bbpResidue n := by
  simp only [bbpResidueRat, bbpResidue, remainderFraction, Rat.cast_sum,
    Rat.cast_sub, Rat.cast_mul, Rat.cast_div, Rat.cast_ofNat, Rat.cast_natCast]

/-- The integer test for closeness of the residue phase to the endpoint
`a / 16^k` at the certified BBP tail radius. -/
def bbpEndpointHit (n k a : ℕ) : Bool :=
  let q := bbpResidueRat n - (a : ℚ) / (16 : ℚ)^k
  let d : ℤ := q.den
  let r := q.num % d
  decide (15 * ((n : ℤ) + 1)^2 * min r (d - r) ≤ d)

/-- The integer test detects exactly the specified closed circle neighborhood. -/
theorem bbpEndpointHit_iff (n k a : ℕ) :
    bbpEndpointHit n k a = true ↔
      dist (bbpResidue n : UnitAddCircle)
        ((((a : ℝ) / (16 : ℝ)^k) : ℝ) : UnitAddCircle) ≤ 1 / (15 * ((n : ℝ)+1)^2) := by
  let q := bbpResidueRat n - (a : ℚ) / (16 : ℚ)^k
  let d : ℤ := q.den
  let r := q.num % d
  have hd : 0 < (d : ℝ) := Int.cast_pos.mpr (by dsimp [d]; exact_mod_cast q.den_pos)
  have hq : (q : ℝ) = bbpResidue n - (a : ℝ) / (16 : ℝ)^k := by
    dsimp [q]
    push_cast
    rw [bbpResidueRat_cast]
  have hfrac : Int.fract (q : ℝ) = (r : ℝ) / (d : ℝ) := by
    rw [Rat.cast_def]
    exact Int.fract_div_intCast_eq_div_intCast_mod
  have hone : 1 - (r : ℝ) / (d : ℝ) = ((d - r : ℤ) : ℝ) / (d : ℝ) := by
    push_cast
    field_simp
  rw [dist_eq_norm, ← AddCircle.coe_sub, ← hq, AddCircle.norm_eq]
  simp only [inv_one, one_mul, mul_one, abs_sub_round_eq_min, hfrac, hone]
  rw [min_div_div_right hd.le, ← Int.cast_min]
  change (decide (15 * ((n : ℤ) + 1)^2 * min r (d - r) ≤ d) = true) ↔ _
  rw [decide_eq_true_eq, div_le_div_iff₀ hd (by positivity), one_mul]
  rw [mul_comm ((min r (d - r) : ℤ) : ℝ)]
  norm_cast

/-- Checking all endpoints of a fixed hexadecimal grid is equivalent to one
circle distance test at the correspondingly scaled BBP residue. -/
theorem bbpGridEndpointHit_iff (n k : ℕ) :
    (∃ a : ℕ, a < 16^k ∧ bbpEndpointHit n k a = true) ↔
      dist ((((16 : ℝ)^k * bbpResidue n) : ℝ) : UnitAddCircle) 0 ≤
        (16 : ℝ)^k * (1 / (15 * ((n : ℝ) + 1)^2)) := by
  simp only [bbpEndpointHit_iff]
  have h := (dist_mul_grid_le_iff (B := 16^k) (by positivity) (bbpResidue n)
    (1 / (15 * ((n : ℝ) + 1)^2))).symm
  push_cast at h
  exact h

/-- The error budget for a fixed radix cell counts each start at most once,
including when its two endpoint neighborhoods overlap. -/
def bbpCellEndpointCount (starts : Finset ℕ) (k a : ℕ) : ℕ :=
  (starts.filter fun n => bbpEndpointHit n k a || bbpEndpointHit n k (a+1)).card

theorem bbpCellEndpointCount_eq (starts : Finset ℕ) (k a : ℕ) :
    bbpCellEndpointCount starts k a =
      endpointVisitCount starts (fun n => (bbpResidue n : UnitAddCircle))
        (fun n => 1 / (15 * ((n : ℝ)+1)^2))
        ((a : ℝ) / (16 : ℝ)^k) (((a : ℝ)+1) / (16 : ℝ)^k) := by
  classical
  unfold bbpCellEndpointCount endpointVisitCount
  congr 1
  ext n
  simp only [Finset.mem_filter, Bool.or_eq_true, bbpEndpointHit_iff, Nat.cast_add, Nat.cast_one]

/-- An exact integer upper certificate for the BBP interval-count error
at every finite collection of starts in a fixed radix cell. -/
theorem abs_circleVisitCount_bbpResidue_sub_le_cellEndpointCount
    (starts : Finset ℕ) (k a : ℕ) :
    |(circleVisitCount starts (fun n => (bbpResidue n : UnitAddCircle))
        (((↑) : ℝ → UnitAddCircle) '' Ico ((a : ℝ) / (16 : ℝ)^k) (((a : ℝ)+1) / (16 : ℝ)^k)) : ℝ) -
      circleVisitCount starts (fun n => (((16 : ℝ)^n * Real.pi : ℝ) : UnitAddCircle))
        (((↑) : ℝ → UnitAddCircle) '' Ico ((a : ℝ) / (16 : ℝ)^k) (((a : ℝ)+1) / (16 : ℝ)^k))|
      ≤ bbpCellEndpointCount starts k a := by
  rw [bbpCellEndpointCount_eq]
  exact abs_circleVisitCount_bbpResidue_sub_le _ _ _

/-- A candidate endpoint hit yields a constrained approximation to π.
The radius doubles when transferring the hit to the true orbit. -/
theorem exists_radixApproximation_of_bbpEndpointHit {n k a : ℕ}
    (h : bbpEndpointHit n k a = true) :
    ∃ j : ℤ, |Real.pi - (((a : ℝ) + (j : ℝ) * (16 : ℝ)^k) / (16 : ℝ)^(n+k))| ≤
      (2 / (15 * ((n : ℝ)+1)^2)) / (16 : ℝ)^n := by
  have hnear := (bbpEndpointHit_iff n k a).mp h
  have htail := dist_bbpResidue_pow_mul_pi_le n
  have hdist := dist_triangle (((16 : ℝ)^n * Real.pi : ℝ) : UnitAddCircle)
    (bbpResidue n : UnitAddCircle) ((((a : ℝ) / (16 : ℝ)^k) : ℝ) : UnitAddCircle)
  rw [dist_comm _ (bbpResidue n : UnitAddCircle)] at hdist
  have hbound := hdist.trans (add_le_add htail hnear)
  have hcast : ((a : ℤ) : ℝ) = (a : ℝ) := Int.cast_natCast a
  apply (dist_pow_mul_radixEndpoint_le_iff (b := 16) (by decide) n k Real.pi
    (2 / (15 * ((n : ℝ)+1)^2)) (a : ℤ)).mp
  rw [hcast]
  convert hbound using 1
  ring

end Normality
