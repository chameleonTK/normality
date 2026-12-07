module

public import Normality.SchmidtRadixStages
public import Normality.SchmidtStages
public import Normality.SchmidtWeylEnergy
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

namespace Normality

open Finset Filter Asymptotics
open scoped Topology

/-- Radix precision at the common dyadic endpoint of stage `n`. -/
def schmidtStagePrecision (b n : ℕ) : ℕ :=
  Nat.clog b (2^(n^2))

/-- Each rounded precision is within one place of the quadratic real
scale. The coefficient depends on the fixed radix. -/
theorem schmidt_stagePrecision_bounds {b : ℕ} (hb : 2 ≤ b) (n : ℕ) :
    ((n : ℝ)^2 * (Real.log 2/Real.log b) ≤ schmidtStagePrecision b n) ∧
      ((schmidtStagePrecision b n : ℝ) ≤ (n : ℝ)^2 * (Real.log 2/Real.log b)+1) := by
  obtain ⟨h₁, h₂⟩ := schmidt_clog_power_bounds hb (show 0 < 2^(n^2) by positivity)
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  have h₁' : (2 : ℝ)^(n^2) ≤ (b : ℝ)^(schmidtStagePrecision b n) := by exact_mod_cast h₁
  have h₂' : (b : ℝ)^(schmidtStagePrecision b n) ≤ (b : ℝ)*2^(n^2) := by exact_mod_cast h₂
  have hlog := Real.log_pos hbR
  have hA := Real.log_le_log (by positivity) h₁'
  have hB := Real.log_le_log (by positivity) h₂'
  rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow] at hB
  rw [Real.log_pow, Real.log_pow] at hA
  push_cast at hA hB
  constructor
  · rw [← mul_div_assoc, div_le_iff₀ hlog]
    exact hA
  · rw [← sub_le_iff_le_add, ← mul_div_assoc, le_div_iff₀ hlog]
    linarith

theorem schmidt_stagePrecision_monotone {b : ℕ} (hb : 2 ≤ b) :
    Monotone (schmidtStagePrecision b) := by
  intro n m hnm
  apply Nat.clog_le_of_le_pow
  exact (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.pow_le_pow_left hnm _)).trans
    (Nat.le_pow_clog hb _)

theorem schmidt_stagePrecision_tendsto {b : ℕ} (hb : 2 ≤ b) :
    Tendsto (schmidtStagePrecision b) atTop atTop := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  have hc : 0 < Real.log 2/Real.log b := div_pos (Real.log_pos (by norm_num)) (Real.log_pos hbR)
  apply tendsto_atTop.mpr
  intro N
  have ht := ((tendsto_pow_atTop (α := ℝ) (by decide : (2 : ℕ) ≠ 0)).comp
    (tendsto_natCast_atTop_atTop (R := ℝ))).atTop_mul_const hc
  filter_upwards [ht.eventually_ge_atTop (N : ℝ)] with n hn
  exact_mod_cast hn.trans (schmidt_stagePrecision_bounds hb n).1

/-- The stage lengths tend to infinity even after any fixed trim. -/
theorem schmidt_stageLength_tendsto {b : ℕ} (hb : 2 ≤ b) (G : ℕ) :
    Tendsto (fun n => schmidtStagePrecision b (n+1)-schmidtStagePrecision b n-G) atTop atTop := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  let c := Real.log 2/Real.log b
  have hc : 0 < c := div_pos (Real.log_pos (by norm_num)) (Real.log_pos hbR)
  apply tendsto_atTop.mpr
  intro N
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).atTop_mul_const (show 0 < 2*c by positivity)
  filter_upwards [ht.eventually_ge_atTop ((N : ℝ)+(G : ℝ)+1)] with n hn
  have h₁ := (schmidt_stagePrecision_bounds hb n).2
  have h₂ := (schmidt_stagePrecision_bounds hb (n+1)).1
  push_cast at h₂
  have hle : N+G+schmidtStagePrecision b n ≤ schmidtStagePrecision b (n+1) := by
    exact_mod_cast (show (N : ℝ)+(G : ℝ)+(schmidtStagePrecision b n : ℝ) ≤
      schmidtStagePrecision b (n+1) by dsimp [c] at hn; nlinarith)
  omega



/-- No one rounded quadratic stage occupies a positive fraction of the
prefix preceding it. -/
theorem schmidt_stagePrecision_gap {b : ℕ} (hb : 2 ≤ b) :
    (fun n => ((schmidtStagePrecision b (n+1)-schmidtStagePrecision b n : ℕ) : ℝ))
      =o[atTop] fun n => (schmidtStagePrecision b n : ℝ) := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  let c := Real.log 2/Real.log b
  have hc : 0 < c := div_pos (Real.log_pos (by norm_num)) (Real.log_pos hbR)
  apply isLittleO_iff.mpr
  intro ε hε
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).atTop_mul_const (show 0 < ε*c by positivity)
  filter_upwards [eventually_ge_atTop (1 : ℕ), ht.eventually_ge_atTop (3*c+1)] with n hn hn'
  have hn₁ : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hn₀ : (0 : ℝ) ≤ n := by positivity
  have h₁ : (n : ℝ)^2*c ≤ schmidtStagePrecision b n := (schmidt_stagePrecision_bounds hb n).1
  have h₂ : (schmidtStagePrecision b (n+1) : ℝ) ≤ ((n+1 : ℕ) : ℝ)^2*c+1 :=
    (schmidt_stagePrecision_bounds hb (n+1)).2
  have hd := schmidt_stagePrecision_monotone hb (Nat.le_succ n)
  have hgap : ((schmidtStagePrecision b (n+1)-schmidtStagePrecision b n : ℕ) : ℝ)
      ≤ (3*c+1)*(n : ℝ) := by
    rw [Nat.cast_sub hd]
    push_cast at h₂
    nlinarith [mul_le_mul_of_nonneg_right hn₁ hc.le]
  rw [Real.norm_of_nonneg (Nat.cast_nonneg _), Real.norm_of_nonneg (Nat.cast_nonneg _)]
  exact hgap.trans ((show (3*c+1)*(n : ℝ) ≤ ε*((n : ℝ)^2*c) by
    nlinarith [mul_le_mul_of_nonneg_right hn' hn₀]).trans (mul_le_mul_of_nonneg_left h₁ hε.le))

/-- For any fixed finite set of independent-base tests, every sufficiently
late stage admits restricted digits meeting all the Weyl tests with a
specified relative error. Starting precision can include fixed padding
to change source radices. -/
theorem schmidt_choose_stage {ι : Type*} (tests : Finset ι) (r : ι → RadixBase) (t : ι → ℕ)
    (s : RadixBase) (hs : 3 ≤ s.val)
    (hind : ∀ i ∈ tests, ¬ commonBasePower (r i) s) (ht : ∀ i ∈ tests, 0 < t i)
    {B : ℕ} (hB : 0 < B) {η : ℝ} (hη : 0 < η) :
    ∃ G : ι → ℕ, ∀ᶠ n : ℕ in atTop, ∀ K : ℕ,
      K < schmidtStagePrecision s.val (n+1) → K ≤ Nat.clog s.val (B*2^(n^2)) →
      ∀ x : ℝ, ∃ v : Fin (schmidtStagePrecision s.val (n+1)-K) → Fin (2*((s.val-1)/2)),
        ∀ i ∈ tests,
          let H := schmidtStagePrecision (r i).val n
          let M := schmidtStagePrecision (r i).val (n+1)-H-G i
          ‖∑ j ∈ range M, polynomialPhase ((t i : ℝ)*((r i).val : ℝ)^(H+j)*
            (x+∑ d : Fin (schmidtStagePrecision s.val (n+1)-K),
              (v d : ℝ)/(s.val : ℝ)^(K+1+d.val)))‖ ≤ η*(M : ℝ) := by
  classical
  let A := (s.val-1)/2
  have hA : 0 < A := by dsimp [A]; omega
  let P := s.val*B+1
  let G (i : ι) := 2*t i*(r i).val
  choose ε C hε hεhi hC henergy using fun i : tests =>
    schmidt_restricted_weyl_energy_le (hind i i.property)
  let D (i : ι) (n : ℕ) := schmidtStagePrecision (r i).val (n+1)-
    schmidtStagePrecision (r i).val n-G i
  let E (i : ι) (n : ℕ) := if hi : i ∈ tests then
    (1+2*(P : ℝ))*(D i n : ℝ)+4*C ⟨i, hi⟩*(D i n : ℝ)^(2-ε ⟨i, hi⟩) else 0
  have hDt (i : ι) : Tendsto (D i) atTop atTop :=
    schmidt_stageLength_tendsto (r i).property (G i)
  have hsum : ∀ᶠ n : ℕ in atTop, ∑ i ∈ tests, E i n/(D i n : ℝ)^2 ≤ η^2/2 := by
    have htend (i : ι) (hi : i ∈ tests) :
        Tendsto (fun n => E i n/(D i n : ℝ)^2) atTop (𝓝 0) := by
      let d : ℕ → ℝ := fun n => D i n
      have hd := (tendsto_natCast_atTop_atTop (R := ℝ)).comp (hDt i)
      have h₁ : Tendsto (fun n => (1+2*(P : ℝ))/d n) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop hd
      have h₂ : Tendsto (fun n => 4*C ⟨i, hi⟩*(d n)^(-ε ⟨i, hi⟩)) atTop (𝓝 0) := by
        simpa only [mul_zero, Function.comp_def, d] using
          ((tendsto_rpow_neg_atTop (hε ⟨i, hi⟩)).comp hd).const_mul (4*C ⟨i, hi⟩)
      rw [← zero_add (0 : ℝ)]
      refine (h₁.add h₂).congr' ?_
      filter_upwards [hd.eventually_gt_atTop (0 : ℝ)] with n hn
      have hn' : 0 < d n := hn
      change (1+2*(P : ℝ))/d n+4*C ⟨i, hi⟩*(d n)^(-ε ⟨i, hi⟩) = _
      rw [show E i n = (1+2*(P : ℝ))*d n+4*C ⟨i, hi⟩*(d n)^(2-ε ⟨i, hi⟩) by
        unfold E; rw [dite_eq_left hi]]
      change _ = ((1+2*(P : ℝ))*d n+4*C ⟨i, hi⟩*(d n)^(2-ε ⟨i, hi⟩))/(d n)^2
      have hpow : (d n)^(2-ε ⟨i, hi⟩)/(d n)^2 = (d n)^(-ε ⟨i, hi⟩) := by
        rw [← Real.rpow_natCast, ← Real.rpow_sub hn']
        congr 1
        push_cast
        ring
      rw [add_div ((1+2*(P : ℝ))*d n), mul_div_assoc (4*C ⟨i, hi⟩), hpow]
      congr 1
      field_simp
    have htend' : Tendsto (fun n => ∑ i ∈ tests, E i n/(D i n : ℝ)^2) atTop (𝓝 0) := by
      simpa only [sum_const_zero] using tendsto_finsetSum tests htend
    exact (tendsto_order.mp htend').2 _ (by positivity) |>.mono (fun _ h => h.le)
  refine ⟨G, ?_⟩
  have hpos : ∀ᶠ n : ℕ in atTop, ∀ i ∈ tests, 0 < D i n :=
    (eventually_all_finset tests).mpr (fun i _ => (hDt i).eventually_gt_atTop 0)
  filter_upwards [hsum, hpos] with n hn hnpos
  intro K hK hKupper x
  let L := schmidtStagePrecision s.val (n+1)-K
  have hKL : K+L = schmidtStagePrecision s.val (n+1) := by dsimp [L]; omega
  let W (i : ι) (v : Fin L → Fin (2*A)) :=
    ∑ j ∈ range (D i n), polynomialPhase ((t i : ℝ)*
      ((r i).val : ℝ)^(schmidtStagePrecision (r i).val n+j)*
      (x+∑ d : Fin L, (v d : ℝ)/(s.val : ℝ)^(K+1+d.val)))
  have hW (i : ι) (hi : i ∈ tests) : ∑ v, ‖W i v‖^2 ≤ (2*(A : ℝ))^L*E i n := by
    let H := schmidtStagePrecision (r i).val n
    let J := schmidtStagePrecision (r i).val (n+1)
    have hr : 1 < (r i).val := (r i).property
    have htime₀ : 0 < 2^(n^2) := by positivity
    have htime₁ : 0 < 2^((n+1)^2) := by positivity
    have hstart : s.val^K ≤ t i*(r i).val^H*((r i).val^P-1) := by
      have hp : s.val*B ≤ (r i).val^P-1 := by
        have h := Nat.lt_pow_self (n := P) hr
        change P-1 ≤ _
        omega
      calc
        _ ≤ s.val^(Nat.clog s.val (B*2^(n^2))) := Nat.pow_le_pow_right (by have := s.property; omega) hKupper
        _ ≤ s.val*(B*2^(n^2)) := (schmidt_clog_power_bounds s.property (mul_pos hB htime₀)).2
        _ = 2^(n^2)*(s.val*B) := by ring
        _ ≤ (r i).val^H*((r i).val^P-1) :=
          Nat.mul_le_mul (schmidt_clog_power_bounds (r i).property htime₀).1 hp
        _ ≤ _ := by
          have ht' : 1 ≤ t i := ht i hi
          simpa only [one_mul, mul_assoc] using Nat.mul_le_mul_right
            ((r i).val^H*((r i).val^P-1)) ht'
    have htail : 2*t i*(r i).val^(H+D i n) ≤ s.val^(K+L) := by
      have hJ : H+D i n+G i = J := by
        have hp := hnpos i hi
        dsimp [D, H, J] at *
        omega
      have hG : 2*t i*(r i).val ≤ (r i).val^(G i) := (Nat.lt_pow_self hr).le
      have hh : (2*t i*(r i).val^(H+D i n))*(r i).val ≤ (r i).val^J := by
        rw [← hJ, pow_add]
        calc
          _ = (r i).val^(H+D i n)*(2*t i*(r i).val) := by ring
          _ ≤ _ := by simpa only [pow_add] using Nat.mul_le_mul_left ((r i).val^(H+D i n)) hG
      have hJbound := (schmidt_clog_power_bounds (r i).property htime₁).2
      change (r i).val^J ≤ (r i).val*2^((n+1)^2) at hJbound
      rw [hKL]
      exact (Nat.le_of_mul_le_mul_right
        (hh.trans (by rw [mul_comm]; exact hJbound)) (show 0 < (r i).val by omega)).trans
        (schmidt_clog_power_bounds s.property htime₁).1
    rw [show E i n = _ by unfold E; rw [dite_eq_left hi]]
    exact henergy ⟨i, hi⟩ (t i) H K L (D i n) P A x (hnpos i hi) hstart htail
  have hc := schmidt_card_good_extensions tests A L W (fun i => D i n) (fun i => E i n)
    hη hnpos hW hn
  have hposU : (0 : ℝ) < (univ : Finset (Fin L → Fin (2*A))).card := by
    have : NeZero (2*A) := ⟨by omega⟩
    exact_mod_cast (Fintype.card_pos (α := Fin L → Fin (2*A)))
  have hcard : 0 < ((univ : Finset (Fin L → Fin (2*A))).filter
      (fun v => ∀ i ∈ tests, ‖W i v‖ ≤ η*(D i n : ℝ))).card := by
    exact_mod_cast (lt_of_lt_of_le (half_pos hposU) hc)
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hcard
  exact ⟨v, (mem_filter.mp hv).2⟩


/-- A fixed amount of padding to a starting grid still leaves positions
for the restricted digits in every sufficiently late stage. -/
theorem schmidt_stagePrecision_padding {b B : ℕ} (hb : 2 ≤ b) (hB : 0 < B) :
    ∀ᶠ n : ℕ in atTop,
      Nat.clog b (B*2^(n^2)) < schmidtStagePrecision b (n+1) := by
  filter_upwards [eventually_ge_atTop (b*B)] with n hn
  have h₁ : b*B < 2^(2*n+1) :=
    (show b*B ≤ 2*n+1 by omega).trans_lt (Nat.lt_pow_self (by decide))
  have h₂ : b^(Nat.clog b (B*2^(n^2))) ≤ (b*B)*2^(n^2) := by
    simpa only [mul_assoc] using (schmidt_clog_power_bounds hb (by positivity : 0 < B*2^(n^2))).2
  have h₃ : (b*B)*2^(n^2) < 2^((n+1)^2) := by
    rw [show (n+1)^2 = (2*n+1)+n^2 by ring, pow_add]
    exact Nat.mul_lt_mul_of_pos_right h₁ (by positivity)
  exact (Nat.pow_lt_pow_iff_right hb).mp (h₂.trans_lt (h₃.trans_le (Nat.le_pow_clog hb _)))

/-- A finite stage estimate at a selected endpoint applies to the full
target interval and to every real in its closed radix cell. -/
theorem schmidt_stage_cancel_of_trimmed {b s t n G : ℕ} (hb : 2 ≤ b) (hs : 2 ≤ s)
    {η x y : ℝ} (hη : 0 ≤ η)
    (hxy : |x-y| ≤ 1/(s : ℝ)^(schmidtStagePrecision s (n+1)))
    (henergy : let H := schmidtStagePrecision b n
      let M := schmidtStagePrecision b (n+1)-H-G
      ‖∑ j ∈ range M, polynomialPhase ((t : ℝ)*(b : ℝ)^(H+j)*y)‖ ≤ η*(M : ℝ)) :
    ‖∑ j ∈ Ico (schmidtStagePrecision b n) (schmidtStagePrecision b (n+1)),
      polynomialPhase ((t : ℝ)*(b : ℝ)^j*x)‖ ≤
      η*((schmidtStagePrecision b (n+1)-schmidtStagePrecision b n : ℕ) : ℝ)+
        G+2*Real.pi*(t : ℝ)*b := by
  let H := schmidtStagePrecision b n
  let J := schmidtStagePrecision b (n+1)
  let M := J-H-G
  let z (x : ℝ) (j : ℕ) := polynomialPhase ((t : ℝ)*(b : ℝ)^j*x)
  have hHJ : H ≤ J := schmidt_stagePrecision_monotone hb (Nat.le_succ n)
  have hcut : H+M ≤ J := by dsimp [M]; omega
  have hG : J-(H+M) ≤ G := by dsimp [M]; omega
  have hpower : (b : ℝ)^(H+M) ≤ (b : ℝ)*(s : ℝ)^(schmidtStagePrecision s (n+1)) := by
    have h := Nat.pow_le_pow_right (by omega : 0 < b) hcut
    have h' := (schmidt_clog_power_bounds hb (by positivity : 0 < 2^((n+1)^2))).2
    have h'' := (schmidt_clog_power_bounds hs (by positivity : 0 < 2^((n+1)^2))).1
    exact_mod_cast h.trans (h'.trans (Nat.mul_le_mul_left _ h''))
  have hfact : (b : ℝ)^(H+M)*|x-y| ≤ (b : ℝ) := by
    refine (mul_le_mul hpower hxy (abs_nonneg _) (by positivity)).trans ?_
    field_simp
    rfl
  have htrans : ‖(∑ j ∈ range M, z x (H+j)) - (∑ j ∈ range M, z y (H+j))‖ ≤
      2*Real.pi*(t : ℝ)*b := by
    refine (schmidt_stage_phase_transport_le hb (t : ℝ) x y H M).trans ?_
    rw [abs_of_nonneg (Nat.cast_nonneg _), mul_assoc (2*Real.pi*(t : ℝ))]
    exact mul_le_mul_of_nonneg_left hfact (by positivity)
  have hhead : ‖∑ j ∈ Ico H (H+M), z x j‖ ≤ η*(M : ℝ)+2*Real.pi*(t : ℝ)*b := by
    rw [sum_Ico_eq_sum_range]
    simp only [Nat.add_sub_cancel_left]
    have h := norm_add_le (∑ j ∈ range M, z x (H+j) - ∑ j ∈ range M, z y (H+j))
      (∑ j ∈ range M, z y (H+j))
    rw [sub_add_cancel] at h
    exact h.trans (by simpa only [add_comm] using add_le_add htrans henergy)
  have hrest : ‖∑ j ∈ Ico (H+M) J, z x j‖ ≤ (G : ℝ) := by
    refine (norm_sum_le_of_le _ (fun j _ => (norm_polynomialPhase ((t : ℝ)*(b : ℝ)^j*x)).le)).trans ?_
    simpa using (show ((J-(H+M) : ℕ) : ℝ) ≤ (G : ℝ) by exact_mod_cast hG)
  change ‖∑ j ∈ Ico H J, z x j‖ ≤ _
  rw [← sum_Ico_consecutive _ (show H ≤ H+M by omega) hcut]
  refine (norm_add_le _ _).trans ((add_le_add hhead hrest).trans ?_)
  have hm : (M : ℝ) ≤ ((J-H : ℕ) : ℝ) := by exact_mod_cast Nat.sub_le (J-H) G
  linarith [mul_le_mul_of_nonneg_left hm hη]

end Normality
