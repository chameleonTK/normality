module

public import Normality.SchmidtDigitAverages
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt

@[expose] public section

namespace Normality

open Finset Filter
open scoped NNReal

/-- Absolute cosine factors along a geometric sequence admit an infinite product. -/
theorem schmidt_cosine_tail_multipliable (b x : ℝ) :
    Multipliable (fun j : ℕ => |Real.cos (Real.pi*(x/b^j))|) := by
  let f (j : ℕ) : ℝ≥0 := ⟨_, abs_nonneg (Real.cos (Real.pi*(x/b^j)))⟩
  have hf (j : ℕ) : f j ≤ 1 := Real.abs_cos_le_one _
  have hp := hasProd_of_isGLB_of_le_one (sInf (Set.range fun S : Finset ℕ => ∏ j ∈ S, f j))
    hf (isGLB_csInf (Set.range_nonempty _) (OrderBot.bddBelow _))
  exact (hp.map NNReal.toRealHom NNReal.continuous_coe).multipliable

private theorem one_sub_prod_le_sum_one_sub {ι : Type*} (f : ι → ℝ) (S : Finset ι)
    (hf₀ : ∀ i, 0 ≤ f i) (hf₁ : ∀ i, f i ≤ 1) :
    1-∏ i ∈ S, f i ≤ ∑ i ∈ S, (1-f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert i S hi ih =>
    rw [prod_insert hi, sum_insert hi]
    have hprod : (∏ j ∈ S, f j) ≤ 1 := prod_le_one₀ (fun j _ => hf₀ j) (fun j _ => hf₁ j)
    have hm := mul_le_of_le_one_right (sub_nonneg.mpr (hf₁ i)) hprod
    linarith

/-- Absolutely valued cosine factors at geometrically shrinking phases
have product at least one half when the first phase is sufficiently small. -/
theorem schmidt_cosine_tail_half_le {b x : ℝ} (hb : 2 ≤ b) (hx : |x| ≤ 1/4) :
    1/2 ≤ ∏' j : ℕ, |Real.cos (Real.pi*(x/b^j))| := by
  let f (j : ℕ) := |Real.cos (Real.pi*(x/b^j))|
  have hf₀ (j : ℕ) : 0 ≤ f j := abs_nonneg _
  have hf₁ (j : ℕ) : f j ≤ 1 := Real.abs_cos_le_one _
  let g (j : ℕ) := (3/8 : ℝ)*(1/4)^j
  have hdef (j : ℕ) : 1-f j ≤ g j := by
    let y := Real.pi*(x/b^j)
    have hy : 1-f j ≤ y^2/2 := by
      change 1-|Real.cos y| ≤ _
      linarith [Real.one_sub_sq_div_two_le_cos (x := y), le_abs_self (Real.cos y)]
    refine hy.trans ?_
    have hpow : (4 : ℝ)^j ≤ (b^2)^j :=
      pow_le_pow_left₀ (by norm_num) (by nlinarith) j
    have hπx : Real.pi*|x| ≤ 3.15/4 := by
      calc
        _ ≤ 3.15*|x| := mul_le_mul_of_nonneg_right Real.pi_lt_d2.le (abs_nonneg _)
        _ ≤ _ := by linarith
    have hn : (Real.pi*|x|)^2/2 ≤ 3/8 := by
      have hs := pow_le_pow_left₀ (mul_nonneg Real.pi_pos.le (abs_nonneg x)) hπx 2
      norm_num at hs ⊢
      linarith
    have he : y^2/2 = ((Real.pi*|x|)^2/2)/(b^2)^j := by
      have hcomm : (b^j)^2 = (b^2)^j := by
        rw [← pow_mul, ← pow_mul, Nat.mul_comm j 2]
      simp only [y, mul_pow, div_pow, sq_abs, hcomm]
      ring
    rw [he]
    change _ ≤ (3/8)*(1/4)^j
    rw [div_pow, one_pow, mul_one_div]
    exact (div_le_div_of_nonneg_right hn (by positivity)).trans
      (div_le_div_of_nonneg_left (by norm_num) (by positivity) hpow)
  have hg := (summable_geometric_of_lt_one (by norm_num : 0 ≤ (1/4 : ℝ)) (by norm_num)).mul_left (3/8)
  have hsum : (∑' j, g j) = 1/2 := by
    dsimp [g]
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
    norm_num
  refine ge_of_tendsto (schmidt_cosine_tail_multipliable b x).hasProd (Eventually.of_forall ?_)
  intro S
  have hdef' : (∑ j ∈ S, (1-f j)) ≤ 1/2 := by
    exact (sum_le_sum fun j _ => hdef j).trans
      ((hg.sum_le_tsum S (fun _ _ => by positivity)).trans_eq hsum)
  linarith [one_sub_prod_le_sum_one_sub f S hf₀ hf₁, hdef']

/-- Splitting the cosine product at a finite precision leaves a tail
whose first phase starts at the first omitted denominator. -/
theorem schmidt_cosine_prod_range_mul_tail {b : ℝ} (x : ℝ) (K L : ℕ) :
    (∏ j ∈ range L, |Real.cos (Real.pi*(x/b^(K+j)))|) *
      (∏' j : ℕ, |Real.cos (Real.pi*(x/b^(K+L+j)))|) =
      ∏' j : ℕ, |Real.cos (Real.pi*(x/b^(K+j)))| := by
  let f (j : ℕ) := |Real.cos (Real.pi*(x/b^(K+j)))|
  have he (j : ℕ) : f (j+L) = |Real.cos (Real.pi*((x/b^(K+L))/b^j))| := by
    dsimp [f]
    rw [div_div, ← pow_add, show K+(j+L) = K+L+j by omega]
  have hmul : Multipliable (fun j => f (j+L)) := by
    simp_rw [he]
    exact schmidt_cosine_tail_multipliable _ _
  have hprod := hmul.prod_mul_tprod_nat_mul'
  simpa only [f, show ∀ i : ℕ, K+(i+L) = K+L+i by omega] using hprod

/-- A finite cosine product is at most twice the full product once the
first omitted denominator is at least four times the numerator. -/
theorem schmidt_cosine_prod_range_le_two_tprod {b : ℝ} (hb : 2 ≤ b) (x : ℝ) (K L : ℕ)
    (hcut : 4*|x| ≤ b^(K+L)) :
    (∏ j ∈ range L, |Real.cos (Real.pi*(x/b^(K+j)))|) ≤
      2*∏' j : ℕ, |Real.cos (Real.pi*(x/b^(K+j)))| := by
  have hb₀ : 0 < b := by linarith
  have hp : 0 < b^(K+L) := pow_pos hb₀ _
  have hx : |x/b^(K+L)| ≤ 1/4 := by
    rw [abs_div, abs_of_pos hp, div_le_iff₀ hp]
    linarith
  have htail := schmidt_cosine_tail_half_le hb hx
  simp_rw [div_div, ← pow_add] at htail
  rw [← schmidt_cosine_prod_range_mul_tail (b := b) x K L]
  have hn : 0 ≤ ∏ j ∈ range L, |Real.cos (Real.pi*(x/b^(K+j)))| :=
    prod_nonneg (fun _ _ => abs_nonneg _)
  nlinarith [mul_le_mul_of_nonneg_left htail hn]

/-- Restricted-digit Fourier sums inherit the full cosine bound when the
source precision reaches the uniform tail regime. -/
theorem restrictedDigit_characterSum_le_two_schmidt_tprod {b : ℝ} (hb : 2 ≤ b)
    (x : ℝ) (K L A : ℕ) (hcut : 4*|x| ≤ b^(K+L)) :
    ‖∑ v : Fin L → Fin (2*A), polynomialPhase (∑ j : Fin L, (x/b^(K+j.val))*(v j : ℝ))‖ ≤
      (2*(A : ℝ))^L * (2*∏' j : ℕ, |Real.cos (Real.pi*(x/b^(K+j)))|) := by
  refine (restrictedDigit_characterSum_cosine_bound A L _).trans ?_
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact (Fin.prod_univ_eq_prod_range (fun j : ℕ => |Real.cos (Real.pi*(x/b^(K+j)))|) L).trans_le
    (schmidt_cosine_prod_range_le_two_tprod hb x K L hcut)


/-- The signed numerator in a restricted digit sum can be replaced by
its natural absolute value in the resulting cosine bound. -/
theorem restrictedDigit_characterSum_le_two_schmidt_natAbs_tprod {b : ℕ} (hb : 2 ≤ b)
    (x : ℤ) (K L A : ℕ) (hcut : 4*x.natAbs ≤ b^(K+L)) :
    ‖∑ v : Fin L → Fin (2*A),
      polynomialPhase (∑ j : Fin L, ((x : ℝ)/(b : ℝ)^(K+j.val))*(v j : ℝ))‖ ≤
      (2*(A : ℝ))^L * (2*∏' j : ℕ, |Real.cos (Real.pi*((x.natAbs : ℝ)/(b : ℝ)^(K+j)))|) := by
  have hb' : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hx : (x.natAbs : ℝ) = |(x : ℝ)| := by
    rw [← Int.cast_natCast, Int.natCast_natAbs, Int.cast_abs]
  have hcut' : 4*|(x : ℝ)| ≤ (b : ℝ)^(K+L) := by
    rw [← hx]
    exact_mod_cast hcut
  refine (restrictedDigit_characterSum_le_two_schmidt_tprod hb' (x : ℝ) K L A hcut').trans_eq ?_
  congr 2
  apply tprod_congr
  intro j
  have hp : 0 < (b : ℝ)^(K+j) := pow_pos (by linarith) _
  have hπ : Real.pi*((x.natAbs : ℝ)/(b : ℝ)^(K+j)) = |Real.pi*((x : ℝ)/(b : ℝ)^(K+j))| := by
    rw [abs_mul, abs_of_pos Real.pi_pos, abs_div, abs_of_pos hp, hx]
  rw [hπ, Real.cos_abs]

end Normality
