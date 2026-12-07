module

public import Normality.SchmidtDigitAverages
public import Normality.SchmidtCosineDecay
public import Normality.SchmidtCosineTail

@[expose] public section

namespace Normality

open Finset

/-- The energy kernel for restricted digits is symmetric. Bounding one
triangle by the sum over each positive offset bounds the full energy. -/
theorem schmidt_symmetric_kernel_sum_le {M : ℕ} (w : ℕ → ℕ → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hsymm : ∀ i j, w i j = w j i)
    (hdiag : ∀ i, w i i ≤ 1) (B : ℕ → ℝ)
    (hB : ∀ d, ∑ j ∈ range (M-d), w (j+d) j ≤ B d) :
    (∑ i ∈ range M, ∑ j ∈ range M, w i j) ≤
      (M : ℝ)+2*∑ d ∈ Ico 1 M, B d := by
  let S := (range M) ×ˢ (range M)
  let D := S.filter (fun p => p.1 = p.2)
  let U := S.filter (fun p => p.2 < p.1)
  let L := S.filter (fun p => p.1 < p.2)
  let E := (Ico 1 M) ×ˢ (range M)
  let f (p : ℕ × ℕ) := w p.1 p.2
  let g (q : ℕ × ℕ) := if q.2 < M-q.1 then w (q.2+q.1) q.2 else 0
  have hD : (∑ p ∈ D, f p) ≤ (M : ℝ) := by
    refine (sum_le_sum_of_injOn (t := range M) (g := fun _ => (1 : ℝ))
      Prod.fst ?_ ?_ (fun p hp => ?_) (by simp)).trans ?_
    · intro p hp q hq he
      have hp' := (mem_filter.mp (mem_coe.mp hp)).2
      have hq' := (mem_filter.mp (mem_coe.mp hq)).2
      exact Prod.ext he (hp'.symm.trans (he.trans hq'))
    · intro i hi
      obtain ⟨p, hp, rfl⟩ := mem_image.mp hi
      exact (mem_product.mp (mem_filter.mp hp).1).1
    · have he := (mem_filter.mp hp).2
      change w p.1 p.2 ≤ 1
      simpa only [he] using hdiag p.1
    · simp
  have hU : (∑ p ∈ U, f p) ≤ ∑ d ∈ Ico 1 M, B d := by
    have hUE : (∑ p ∈ U, f p) ≤ ∑ q ∈ E, g q := by
      apply sum_le_sum_of_injOn (fun p => (p.1-p.2, p.2))
      · intro p hp q hq he
        have hp' := (mem_filter.mp (mem_coe.mp hp)).2
        have hq' := (mem_filter.mp (mem_coe.mp hq)).2
        have h₁ := congrArg Prod.fst he
        have h₂ := congrArg Prod.snd he
        dsimp at h₁ h₂
        exact Prod.ext (by omega) h₂
      · intro q hq
        obtain ⟨p, hp, rfl⟩ := mem_image.mp hq
        obtain ⟨hp, hlt⟩ := mem_filter.mp hp
        obtain ⟨h₁, h₂⟩ := mem_product.mp hp
        have hi := mem_range.mp h₁
        exact mem_product.mpr ⟨mem_Ico.mpr ⟨by omega, by omega⟩, h₂⟩
      · intro p hp
        obtain ⟨hp, hlt⟩ := mem_filter.mp hp
        have hi := mem_range.mp (mem_product.mp hp).1
        have hq : p.2 < M-(p.1-p.2) := by omega
        dsimp [f, g]
        rw [ite_eq_left hq, Nat.add_sub_of_le hlt.le]
      · intro q _ _
        dsimp [g]
        split_ifs
        · exact hw _ _
        · exact le_rfl
    refine hUE.trans ?_
    rw [sum_product]
    apply sum_le_sum
    intro d hd
    dsimp [g]
    rw [← sum_filter]
    have hfilter : (range M).filter (fun q => q < M-d) = range (M-d) := by
      ext q
      simp only [mem_filter, mem_range]
      exact ⟨And.right, fun h => ⟨h.trans_le (Nat.sub_le _ _), h⟩⟩
    rw [hfilter]
    exact hB d
  have hLU : (∑ p ∈ L, f p) ≤ ∑ p ∈ U, f p := by
    apply sum_le_sum_of_injOn Prod.swap
    · intro p _ q _ h
      exact Prod.swap_injective h
    · intro q hq
      obtain ⟨p, hp, rfl⟩ := mem_image.mp hq
      obtain ⟨hp, hlt⟩ := mem_filter.mp hp
      exact mem_filter.mpr ⟨mem_product.mpr (mem_product.mp hp).symm, hlt⟩
    · intro p _
      exact (hsymm _ _).le
    · intro p _ _
      exact hw _ _
  have hsplit : (∑ p ∈ S, f p) = (∑ p ∈ D, f p)+(∑ p ∈ U, f p)+∑ p ∈ L, f p := by
    rw [← sum_filter_add_sum_filter_not S (fun p : ℕ × ℕ => p.1 = p.2)]
    change (∑ p ∈ D, f p)+∑ p ∈ S.filter _, f p = _
    have he : S.filter (fun p : ℕ × ℕ => p.1 ≠ p.2) = U ∪ L := by
      ext p
      simp only [U, L, mem_filter, mem_union]
      constructor
      · rintro ⟨hp, hne⟩
        rcases lt_or_gt_of_ne hne with h | h
        · exact Or.inr ⟨hp, h⟩
        · exact Or.inl ⟨hp, h⟩
      · rintro (⟨hp, h⟩ | ⟨hp, h⟩)
        · exact ⟨hp, h.ne'⟩
        · exact ⟨hp, h.ne⟩
    rw [he, sum_union]
    · ring
    · apply disjoint_left.mpr
      intro p hp hq
      exact (Nat.lt_asymm (mem_filter.mp hp).2 (mem_filter.mp hq).2)
  change (∑ i ∈ range M, ∑ j ∈ range M, f (i,j)) ≤ _
  rw [← sum_product]
  change (∑ p ∈ S, f p) ≤ _
  rw [hsplit]
  linarith


/-- A single bounded interval of test exponents has small average Weyl
energy over the even restricted-digit alphabet. The lower guard covers
large offsets; the upper guard places the infinite tail past the
source radix precision. -/
theorem schmidt_restricted_weyl_energy_le {r s : RadixBase} (hrs : ¬ commonBasePower r s) :
    ∃ ε C : ℝ, 0 < ε ∧ ε < 1/2 ∧ 0 ≤ C ∧
      ∀ (t H K L M P A : ℕ) (x : ℝ),
        0 < M →
        s.val^K ≤ t*r.val^H*(r.val^P-1) →
        2*t*r.val^(H+M) ≤ s.val^(K+L) →
        (∑ v : Fin L → Fin (2*A), ‖∑ i ∈ range M,
          polynomialPhase ((t : ℝ)*(r.val : ℝ)^(H+i)*
            (x+∑ j : Fin L, (v j : ℝ)/(s.val : ℝ)^(K+1+j.val)))‖^2) ≤
          (2*(A : ℝ))^L*((1+2*(P : ℝ))*(M : ℝ)+4*C*(M : ℝ)^(2-ε)) := by
  obtain ⟨ε, C, hε, hε', hC, hdec⟩ := schmidt_crossBase_decay hrs
  refine ⟨ε, C, hε, hε', hC, ?_⟩
  intro t H K L M P A x hM hstart htail
  have hs : (2 : ℝ) ≤ s.val := by exact_mod_cast s.property
  have hr : 1 < r.val := r.property
  have hr₀ : 0 < r.val := lt_trans Nat.zero_lt_one hr
  let F (i : ℕ) : ℝ := t*(r.val : ℝ)^(H+i)
  let c (j : Fin L) : ℝ := 1/(s.val : ℝ)^(K+1+j.val)
  let w (i j : ℕ) := ∏ h : Fin L, |Real.cos (Real.pi*((F i-F j)*c h))|
  have hw (i j : ℕ) : 0 ≤ w i j := prod_nonneg (fun _ _ => abs_nonneg _)
  have hw₁ (i j : ℕ) : w i j ≤ 1 :=
    prod_le_one₀ (fun _ _ => abs_nonneg _) (fun _ _ => Real.abs_cos_le_one _)
  have hsym (i j : ℕ) : w i j = w j i := by
    apply prod_congr rfl
    intro h _
    rw [show F j-F i = -(F i-F j) by ring, neg_mul, mul_neg, Real.cos_neg]
  let B (d : ℕ) : ℝ := if d < P then M else 2*C*(M : ℝ)^(1-ε)
  have hB (d : ℕ) : ∑ j ∈ range (M-d), w (j+d) j ≤ B d := by
    by_cases hd : d < P
    · rw [show B d = M from ite_eq_left hd]
      calc
        _ ≤ ∑ _ ∈ range (M-d), (1 : ℝ) := sum_le_sum (fun _ _ => hw₁ _ _)
        _ ≤ _ := by simp
    · rw [show B d = 2*C*(M : ℝ)^(1-ε) from ite_eq_right hd]
      by_cases hdM : M ≤ d
      · simp only [Nat.sub_eq_zero_of_le hdM, range_zero, sum_empty]
        positivity
      have hMd : 0 < M-d := by omega
      let l := t*r.val^H*(r.val^d-1)
      have hl : s.val^K ≤ l := hstart.trans (Nat.mul_le_mul_left _
        (Nat.sub_le_sub_right (Nat.pow_le_pow_right hr₀ (le_of_not_gt hd)) 1))
      have hfactor (j : ℕ) (hj : j ∈ range (M-d)) :
          w (j+d) j ≤ 2*schmidtCosineProduct s.val K (l*r.val^j) := by
        have heq : F (j+d)-F j = ((l*r.val^j : ℕ) : ℝ) := by
          have h₁ : 1 ≤ r.val^d := pow_pos hr₀ _
          unfold F l
          push_cast [Nat.cast_sub h₁]
          simp only [pow_add]
          ring
        have hj' : j+d < M := by have := mem_range.mp hj; omega
        have hbound : 4*(l*r.val^j) ≤ s.val^(K+1+L) := by
          have h₁ : l*r.val^j ≤ t*r.val^(H+(M-1)) := by
            calc
              _ ≤ t*r.val^H*r.val^d*r.val^j := by
                exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
              _ = t*r.val^(H+(j+d)) := by simp only [pow_add]; ring
              _ ≤ _ := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hr₀ (by omega))
          have h₂ : 2*(l*r.val^j) ≤ t*r.val^(H+M) := by
            calc
              _ ≤ r.val*(t*r.val^(H+(M-1))) := Nat.mul_le_mul r.property h₁
              _ = _ := by
                rw [show H+M = H+(M-1)+1 by omega, pow_succ]
                ring
          have h₃ : 4*(l*r.val^j) ≤ s.val^(K+L) := by
            calc
              _ = 2*(2*(l*r.val^j)) := by ring
              _ ≤ _ := (Nat.mul_le_mul_left 2 h₂).trans (by simpa only [mul_assoc] using htail)
          exact h₃.trans (Nat.pow_le_pow_right (by have := s.property; omega) (by omega))
        unfold w
        simp only [heq, c, mul_one_div]
        rw [Fin.prod_univ_eq_prod_range (fun h : ℕ =>
          |Real.cos (Real.pi*((↑(l*r.val^j : ℕ) : ℝ)/(s.val : ℝ)^(K+1+h)))|)]
        exact schmidt_cosine_prod_range_le_two_tprod hs _ (K+1) L
          (by rw [abs_of_nonneg (Nat.cast_nonneg _)]; exact_mod_cast hbound)
      calc
        _ ≤ ∑ j ∈ range (M-d), 2*schmidtCosineProduct s.val K (l*r.val^j) := sum_le_sum hfactor
        _ ≤ 2*(C*((M-d : ℕ) : ℝ)^(1-ε)) := by
          rw [← mul_sum]
          gcongr
          exact hdec (M-d) K l hMd hl
        _ ≤ _ := by
          rw [← mul_assoc]
          exact mul_le_mul_of_nonneg_left
            (Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast Nat.sub_le M d) (by linarith))
            (by positivity)
  have hsumB : (∑ d ∈ Ico 1 M, B d) ≤ (P : ℝ)*M+2*C*(M : ℝ)^(2-ε) := by
    let S := (Ico 1 M).filter (fun d => d < P)
    let T := (Ico 1 M).filter (fun d => ¬d < P)
    have hS : S.card ≤ P :=
      (card_le_card (show S ⊆ range P from fun _ hd => mem_range.mpr (mem_filter.mp hd).2)).trans_eq
        (card_range P)
    have hT : T.card ≤ M := (card_le_card (show T ⊆ range M from fun _ hd =>
      mem_range.mpr (mem_Ico.mp (mem_filter.mp hd).1).2)).trans_eq (card_range M)
    rw [← sum_filter_add_sum_filter_not (Ico 1 M) (fun d => d < P) B]
    change (∑ d ∈ S, B d)+(∑ d ∈ T, B d) ≤ _
    have heS : (∑ d ∈ S, B d) = (S.card : ℝ)*M := by
      rw [sum_congr rfl (fun d hd => ite_eq_left (mem_filter.mp hd).2)]
      simp only [sum_const, nsmul_eq_mul]
      rfl
    have heT : (∑ d ∈ T, B d) = (T.card : ℝ)*(2*C*(M : ℝ)^(1-ε)) := by
      rw [sum_congr rfl (fun d hd => ite_eq_right (mem_filter.mp hd).2)]
      simp only [sum_const, nsmul_eq_mul]
      rfl
    rw [heS, heT]
    refine (add_le_add (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hS) (Nat.cast_nonneg _))
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hT) (by positivity))).trans ?_
    have hM' : (0 : ℝ) < M := by exact_mod_cast hM
    rw [show 2-ε = 1+(1-ε) by ring, Real.rpow_add hM', Real.rpow_one]
    exact le_of_eq (by ring)
  have hkernel := (schmidt_symmetric_kernel_sum_le w hw hsym (fun i => hw₁ i i) B hB).trans
    (add_le_add_right (mul_le_mul_of_nonneg_left hsumB (by norm_num : (0 : ℝ) ≤ 2)) (M : ℝ))
  have hmean := restrictedDigit_meanSquare_le (range M) F A L c x
  simp only [c, one_div_mul_eq_div] at hmean
  refine hmean.trans ?_
  change (∑ i ∈ range M, ∑ j ∈ range M, (2*(A : ℝ))^L*w i j) ≤ _
  simp_rw [← mul_sum]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact hkernel.trans (le_of_eq (by ring))


/-- A finite budget on the normalized Weyl energies provides a common
choice of restricted digits for every test in the stage. At least half
of the digit extensions meet all of the individual bounds. -/
theorem schmidt_card_good_extensions {ι : Type*} (tests : Finset ι) (A L : ℕ)
    (W : ι → (Fin L → Fin (2*A)) → ℂ) (M : ι → ℕ) (B : ι → ℝ) {η : ℝ}
    (hη : 0 < η) (hM : ∀ i ∈ tests, 0 < M i)
    (hW : ∀ i ∈ tests, ∑ v, ‖W i v‖^2 ≤ (2*(A : ℝ))^L*B i)
    (hB : ∑ i ∈ tests, B i/(M i : ℝ)^2 ≤ η^2/2) :
    let U : Finset (Fin L → Fin (2*A)) := univ
    (U.card : ℝ)/2 ≤ ((U.filter (fun v =>
      ∀ i ∈ tests, ‖W i v‖ ≤ η*(M i : ℝ))).card : ℝ) := by
  classical
  let U : Finset (Fin L → Fin (2*A)) := univ
  let E (v : Fin L → Fin (2*A)) := ∑ i ∈ tests, ‖W i v‖^2/(M i : ℝ)^2
  have hE (v : Fin L → Fin (2*A)) : 0 ≤ E v := sum_nonneg (fun _ _ => by positivity)
  have hU : (U.card : ℝ) = (2*(A : ℝ))^L := by
    simp only [U, card_univ, Fintype.card_fun, Fintype.card_fin, Nat.cast_pow, Nat.cast_mul, Nat.cast_ofNat]
  have htotal : (∑ v ∈ U, E v) ≤ η^2*(U.card : ℝ)/2 := by
    calc
      _ = ∑ i ∈ tests, (∑ v ∈ U, ‖W i v‖^2)/(M i : ℝ)^2 := by
        unfold E
        rw [sum_comm]
        simp_rw [sum_div]
      _ ≤ ∑ i ∈ tests, (2*(A : ℝ))^L*(B i/(M i : ℝ)^2) := by
        apply sum_le_sum
        intro i hi
        rw [← mul_div_assoc]
        exact div_le_div_of_nonneg_right (hW i hi) (by positivity)
      _ ≤ _ := by
        rw [← mul_sum, hU]
        exact (mul_le_mul_of_nonneg_left hB (by positivity)).trans (le_of_eq (by ring))
  refine (card_good_of_sum_le_half U E (sq_pos_of_pos hη) (fun v _ => hE v) htotal).trans ?_
  apply Nat.cast_le.mpr
  apply card_le_card
  intro v hv
  obtain ⟨hv, he⟩ := mem_filter.mp hv
  refine mem_filter.mpr ⟨hv, ?_⟩
  intro i hi
  have hMi : (0 : ℝ) < M i := by exact_mod_cast hM i hi
  have hs : ‖W i v‖^2/(M i : ℝ)^2 ≤ η^2 :=
    (single_le_sum (fun j _ => show 0 ≤ ‖W j v‖^2/(M j : ℝ)^2 by positivity) hi).trans he
  have hs' := (div_le_iff₀ (sq_pos_of_pos hMi)).mp hs
  rw [← mul_pow] at hs'
  exact (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hη.le hMi.le)).mp hs'

end Normality
