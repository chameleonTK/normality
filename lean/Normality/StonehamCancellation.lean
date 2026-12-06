module

public import Normality.StonehamPhase
public import Normality.StonehamOrbit
public import Normality.StonehamBaseSix

@[expose] public section

namespace Normality

open Filter
open scoped Topology ComplexConjugate

private theorem stoneham_sum_rectangle {G : Type*} [AddCommMonoid G]
    (f : ℕ → G) (L T : ℕ) :
    (∑ u ∈ Finset.range (T*L), f u) =
      ∑ r ∈ Finset.range L, ∑ t ∈ Finset.range T, f (r+t*L) := by
  induction T with
  | zero => simp
  | succ T ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih]
    simp_rw [Finset.sum_range_succ]
    rw [Finset.sum_add_distrib]
    simp only [Nat.add_comm]

private theorem stoneham_bad_rows_card (L Q B C R : ℕ) (hQ : 0 < Q) (hC : 0 < C)
    (hL : L ≤ B*Q) (v : ℕ → ℕ) (hv : ∀ r, v r < Q)
    (hspace : ∀ r t, r < t → v r = v t → Q ≤ C*(t-r)) :
    ((Finset.range L).filter fun r => v r < R ∨ Q-v r < R).card ≤ C*B*(2*R) := by
  let bad := (Finset.range L).filter fun r => v r < R ∨ Q-v r < R
  let edges := Finset.range R ∪ Finset.Ico (Q-R) Q
  let f (r : ℕ) := ((C*r)/Q, v r)
  have hcard : bad.card ≤ (Finset.range (C*B) ×ˢ edges).card := by
    apply Finset.card_le_card_of_injOn f
    · intro r hr
      simp only [Finset.mem_coe, bad, Finset.mem_filter, Finset.mem_range] at hr
      simp only [Finset.mem_coe, Finset.mem_product, Finset.mem_range, f, edges,
        Finset.mem_union, Finset.mem_Ico]
      refine ⟨(Nat.div_lt_iff_lt_mul hQ).2 ?_, ?_⟩
      · rw [mul_assoc]
        exact Nat.mul_lt_mul_of_pos_left (hr.1.trans_le hL) hC
      · rcases hr.2 with h | h
        · exact Or.inl h
        · exact Or.inr ⟨by have := hv r; omega, hv r⟩
    · intro r hr t ht he
      have hd : (C*r)/Q = (C*t)/Q := congrArg Prod.fst he
      have hs : v r = v t := congrArg Prod.snd he
      have hsmall (a b : ℕ) (h : (C*a)/Q = (C*b)/Q) : C*(b-a) < Q := by
        have ha := Nat.div_add_mod (C*a) Q
        have hb := Nat.div_add_mod (C*b) Q
        have hm := Nat.mod_lt (C*b) hQ
        rw [h] at ha
        rw [Nat.mul_sub]
        omega
      rcases lt_trichotomy r t with h | h | h
      · exact False.elim ((hsmall r t hd).not_ge (hspace r t h hs))
      · exact h
      · exact False.elim ((hsmall t r hd.symm).not_ge (hspace t r h hs.symm))
  have hedges : edges.card ≤ 2*R := by
    calc
      _ ≤ (Finset.range R).card + (Finset.Ico (Q-R) Q).card := Finset.card_union_le _ _
      _ ≤ _ := by rw [Finset.card_range, Nat.card_Ico]; omega
  exact hcard.trans (by simpa only [Finset.card_product, Finset.card_range] using
    (Nat.mul_le_mul_left (C*B) hedges))

private theorem stoneham_norm_sum_range_le {z : ℕ → ℂ} (hz : ∀ n, ‖z n‖ ≤ 1) (N : ℕ) :
    ‖∑ n ∈ Finset.range N, z n‖ ≤ (N : ℝ) := by
  calc
    _ ≤ ∑ n ∈ Finset.range N, ‖z n‖ := norm_sum_le _ _
    _ ≤ ∑ _n ∈ Finset.range N, (1 : ℝ) := Finset.sum_le_sum fun n _ => hz n
    _ = _ := by simp

/-- Bound a padded collection of geometric rows by splitting residues close
to zero from those with a quantitative lower bound on the denominator. -/
private theorem stoneham_norm_rows_le {Q L B C R T : ℕ} (hQ : 0 < Q) (hC : 0 < C)
    (hR : 0 < R) (hL : L ≤ B*Q) (v : ℕ → ℕ) (hv : ∀ r, v r < Q)
    (hspace : ∀ r t, r < t → v r = v t → Q ≤ C*(t-r))
    (a : ℕ → ℂ) (ha : ∀ r, ‖a r‖ = 1) :
    ‖∑ r ∈ Finset.range L, a r *
          ∑ t ∈ Finset.range T, (fourier 1 ((v r : ℝ)/(Q : ℝ) : UnitAddCircle))^t‖ ≤
      (C*B*(2*R) : ℕ) * (T : ℝ) + (L : ℝ)*((Q : ℝ)/(2*(R : ℝ))) := by
  classical
  let bad (r : ℕ) := v r < R ∨ Q-v r < R
  let g (r : ℕ) : ℝ := ‖a r *
    ∑ t ∈ Finset.range T, (fourier 1 ((v r : ℝ)/(Q : ℝ) : UnitAddCircle))^t‖
  have hbad (r : ℕ) : g r ≤ T := by
    simp only [g, norm_mul, ha, one_mul]
    apply stoneham_norm_sum_range_le
    intro t
    rw [norm_pow, show ‖fourier 1 ((v r : ℝ)/(Q : ℝ) : UnitAddCircle)‖ = 1 from Circle.norm_coe _, one_pow]
  have hgood (r : ℕ) (hr : ¬bad r) : g r ≤ (Q : ℝ)/(2*(R : ℝ)) := by
    simp only [g, norm_mul, ha, one_mul]
    exact stoneham_norm_geometric_sum_le hQ (hv r) hR
      (Nat.le_of_not_gt fun h => hr (Or.inl h)) (Nat.le_of_not_gt fun h => hr (Or.inr h))
  have hc : (((Finset.range L).filter bad).card : ℝ) ≤ (C*B*(2*R) : ℕ) := by
    exact_mod_cast stoneham_bad_rows_card L Q B C R hQ hC hL v hv hspace
  have hd : (((Finset.range L).filter fun r => ¬bad r).card : ℝ) ≤ L := by
    exact_mod_cast (Finset.card_filter_le (Finset.range L) (fun r => ¬bad r)).trans_eq
      (Finset.card_range L)
  calc
    _ ≤ ∑ r ∈ Finset.range L, g r := norm_sum_le _ _
    _ = (∑ r ∈ (Finset.range L).filter bad, g r) +
        ∑ r ∈ (Finset.range L).filter (fun r => ¬bad r), g r :=
      (Finset.sum_filter_add_sum_filter_not (Finset.range L) bad g).symm
    _ ≤ ((Finset.range L).filter bad).card * (T : ℝ) +
        ((Finset.range L).filter (fun r => ¬bad r)).card * ((Q : ℝ)/(2*(R : ℝ))) := by
      apply add_le_add
      · simpa only [Finset.sum_const, nsmul_eq_mul] using
          (Finset.sum_le_sum (fun r _ => hbad r) :
            ∑ r ∈ (Finset.range L).filter bad, g r ≤ ∑ _r ∈ (Finset.range L).filter bad, (T : ℝ))
      · simpa only [Finset.sum_const, nsmul_eq_mul] using
          (Finset.sum_le_sum (fun r hr => hgood r (Finset.mem_filter.1 hr).2) :
            ∑ r ∈ (Finset.range L).filter (fun r => ¬bad r), g r ≤
              ∑ _r ∈ (Finset.range L).filter (fun r => ¬bad r), (Q : ℝ)/(2*(R : ℝ)))
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_right hc (by positivity))
      (mul_le_mul_of_nonneg_right hd (by positivity))

private theorem stoneham_range_cancellation_nat {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) (H : ℕ) (hH : 0 < H) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ j : ℕ in atTop, ∀ A : ℕ, A.Coprime c → ∀ J ≤ c^(j+1)-c^j,
      ‖∑ u ∈ Finset.range J, fourier (H : ℤ)
        (((b : ℝ)^u * (A : ℝ) / (c : ℝ)^j : ℝ) : UnitAddCircle)‖ ≤ ε*(c : ℝ)^j := by
  obtain ⟨d, C, s, hd, hC, hspacing⟩ := stoneham_exists_stride_residue_spacing hb hc hcop H hH
  obtain ⟨R₀, hR₀⟩ := exists_nat_gt ((d : ℝ)/ε)
  let R := R₀+1
  have hR : 0 < R := by dsimp [R]; omega
  have hRreal : 0 < (R : ℝ) := by positivity
  have hRbd : (d : ℝ)/(2*(R : ℝ)) ≤ ε/2 := by
    have h : (d : ℝ)/ε < (R : ℝ) := hR₀.trans_le (by dsimp [R]; exact_mod_cast Nat.le_succ R₀)
    apply (div_le_iff₀ (by positivity : 0 < 2*(R : ℝ))).2
    nlinarith [(div_lt_iff₀ hε).1 h]
  let B := d*c
  let M : ℝ := ((C*B*(2*R) : ℕ) : ℝ) * (c : ℝ)
  have hM : 0 ≤ M := by dsimp [M]; positivity
  have hcr : (1 : ℝ) < c := by exact_mod_cast (show 1 < c by omega)
  have hlog : Tendsto (fun j : ℕ => j/2) atTop atTop := by
    apply tendsto_atTop.2
    intro n
    filter_upwards [eventually_ge_atTop (2*n)] with j hj
    omega
  have hpow := (tendsto_pow_atTop_atTop_of_one_lt hcr).comp hlog
  filter_upwards [hlog.eventually_ge_atTop s, hpow.eventually_ge_atTop ((M+(d : ℝ))/(ε/2))]
    with j hs hlarge
  intro A hA J hJ
  let l := j/2
  let m := j-l
  let q := c^m
  let Q := c^l
  let L := d*q
  have hj : m+l = j := by dsimp [m, l]; omega
  have hlm : l ≤ m := by dsimp [m, l]; omega
  have hml : m ≤ l+1 := by dsimp [m, l]; omega
  have hqQ : q*Q = c^j := by rw [← pow_add, hj]
  have hQl : Q ≤ q := pow_le_pow_right₀ (by omega) hlm
  have hqle : q ≤ c*Q := by
    have h := pow_le_pow_right₀ (by omega : 1 ≤ c) hml
    simpa only [pow_succ'] using h
  have hqpos : 0 < q := by dsimp [q]; positivity
  have hQpos : 0 < Q := by dsimp [Q]; positivity
  have hLpos : 0 < L := mul_pos hd hqpos
  have hL : L ≤ B*Q := by dsimp [L, B]; rw [mul_assoc]; exact Nat.mul_le_mul_left d hqle
  obtain ⟨D, hD, hLift, hgap⟩ := hspacing m
  let v (r : ℕ) := (H*A*D*b^r)%Q
  have hv (r : ℕ) : v r < Q := Nat.mod_lt _ hQpos
  have hspace (r t : ℕ) (hrt : r < t) (he : v r = v t) : Q ≤ C*(t-r) :=
    hgap l A r t hs hA hrt he
  let z (u : ℕ) := fourier (H : ℤ) (((A*b^u : ℕ) / ((q*Q : ℕ) : ℝ) : ℝ) : UnitAddCircle)
  have hz (u : ℕ) : ‖z u‖ = 1 := Circle.norm_coe _
  let T := J/L
  have hTr : (T : ℝ) ≤ (c : ℝ)*(Q : ℝ) := by
    have hJ' : J ≤ (c*Q)*L := by
      calc
        _ ≤ c^(j+1) := hJ.trans (Nat.sub_le _ _)
        _ = (c*Q)*q := by rw [pow_succ, ← hqQ]; ring
        _ ≤ (c*Q)*L := Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left _ hd)
    exact_mod_cast (Nat.div_le_div_right hJ').trans_eq (Nat.mul_div_cancel _ hLpos)
  have hrect : (∑ u ∈ Finset.range (T*L), z u) =
      ∑ r ∈ Finset.range L, z r *
        ∑ t ∈ Finset.range T, (fourier 1 ((v r : ℝ)/(Q : ℝ) : UnitAddCircle))^t := by
    rw [stoneham_sum_rectangle]
    apply Finset.sum_congr rfl
    intro r hr
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro t ht
    have hdiv : Q ∣ q := Nat.pow_dvd_pow c hlm
    unfold z
    rw [stoneham_fourier_stride hqpos hQpos hdiv hLift,
      stoneham_fourier_nat_ratio _ _ _ hQpos]
    congr 4
    dsimp [v]
    ring
  have hsplit : (∑ u ∈ Finset.range J, z u) =
      (∑ u ∈ Finset.range (T*L), z u) + ∑ u ∈ Finset.range (J%L), z (T*L+u) := by
    conv_lhs => rw [← Nat.div_add_mod J L, mul_comm L (J/L)]
    exact Finset.sum_range_add z _ _
  have hLr : (L : ℝ) = (d : ℝ)*(q : ℝ) := by simp [L]
  have hrem : (J%L : ℝ) ≤ L := by exact_mod_cast (Nat.mod_lt J hLpos).le
  have hbound : ‖∑ u ∈ Finset.range J, z u‖ ≤
      M*(Q : ℝ) + (L : ℝ)*((Q : ℝ)/(2*(R : ℝ))) + (L : ℝ) := by
    rw [hsplit, hrect]
    have hrows := stoneham_norm_rows_le hQpos hC hR hL v hv hspace z hz (T := T)
    have htail := stoneham_norm_sum_range_le (fun u => (hz (T*L+u)).le) (J%L)
    refine (norm_add_le _ _).trans (add_le_add (hrows.trans ?_) (htail.trans hrem))
    apply add_le_add_right
    dsimp [M]
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hTr (by positivity)
  have hlarge' : (M+(d : ℝ))/(ε/2) ≤ (Q : ℝ) := by
    simpa only [Function.comp_apply, Q, l, Nat.cast_pow] using hlarge
  have hboth := (div_le_iff₀ (half_pos hε)).1 hlarge'
  have hqQr : (Q : ℝ) ≤ q := by exact_mod_cast hQl
  have hqQr' : (q : ℝ)*(Q : ℝ) = (c : ℝ)^j := by exact_mod_cast hqQ
  have hfirst : M*(Q : ℝ) + (d : ℝ)*(q : ℝ) ≤ ε/2*((q : ℝ)*(Q : ℝ)) := by
    have h := mul_le_mul_of_nonneg_right hboth (show 0 ≤ (q : ℝ) by positivity)
    nlinarith [mul_le_mul_of_nonneg_left hqQr hM]
  have hmid : (d : ℝ)*(q : ℝ)*((Q : ℝ)/(2*(R : ℝ))) ≤ ε/2*((q : ℝ)*(Q : ℝ)) := by
    have h := mul_le_mul_of_nonneg_right hRbd (show 0 ≤ (q : ℝ)*(Q : ℝ) by positivity)
    convert h using 1 <;> ring
  have he : ‖∑ u ∈ Finset.range J, z u‖ ≤ ε*(c : ℝ)^j := by
    rw [hLr] at hbound
    rw [← hqQr']
    linarith
  simpa only [z, hqQ, Nat.cast_pow, Nat.cast_mul, mul_comm (A : ℝ)] using he

/-- Each fixed nonzero frequency cancels uniformly over the incomplete
prefixes of the rational Stoneham ranges. -/
theorem stoneham_range_cancellation {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) (h : ℤ) (hh : h ≠ 0) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ j : ℕ in atTop, ∀ A : ℕ, A.Coprime c → ∀ J ≤ c^(j+1)-c^j,
      ‖∑ u ∈ Finset.range J, fourier h
        (((b : ℝ)^u * (A : ℝ) / (c : ℝ)^j : ℝ) : UnitAddCircle)‖ ≤ ε*(c : ℝ)^j := by
  have hhpos : 0 < h.natAbs := Nat.pos_of_ne_zero (Int.natAbs_ne_zero.2 hh)
  have hcanc := stoneham_range_cancellation_nat hb hc hcop h.natAbs hhpos ε hε
  by_cases hsign : 0 ≤ h
  · simpa only [← Int.eq_natAbs_of_nonneg hsign] using hcanc
  · rw [Int.eq_neg_natAbs_of_nonpos (le_of_not_ge hsign)]
    simpa only [fourier_neg, ← map_sum, Complex.norm_conj] using hcanc

/-- Stoneham normality in the construction base for all coprime bases. -/
theorem isNormalReal_stoneham {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c) (hcop : b.Coprime c) :
    isNormalReal b (stoneham b c) := by
  apply isNormalReal_stoneham_of_range_cancellation hb hc
  intro h hh ε hε
  filter_upwards [stoneham_range_cancellation hb hc hcop h hh ε hε,
    eventually_gt_atTop (0 : ℕ)] with j hj hj0
  exact hj (stonehamNumerator b c j) (stonehamNumerator_coprime b c j hj0)

/-- The general series specializes to the constant used in the base-six proof. -/
theorem stoneham_two_three_eq : stoneham 2 3 = stoneham23 := by
  apply tsum_congr
  intro i
  simp only [stonehamTerm, stoneham23Term, Nat.cast_ofNat, one_div]

theorem isNormalReal_stoneham23_baseTwo : isNormalReal 2 stoneham23 := by
  rw [← stoneham_two_three_eq]
  exact isNormalReal_stoneham (by decide) (by decide) (by decide)

end Normality
