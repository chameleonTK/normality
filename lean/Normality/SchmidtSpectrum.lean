module

public import Normality.SchmidtStageSelection
public import Normality.SchmidtNestedCells
public import Normality.SchmidtSchedule

@[expose] public section

namespace Normality

open Finset Filter Asymptotics
open scoped Topology

private noncomputable def stageSum (b t n : ℕ) (x : ℝ) : ℂ :=
  ∑ j ∈ Ico (schmidtStagePrecision b n) (schmidtStagePrecision b (n+1)),
    polynomialPhase ((t : ℝ)*(b : ℝ)^j*x)

private def stageLength (b n : ℕ) : ℕ :=
  schmidtStagePrecision b (n+1)-schmidtStagePrecision b n

private noncomputable def stageDigit (b : RadixBase) (x : ℝ) (j : ℕ) : ℕ :=
  let : NeZero b.val := ⟨(lt_trans Nat.zero_lt_one b.property).ne'⟩
  (radixDigits b.val x j).val

private theorem stage_cell_step {ι : Type*} (tests : Finset ι) (r : ι → RadixBase) (t : ι → ℕ)
    (s : RadixBase) (hs : 3 ≤ s.val)
    (hind : ∀ i ∈ tests, ¬ commonBasePower (r i) s) (ht : ∀ i ∈ tests, 0 < t i)
    {B : ℕ} (hB : 0 < B) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, ∀ p : SchmidtCell,
      p.precision = schmidtStagePrecision p.base.val n → 3*p.base.val ≤ B →
      ∃ q : SchmidtCell, q.base = s ∧ q.precision = schmidtStagePrecision s.val (n+1) ∧
        p.left ≤ q.left ∧ q.right < p.right ∧
        (∀ i ∈ tests, ∀ x ∈ q.interval, ‖stageSum (r i).val (t i) n x‖ ≤
          2*η*(stageLength (r i).val n : ℝ)) ∧
        (p.base = s → ∀ x ∈ q.interval, ∀ j,
          schmidtStagePrecision s.val n ≤ j → j < schmidtStagePrecision s.val (n+1) →
          stageDigit s x j+1 < s.val) := by
  classical
  let : NeZero s.val := ⟨by omega⟩
  obtain ⟨G, hselect⟩ := schmidt_choose_stage tests r t s hs hind ht hB hη
  have htrim : ∀ᶠ n : ℕ in atTop, ∀ i ∈ tests,
      (G i : ℝ)+2*Real.pi*(t i : ℝ)*(r i).val ≤ η*(stageLength (r i).val n : ℝ) := by
    apply (eventually_all_finset tests).mpr
    intro i _
    have h := (tendsto_natCast_atTop_atTop (R := ℝ)).comp
      (schmidt_stageLength_tendsto (r i).property 0)
    simpa only [Nat.sub_zero, Function.comp_def, stageLength] using
      (h.const_mul_atTop hη).eventually_ge_atTop ((G i : ℝ)+2*Real.pi*(t i : ℝ)*(r i).val)
  filter_upwards [hselect, htrim, schmidt_stagePrecision_padding s.property hB] with n hn hntrim hnK
  intro p hp hbound
  let J := schmidtStagePrecision s.val (n+1)
  let K := if p.base = s then schmidtStagePrecision s.val n else Nat.clog s.val (B*2^(n^2))
  have hK₁ : K ≤ Nat.clog s.val (B*2^(n^2)) := by
    unfold K
    split_ifs
    · exact Nat.clog_le_of_le_pow ((show 2^(n^2) ≤ B*2^(n^2) by
        simpa using Nat.mul_le_mul_right (2^(n^2)) hB).trans (Nat.le_pow_clog s.property _))
    · exact le_rfl
  have hK₂ : K < J := hK₁.trans_lt hnK
  obtain ⟨a, hleft, hright⟩ : ∃ a : ℤ, p.left ≤ (SchmidtCell.mk s K a).left ∧
      (SchmidtCell.mk s K a).right ≤ p.right := by
    by_cases h : p.base = s
    · have hK : K = schmidtStagePrecision s.val n := ite_eq_left h
      have hp' : p.precision = K := by rw [hp, h, hK]
      have he : SchmidtCell.mk s K p.numerator = p := by
        cases p
        simp only [SchmidtCell.mk.injEq]
        exact ⟨h.symm, hp'.symm, True.intro⟩
      exact ⟨p.numerator, by rw [he], by rw [he]⟩
    · have hD : (3 : ℝ)*(p.base.val : ℝ)^p.precision ≤ (s.val : ℝ)^K := by
        have hK : K = Nat.clog s.val (B*2^(n^2)) := ite_eq_right h
        rw [hp, hK]
        exact_mod_cast ((Nat.mul_le_mul_left 3
          ((schmidt_clog_power_bounds p.base.property (by positivity : 0 < 2^(n^2))).2)).trans
          ((show 3*(p.base.val*2^(n^2)) ≤ B*2^(n^2) by
            rw [← mul_assoc]; exact Nat.mul_le_mul_right _ hbound).trans (Nat.le_pow_clog s.property _)))
      have hpD : 0 < (p.base.val : ℝ)^p.precision := by
        have hp₀ : 0 < p.base.val := lt_trans Nat.zero_lt_one p.base.property
        exact pow_pos (by exact_mod_cast hp₀) _
      have hratio : 3 ≤ (p.right-p.left)*(s.val : ℝ)^K := by
        rw [p.right_sub_left, one_div_mul_eq_div, le_div_iff₀ hpD]
        exact hD
      obtain ⟨a, ha, ha'⟩ := p.exists_strict_inside s K ((by norm_num : (2 : ℝ) < 3).trans_le hratio)
      exact ⟨a, ha.le, ha'.le⟩
  let c : SchmidtCell := ⟨s, K, a⟩
  obtain ⟨v,hv⟩ := hn K hK₂ hK₁ c.left
  let w (j : Fin (J-K)) : Fin s.val := ⟨(v j).val, by
    have h := (v j).isLt
    omega⟩
  let q := c.child w
  have hq : q.precision = J := by change K+(J-K) = J; omega
  have hw (j : Fin (J-K)) : (w j).val+1 < s.val := by
    change (v j).val+1 < s.val
    have h := (v j).isLt
    omega
  refine ⟨q, rfl, hq, hleft.trans (c.left_le_child_left w),
    (c.child_right_lt_right (by omega : 0 < J-K) w hw).trans_le hright, ?_, ?_⟩
  · intro i hi x hx
    have hxy : |x-q.left| ≤ 1/(s.val : ℝ)^J := by
      change _ ≤ 1/(q.base.val : ℝ)^J
      rw [abs_of_nonneg (sub_nonneg.mpr hx.1), ← hq, ← q.right_sub_left]
      exact sub_le_sub_right hx.2.le _
    have hvalue : q.left = c.left+∑ j : Fin (J-K), (v j : ℝ)/(s.val : ℝ)^(K+1+j.val) := by
      rw [c.child_left, schmidt_radix_word_extension_eq (K := K) w]
    have he := hv i hi
    rw [← hvalue] at he
    have hh := schmidt_stage_cancel_of_trimmed (r i).property s.property hη.le
      (t := t i) (G := G i) hxy he
    change ‖stageSum (r i).val (t i) n x‖ ≤ _
    exact hh.trans (by dsimp [stageLength] at *; linarith [hntrim i hi])
  · intro h x hx j hj hj'
    have hK : K = schmidtStagePrecision s.val n := ite_eq_left h
    let d : Fin s.val := ⟨s.val-1, by omega⟩
    have hd (i : Fin (J-K)) : w i ≠ d := by
      intro h
      have := hw i
      rw [h] at this
      change s.val-1+1 < s.val at this
      omega
    have hnot := c.child_omits w d hd hx (show K ≤ j by rwa [hK])
      (show j < K+(J-K) by omega)
    change (radixDigits s.val x j).val+1 < s.val
    have hfin := (radixDigits s.val x j).isLt
    by_contra! hle
    apply hnot
    apply Fin.ext
    change (radixDigits s.val x j).val = s.val-1
    omega


private theorem exists_staged_real {ι : Type*} (tests : ℕ → Finset ι) (r : ι → RadixBase)
    (t : ι → ℕ) (s : ℕ → RadixBase) (hs : ∀ m, 3 ≤ (s m).val)
    (hind : ∀ m i, i ∈ tests m → ¬ commonBasePower (r i) (s m))
    (ht : ∀ m i, i ∈ tests m → 0 < t i) :
    ∃ (L : ℕ → ℕ) (hL : StrictMono L) (x : ℝ),
      (∀ m, 2*L m ≤ L (m+1)) ∧
      (∀ᶠ n : ℕ in atTop, ∀ i ∈ tests (schmidtRunIndex L hL n),
        ‖stageSum (r i).val (t i) n x‖ ≤
          (2/((schmidtRunIndex L hL n : ℝ)+1))*(stageLength (r i).val n : ℝ)) ∧
      (∀ m n, L m < n → n < L (m+1) → ∀ j,
        schmidtStagePrecision (s m).val n ≤ j → j < schmidtStagePrecision (s m).val (n+1) →
        stageDigit (s m) x j+1 < (s m).val) := by
  classical
  let B (m : ℕ) := 3*max (s (m-1)).val (s m).val
  have hB (m : ℕ) : 0 < B m :=
    Nat.mul_pos (by decide) (lt_of_lt_of_le (lt_trans Nat.zero_lt_one (s m).property) (le_max_right _ _))
  have hstep m := stage_cell_step (tests m) r t (s m) (hs m) (hind m) (ht m) (hB m)
    (η := 1/((m : ℝ)+1)) (by positivity)
  choose T hT using fun m => eventually_atTop.mp (hstep m)
  let L := schmidtRunStart T
  let hL := schmidtRunStart_strictMono T
  let run := schmidtRunIndex L hL
  let src (n : ℕ) := s (run n)
  let prev (n : ℕ) := src (n-1)
  have hprev (n : ℕ) (hn : L 0 ≤ n) : run (n-1) = run n-1 ∨ run (n-1) = run n := by
    let m := run n
    change run (n-1) = m-1 ∨ run (n-1) = m
    have hum : n < L (m+1) := schmidtRunIndex_lt_next_start hL n
    have hlm : L m ≤ n := schmidtRunIndex_start_le hL hn
    by_cases h : L m < n
    · right
      exact schmidtRunIndex_eq_of_bounds hL (by omega : L m ≤ n-1) ((Nat.sub_le _ _).trans_lt hum)
    · have he : n = L m := by omega
      by_cases hm : m = 0
      · have hh : run (n-1) ≤ 0 :=
          Nat.find_min' (schmidt_exists_next_run_start hL (n-1))
            (show n-1 < L (0+1) by rw [← hm]; exact (Nat.sub_le _ _).trans_lt hum)
        exact Or.inr (hh.antisymm (Nat.zero_le _) |>.trans hm.symm)
      · have hm' : m-1+1 = m := by omega
        have hp : 0 < L m := schmidtRunStart_pos T m
        left
        apply schmidtRunIndex_eq_of_bounds hL
        · change L (m-1) ≤ n-1
          have hlt : L (m-1) < L m := hL (by omega)
          omega
        · change n-1 < L (m-1+1)
          rw [hm', ← he]
          omega
  let State (n : ℕ) := {p : SchmidtCell // p.base = prev n ∧
    p.precision = schmidtStagePrecision p.base.val n}
  let Step (n : ℕ) (p : State n) (q : State (n+1)) : Prop :=
    p.val.left ≤ q.val.left ∧ q.val.right < p.val.right ∧
    (∀ i ∈ tests (run n), ∀ x ∈ q.val.interval,
      ‖stageSum (r i).val (t i) n x‖ ≤
        2*(1/((run n : ℝ)+1))*(stageLength (r i).val n : ℝ)) ∧
    (prev n = src n → ∀ x ∈ q.val.interval, ∀ j,
      schmidtStagePrecision (src n).val n ≤ j → j < schmidtStagePrecision (src n).val (n+1) →
      stageDigit (src n) x j+1 < (src n).val)
  have hnext (n : ℕ) (hn : L 0 ≤ n) (p : State n) : ∃ q : State (n+1), Step n p q := by
    have hbound : 3*p.val.base.val ≤ B (run n) := by
      rw [p.property.1]
      unfold prev src B
      rcases hprev n hn with he | he
      · rw [he]
        exact Nat.mul_le_mul_left _ (le_max_left _ _)
      · rw [he]
        exact Nat.mul_le_mul_left _ (le_max_right _ _)
    obtain ⟨q, hqs, hqp, hleft, hright, hsmall, hdigit⟩ := hT (run n) n
      (schmidtRunIndex_threshold_le T hn) p.val p.property.2 hbound
    have hqstate : q.base = prev (n+1) ∧ q.precision = schmidtStagePrecision q.base.val (n+1) :=
      ⟨by simpa only [prev, Nat.add_sub_cancel] using hqs, by rw [hqs]; exact hqp⟩
    refine ⟨⟨q, hqstate⟩, hleft, hright, hsmall, ?_⟩
    intro he
    exact hdigit (p.property.1.trans he)
  let seq : (k : ℕ) → State (L 0+k) :=
    fun k => Nat.rec (motive := fun k => State (L 0+k))
      ⟨⟨prev (L 0), schmidtStagePrecision (prev (L 0)).val (L 0), 0⟩, rfl, rfl⟩
      (fun k p => (hnext (L 0+k) (Nat.le_add_right _ _) p).choose) k
  have hseq k : Step (L 0+k) (seq k) (seq (k+1)) :=
    (hnext (L 0+k) (Nat.le_add_right _ _) (seq k)).choose_spec
  obtain ⟨x, hx⟩ := SchmidtCell.exists_mem_interval_of_nested (fun k => (seq k).val)
    (fun k => (hseq k).1) (fun k => (hseq k).2.1)
  refine ⟨L, hL, x, schmidtRunStart_double_le T, ?_, ?_⟩
  · filter_upwards [eventually_ge_atTop (L 0)] with n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    intro i hi
    simpa only [mul_one_div] using (hseq k).2.2.1 i hi x (hx (k+1))
  · intro m n hmn hnm j hj hj'
    have hn : L 0 ≤ n := ((hL.monotone (Nat.zero_le m)).trans hmn.le)
    have hsrc : src n = s m := congrArg s (schmidtRunIndex_eq_of_bounds hL hmn.le hnm)
    have hprev' : prev n = s m := congrArg s (schmidtRunIndex_eq_of_bounds hL
      (by omega : L m ≤ n-1) (by omega : n-1 < L (m+1)))
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    simpa only [hsrc] using (hseq k).2.2.2 (hprev'.trans hsrc.symm) x (hx (k+1)) j
      (by rwa [hsrc]) (by rwa [hsrc])


private theorem not_normal_of_omitting_runs {L : ℕ → ℕ} (hL : StrictMono L)
    (hdouble : ∀ m, 2*L m ≤ L (m+1)) (s : ℕ → RadixBase) (x : ℝ)
    (homit : ∀ m n, L m < n → n < L (m+1) → ∀ j,
      schmidtStagePrecision (s m).val n ≤ j → j < schmidtStagePrecision (s m).val (n+1) →
      stageDigit (s m) x j+1 < (s m).val)
    (b : RadixBase) {σ : ℕ → ℕ} (hσ : Tendsto σ atTop atTop) (hbase : ∀ k, s (σ k) = b) :
    ¬ isNormalReal b.val x := by
  have hb : 2 ≤ b.val := b.property
  let : NeZero b.val := ⟨by omega⟩
  let p := schmidtStagePrecision b.val
  let A (k : ℕ) := p (L (σ k)+1)
  let B (k : ℕ) := p (L (σ k+1))
  let d : Fin b.val := ⟨b.val-1, by omega⟩
  have hLtop : Tendsto L atTop atTop := tendsto_atTop_mono hL.id_le tendsto_id
  have htop : Tendsto B atTop atTop :=
    (schmidt_stagePrecision_tendsto hb).comp (hLtop.comp ((tendsto_add_atTop_nat 1).comp hσ))
  apply not_isNormalReal_of_omitted_intervals hb x d A B (δ := 1/4) (by norm_num) htop
  · have hbR : (1 : ℝ) < b.val := by exact_mod_cast hb
    let c := Real.log 2/Real.log b.val
    have hc : 0 < c := div_pos (Real.log_pos (by norm_num)) (Real.log_pos hbR)
    have htime := hLtop.comp hσ
    have hcast := (tendsto_natCast_atTop_atTop (R := ℝ)).comp htime
    have hct := ((tendsto_pow_atTop (α := ℝ) (by decide : (2 : ℕ) ≠ 0)).comp hcast).atTop_mul_const hc
    filter_upwards [htime.eventually_ge_atTop 3, hct.eventually_ge_atTop 1] with k hk hc₁
    have hk' : (3 : ℝ) ≤ L (σ k) := by exact_mod_cast hk
    have hnext : 2*(L (σ k) : ℝ) ≤ L (σ k+1) := by exact_mod_cast hdouble (σ k)
    have hgap : ((L (σ k) : ℝ)+1)^2 ≤ 2*(L (σ k) : ℝ)^2 := by
      nlinarith [sq_nonneg ((L (σ k) : ℝ)-3)]
    have hgap' : (2*(L (σ k) : ℝ))^2 ≤ (L (σ k+1) : ℝ)^2 :=
      pow_le_pow_left₀ (by positivity) hnext _
    have hA := (schmidt_stagePrecision_bounds hb (L (σ k)+1)).2
    have hB := (schmidt_stagePrecision_bounds hb (L (σ k+1))).1
    change 1 ≤ (L (σ k) : ℝ)^2*c at hc₁
    change (1/4 : ℝ)*(B k : ℝ) ≤ (B k : ℝ)-(A k : ℝ)
    dsimp [A, B, p, c] at *
    push_cast at hA
    nlinarith [mul_le_mul_of_nonneg_right hgap hc.le, mul_le_mul_of_nonneg_right hgap' hc.le]
  · apply Eventually.of_forall
    intro k j hj hj'
    have hex : ∃ n : ℕ, j < p (n+1) := ⟨L (σ k+1)-1, by
      have hpos : 0 < L (σ k+1) := (Nat.zero_le _).trans_lt (hL (Nat.lt_succ_self _))
      simpa only [Nat.sub_add_cancel hpos] using hj'⟩
    let n := Nat.find hex
    have hhi : j < p (n+1) := Nat.find_spec hex
    have hlo : p n ≤ j := by
      by_cases hn : n = 0
      · simp [hn, p, schmidtStagePrecision]
      have hbad := Nat.find_min hex (show n-1 < Nat.find hex by change n-1 < n; omega)
      rw [Nat.sub_add_cancel (by omega : 1 ≤ n)] at hbad
      exact le_of_not_gt hbad
    have hfirst : L (σ k) < n := by
      by_contra! h
      have hle := (schmidt_stagePrecision_monotone hb) (Nat.succ_le_succ h)
      exact (hhi.trans_le (hle.trans hj)).false
    have hlast : n < L (σ k+1) :=
      (Nat.find_min' hex (show j < p (L (σ k+1)-1+1) by
        rwa [Nat.sub_add_cancel (show 1 ≤ L (σ k+1) from
          (Nat.zero_le _).trans_lt (hL (Nat.lt_succ_self _)))])).trans_lt (by
          have : 0 < L (σ k+1) := (Nat.zero_le _).trans_lt (hL (Nat.lt_succ_self _))
          omega)
    have hh : (radixDigits b.val x j).val+1 < b.val := by
      have hg := homit (σ k) n hfirst hlast j
      rw [hbase k] at hg
      exact hg hlo hhi
    intro he
    rw [he] at hh
    change b.val-1+1 < b.val at hh
    omega

/-- Schmidt's prescribed normal-base spectrum theorem. Every union of
common-power classes is the exact normal-base spectrum of a real. -/
theorem exists_normalBaseSpectrum_eq (T : Set RadixBase)
    (hT : ∀ {a b : RadixBase}, commonBasePower a b → (a ∈ T ↔ b ∈ T)) :
    ∃ x : ℝ, normalBaseSpectrum x = T := by
  classical
  by_cases hfull : ∀ b : RadixBase, 3 ≤ b.val → b ∈ T
  · obtain ⟨x, hx⟩ := ae_normalBaseSpectrum_eq_univ.exists
    exact ⟨x, normalBaseSpectrum_eq_of_ge_three x T hT (fun b hb => by simp [hx, hfull b hb])⟩
  push Not at hfull
  obtain ⟨s₀, hs₀, hT₀⟩ := hfull
  let bOf (i : ℕ) : RadixBase := ⟨i+3, by omega⟩
  let s (m : ℕ) := if bOf (schmidtRecurrentIndex m) ∈ T then s₀ else bOf (schmidtRecurrentIndex m)
  have hs (m : ℕ) : 3 ≤ (s m).val := by
    unfold s
    split_ifs
    · exact hs₀
    · dsimp [bOf]; omega
  have hout (m : ℕ) : s m ∉ T := by
    unfold s
    split_ifs with h
    · exact hT₀
    · exact h
  let r (i : ℕ × ℕ) : RadixBase := ⟨i.1+2, by omega⟩
  let t (i : ℕ × ℕ) := i.2+1
  let tests (m : ℕ) := ((range (m+1)) ×ˢ (range (m+1))).filter (fun i => r i ∈ T)
  have hind (m : ℕ) (i : ℕ × ℕ) (hi : i ∈ tests m) : ¬ commonBasePower (r i) (s m) :=
    fun h => hout m ((hT h).mp (mem_filter.mp hi).2)
  obtain ⟨L, hL, x, hd, hsum, homit⟩ :=
    exists_staged_real tests r t s hs hind (fun _ i _ => Nat.succ_pos i.2)
  refine ⟨x, normalBaseSpectrum_eq_of_ge_three x T hT ?_⟩
  intro b hb₃
  by_cases hbT : b ∈ T
  · simp only [hbT, iff_true, normalBaseSpectrum, Set.mem_ofPred_eq]
    have hb := b.property
    apply schmidt_isNormalReal_of_stages hb x (a := schmidtStagePrecision b.val)
      (by simp [schmidtStagePrecision]) (schmidt_stagePrecision_monotone hb)
      (schmidt_stagePrecision_tendsto hb) (schmidt_stagePrecision_gap hb)
    intro u hu
    let i : ℕ × ℕ := (b.val-2,u-1)
    have hi : r i = b := Subtype.ext (by dsimp [i,r]; omega)
    have ht : t i = u := by dsimp [i,t]; omega
    let m := schmidtRunIndex L hL
    have hm := tendsto_schmidtRunIndex hL
    have htest : ∀ᶠ n : ℕ in atTop, i ∈ tests (m n) :=
      (hm.eventually_ge_atTop (max i.1 i.2)).mono (fun n hn => by
        have hm' : max i.1 i.2 ≤ m n := hn
        exact mem_filter.mpr ⟨mem_product.mpr ⟨
          mem_range.mpr (Nat.lt_succ_of_le ((le_max_left _ _).trans hm')),
          mem_range.mpr (Nat.lt_succ_of_le ((le_max_right _ _).trans hm'))⟩,
          by rw [hi]; exact hbT⟩)
    have htol : Tendsto (fun n => (2 : ℝ)/((m n : ℝ)+1)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop
        (tendsto_atTop_mono (fun n => show (m n : ℝ) ≤ (m n : ℝ)+1 from le_add_of_nonneg_right zero_le_one)
          ((tendsto_natCast_atTop_atTop (R := ℝ)).comp hm))
    apply isLittleO_iff.mpr
    intro ε hε
    filter_upwards [hsum, htest, (tendsto_order.mp htol).2 ε hε] with n hn hn' htol'
    have hh := hn i hn'
    rw [hi, ht] at hh
    rw [Real.norm_of_nonneg (Nat.cast_nonneg _)]
    exact hh.trans (mul_le_mul_of_nonneg_right htol'.le (Nat.cast_nonneg _))
  · have hbOf : bOf (b.val-3) = b := Subtype.ext (by dsimp [bOf]; omega)
    obtain ⟨σ, hσ, hσb⟩ := schmidtRecurrentIndex_subsequence (b.val-3)
    have hbase k : s (σ k) = b := by
      unfold s
      rw [hσb, hbOf, ite_eq_right hbT]
    simp only [hbT, iff_false, normalBaseSpectrum, Set.mem_ofPred_eq]
    exact not_normal_of_omitting_runs hL hd s x homit b hσ hbase

end Normality
