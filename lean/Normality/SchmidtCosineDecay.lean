module

public import Normality.SchmidtCutoffEstimate
public import Normality.SchmidtCosineTail

@[expose] public section

namespace Normality

open Finset Filter

/-- Schmidt's cosine product at digit cutoff `K`. -/
noncomputable def schmidtCosineProduct (s K n : ℕ) : ℝ :=
  ∏' j : ℕ, |Real.cos (Real.pi*((n : ℝ)/(s : ℝ)^(K+1+j)))|

/-- The infinite product admits the same bound as the finite product
covering all good pairs above the cutoff. -/
theorem schmidt_cosineProduct_le {s : ℕ} (hs : 2 ≤ s) (K n : ℕ) :
    schmidtCosineProduct s K n ≤
      (Real.cos (Real.pi*(1/(s : ℝ)^2)))^(schmidtGoodAdjacentPairs s K n) := by
  let f (j : ℕ) := |Real.cos (Real.pi*((n : ℝ)/(s : ℝ)^(K+1+j)))|
  let S := (range (n+1)).filter (fun k => K ≤ k)
  let e (k : ℕ) := k-K+1
  have he (k : ℕ) (hk : k ∈ S) : K+1+e k = k+2 := by
    have := (mem_filter.mp hk).2
    dsimp [e]
    omega
  have hinj : Set.InjOn e S := by
    intro k hk j hj h
    have h₁ := he k hk
    have h₂ := he j hj
    omega
  have hsub : (∏' j, f j) ≤ ∏ j ∈ S.image e, f j := by
    have hf : Multipliable f := by
      simpa only [f, pow_add, ← div_div] using
        schmidt_cosine_tail_multipliable (s : ℝ) ((n : ℝ)/(s : ℝ)^(K+1))
    apply le_of_tendsto hf.hasProd
    filter_upwards [eventually_ge_atTop (S.image e)] with T hT
    exact prod_le_prod_of_subset_of_le_one₀ hT (fun _ _ => abs_nonneg _) (fun _ _ _ => Real.abs_cos_le_one _)
  unfold schmidtCosineProduct
  refine hsub.trans ?_
  rw [prod_image hinj]
  convert radix_cosineProduct_le_pow_of_good_pairs hs (n := n) S using 1
  · exact prod_congr rfl (fun k hk => by simp only [f, he k hk])
  · unfold schmidtGoodAdjacentPairs S
    rw [filter_filter]


/-- Hilfssatz 5. Multiplicative independence gives power saving in the
sum of cosine products, uniformly in the cutoff and multiplier. -/
theorem schmidt_crossBase_decay {r s : RadixBase} (hrs : ¬ commonBasePower r s) :
    ∃ ε C : ℝ, 0 < ε ∧ ε < 1/2 ∧ 0 ≤ C ∧
      ∀ N K l : ℕ, 0 < N → s.val^K ≤ l →
        (∑ j ∈ range N, schmidtCosineProduct s.val K (l*r.val^j)) ≤ C*(N : ℝ)^(1-ε) := by
  obtain ⟨α, δ, C, hα, hδ, hC, hcount⟩ := schmidt_fewAdjacentPairs_above_cutoff_le hrs
  let τ := 1/(s.val : ℝ)^2
  let ρ := Real.cos (Real.pi*τ)
  have hs : (2 : ℝ) ≤ s.val := by exact_mod_cast s.property
  have hτ : 0 < τ := by dsimp [τ]; positivity
  have hτ' : τ < 1/2 := by
    dsimp [τ]
    rw [div_lt_iff₀ (by positivity)]
    nlinarith
  have hρ : 0 < ρ := by
    apply Real.cos_pos_of_mem_Ioo
    constructor
    · nlinarith [mul_pos Real.pi_pos hτ, Real.pi_pos]
    · nlinarith [mul_lt_mul_of_pos_left hτ' Real.pi_pos]
  have hρ₁ : ρ < 1 :=
    (abs_cos_pi_le_of_away_endpoints hτ (le_refl τ) (by linarith)).2
  let ε := min (1/4) (min δ (-α*Real.log ρ))
  have hε : 0 < ε := lt_min (by norm_num) (lt_min hδ
    (mul_pos_of_neg_of_neg (neg_neg_of_pos hα) (Real.log_neg hρ hρ₁)))
  have hεδ : ε ≤ δ := (min_le_right _ _).trans (min_le_left _ _)
  have hερ : ε ≤ -α*Real.log ρ := (min_le_right _ _).trans (min_le_right _ _)
  obtain ⟨L, hL⟩ := eventually_atTop.mp hcount
  let D := max (C+1) L
  refine ⟨ε, D, hε, (min_le_left _ _).trans_lt (by norm_num), le_trans (by linarith) (le_max_left _ _), ?_⟩
  intro N K l hN hl
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hN₁ : (1 : ℝ) ≤ N := by exact_mod_cast hN
  let f (j : ℕ) := schmidtCosineProduct s.val K (l*r.val^j)
  let g (j : ℕ) := schmidtGoodAdjacentPairs s.val K (l*r.val^j)
  let S := (range N).filter (fun j => (g j : ℝ) ≤ α*Real.log N)
  let T := (range N).filter (fun j => ¬ (g j : ℝ) ≤ α*Real.log N)
  have hf₁ (j : ℕ) : f j ≤ 1 :=
    (schmidt_cosineProduct_le s.property K _).trans (pow_le_one₀ hρ.le hρ₁.le)
  by_cases hNL : L ≤ N
  · have hS : (∑ j ∈ S, f j) ≤ C*(N : ℝ)^(1-ε) := by
      calc
        _ ≤ ∑ _ ∈ S, (1 : ℝ) := sum_le_sum (fun j _ => hf₁ j)
        _ = (S.card : ℝ) := by simp
        _ ≤ C*(N : ℝ)^(1-δ) := hL N hNL K l hl
        _ ≤ _ := mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hN₁ (sub_le_sub_left hεδ _)) hC
    have hT : (∑ j ∈ T, f j) ≤ (N : ℝ)^(1-ε) := by
      have heq : ρ^(α*Real.log N) = (N : ℝ)^(α*Real.log ρ) := by
        rw [Real.rpow_def_of_pos hρ, Real.rpow_def_of_pos hN']
        congr 1
        ring
      calc
        _ ≤ ∑ _ ∈ T, (N : ℝ)^(-ε) := by
          apply sum_le_sum
          intro j hj
          have hgood : α*Real.log N ≤ (g j : ℝ) := (lt_of_not_ge (mem_filter.mp hj).2).le
          calc
            _ ≤ ρ^(g j) := schmidt_cosineProduct_le s.property K _
            _ ≤ ρ^(α*Real.log N) := by
              rw [← Real.rpow_natCast]
              exact Real.rpow_le_rpow_of_exponent_ge hρ hρ₁.le hgood
            _ = (N : ℝ)^(α*Real.log ρ) := heq
            _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hN₁ (by linarith)
        _ = (T.card : ℝ)*(N : ℝ)^(-ε) := by simp [nsmul_eq_mul]
        _ ≤ (N : ℝ)*(N : ℝ)^(-ε) := mul_le_mul_of_nonneg_right
          (Nat.cast_le.mpr ((card_filter_le _ _).trans_eq (card_range _))) (by positivity)
        _ = _ := by
          rw [show 1-ε = 1+(-ε) from sub_eq_add_neg _ _, Real.rpow_add hN', Real.rpow_one]
    change (∑ j ∈ range N, f j) ≤ _
    rw [← sum_filter_add_sum_filter_not (range N) (fun j => (g j : ℝ) ≤ α*Real.log N) f]
    refine (add_le_add hS hT).trans ?_
    calc
      _ = (C+1)*(N : ℝ)^(1-ε) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity)
  · calc
      _ ≤ ∑ _ ∈ range N, (1 : ℝ) := sum_le_sum (fun j _ => hf₁ j)
      _ = (N : ℝ) := by simp
      _ ≤ D*1 := by
        rw [mul_one]
        exact (Nat.cast_le.mpr (le_of_lt (lt_of_not_ge hNL))).trans (le_max_right _ _)
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.one_le_rpow hN₁ (by have := min_le_left (1/4 : ℝ) (min δ (-α*Real.log ρ)); linarith))
        (le_trans (Nat.cast_nonneg L) (le_max_right _ _))

end Normality
