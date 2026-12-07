module

public import Normality.SchmidtUniform
public import Normality.SchmidtCutoff
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

namespace Normality

open Finset Filter
open scoped Topology

private theorem schmidt_cutoff_block_count_le (r s : RadixBase) {K l N M : ℕ}
    (hM : 0 < M) (hN : N ≤ 8*M^3) (hl : s.val^K ≤ l)
    {U B : ℝ} (hB : 0 ≤ B)
    (hblock : ∀ x : ℕ, s.val^(K+M^2) ≤ x →
      (((range M).filter (fun n =>
        (schmidtGoodAdjacentPairs s.val K (x*r.val^n) : ℝ) ≤ U)).card : ℝ) ≤ B) :
    (((range N).filter (fun n =>
      (schmidtGoodAdjacentPairs s.val K (l*r.val^n) : ℝ) ≤ U)).card : ℝ) ≤
      (s.val : ℝ)*(M : ℝ)^2+8*(M : ℝ)^2*B := by
  let E := s.val*M^2
  let H := 8*M^2
  let P (n : ℕ) := (schmidtGoodAdjacentPairs s.val K (l*r.val^n) : ℝ) ≤ U
  let A := (range N).filter P
  let S := A.filter (fun n => E ≤ n)
  have hcover : A ⊆ range E ∪ S := by
    intro n hn
    by_cases h : E ≤ n
    · exact mem_union_right _ (mem_filter.mpr ⟨hn,h⟩)
    · exact mem_union_left _ (mem_range.mpr (lt_of_not_ge h))
  have hmaps : (S : Set ℕ).MapsTo (fun n => n/M) (range H : Finset ℕ) := by
    intro n hn
    have hn' := mem_range.mp (mem_filter.mp (mem_filter.mp (mem_coe.mp hn)).1).1
    exact mem_coe.mpr (mem_range.mpr ((Nat.div_lt_iff_lt_mul hM).mpr
      (hn'.trans_le (hN.trans (by dsimp [H]; ring_nf; rfl)))))
  have hS : (S.card : ℝ) ≤ (H : ℝ)*B := by
    rw [card_eq_sum_card_fiberwise hmaps, Nat.cast_sum]
    calc
      _ ≤ ∑ _ ∈ range H, B := by
        apply sum_le_sum
        intro j _
        let T := S.filter (fun n => n/M = j)
        by_cases hj : s.val*M ≤ j
        · have hpow : s.val ≤ r.val^s.val := (Nat.lt_pow_self r.property).le
          let x := l*r.val^(j*M)
          have hx : s.val^(K+M^2) ≤ x := by
            rw [pow_add]
            refine Nat.mul_le_mul hl ?_
            calc
              _ ≤ (r.val^s.val)^(M^2) := Nat.pow_le_pow_left hpow _
              _ = r.val^((s.val*M)*M) := by rw [← pow_mul]; congr 1; ring
              _ ≤ _ := Nat.pow_le_pow_right (lt_trans Nat.zero_lt_one r.property)
                (Nat.mul_le_mul_right _ hj)
          let V := (range M).filter (fun n =>
            (schmidtGoodAdjacentPairs s.val K (x*r.val^n) : ℝ) ≤ U)
          have hTV : T.card ≤ V.card := by
            apply card_le_card_of_injOn (fun n => n%M)
            · intro n hn
              obtain ⟨hn, hquot⟩ := mem_filter.mp (mem_coe.mp hn)
              have hp := (mem_filter.mp (mem_filter.mp hn).1).2
              have hn' : j*M+n%M = n := by
                rw [← hquot, Nat.mul_comm, Nat.add_comm, Nat.mod_add_div]
              refine mem_coe.mpr (mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ hM), ?_⟩)
              simpa only [x, mul_assoc, ← pow_add, hn'] using hp
            · intro n hn n' hn' he
              change n%M = n'%M at he
              have hnq := (mem_filter.mp (mem_coe.mp hn)).2
              have hnq' := (mem_filter.mp (mem_coe.mp hn')).2
              calc
                n = n%M+M*(n/M) := (Nat.mod_add_div n M).symm
                _ = n'%M+M*(n'/M) := by rw [he, hnq, hnq']
                _ = n' := Nat.mod_add_div n' M
          exact (Nat.cast_le.mpr hTV).trans (hblock x hx)
        · have hT : T = ∅ := by
            apply eq_empty_iff_forall_notMem.mpr
            intro n hn
            have hE := (mem_filter.mp (mem_filter.mp hn).1).2
            have hquot := (mem_filter.mp hn).2
            apply hj
            rw [← hquot, Nat.le_div_iff_mul_le hM]
            simpa only [E, pow_two, mul_assoc] using hE
          simpa only [T, hT, card_empty, Nat.cast_zero] using hB
      _ = _ := by simp [nsmul_eq_mul]
  change (A.card : ℝ) ≤ _
  calc
    _ ≤ ((range E ∪ S).card : ℝ) := Nat.cast_le.mpr (card_le_card hcover)
    _ ≤ (E : ℝ)+(S.card : ℝ) := by
      exact_mod_cast ((card_union_le (s := range E) (t := S)).trans_eq
        (by rw [card_range]))
    _ ≤ _ := by
      simpa only [E, H, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using
        add_le_add_right hS (E : ℝ)


private theorem schmidt_cutoff_local {r s : RadixBase} {α δ C : ℝ} (hα : 0 < α)
    (huncut : ∀ l N : ℕ, 0 < l → 0 < N →
      (((range N).filter (fun j =>
        (schmidtGoodAdjacentPairs s.val 0 (l*r.val^j) : ℝ) ≤ α*Real.log N)).card : ℝ) ≤
        C*(N : ℝ)^(1-δ)) :
    ∀ᶠ M : ℕ in atTop, ∀ K x : ℕ, s.val^(K+M^2) ≤ x →
      (((range M).filter (fun j =>
        (schmidtGoodAdjacentPairs s.val K (x*r.val^j) : ℝ) ≤ (α/3)*Real.log M)).card : ℝ) ≤
        C*(M : ℝ)^(1-δ) := by
  have hr : 0 < r.val := lt_trans Nat.zero_lt_one r.property
  have hr' : (0 : ℝ) < r.val := by exact_mod_cast hr
  have hlog := Real.tendsto_log_atTop.comp (tendsto_natCast_atTop_atTop (R := ℝ))
  have hgrowth₀ : Tendsto (fun M : ℕ => Real.log M/(M : ℝ)) atTop (𝓝 0) := by
    have h := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    simpa only [id_eq, Function.comp_def] using
      h.comp (tendsto_natCast_atTop_atTop (R := ℝ))
  have hgrowth : Tendsto (fun M : ℕ => ((α/3)*Real.log M+1)/(M : ℝ)) atTop (𝓝 0) := by
    have hconst : Tendsto (fun M : ℕ => (1 : ℝ)/(M : ℝ)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
    simpa only [add_div, mul_div_assoc, mul_zero, add_zero] using
      (hgrowth₀.const_mul (α/3)).add hconst
  filter_upwards [eventually_gt_atTop (0 : ℕ), hlog.eventually_ge_atTop (3/α),
    (tendsto_order.mp hgrowth).2 (1/(r.val : ℝ)) (by positivity)] with M hM hlogM hsize
  intro K x hx
  let u := (α/3)*Real.log M
  let m := ⌊u⌋₊
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  have hu : 0 ≤ u := by
    have hM₁ : (1 : ℝ) ≤ M := by exact_mod_cast hM
    exact mul_nonneg (by positivity) (Real.log_nonneg hM₁)
  have hm : (m : ℝ) ≤ u := Nat.floor_le hu
  have hm₂ : (m : ℝ)+2 ≤ α*Real.log M := by
    have h : 3 ≤ Real.log M*α := (div_le_iff₀ hα).mp hlogM
    dsimp [u] at hm
    linarith
  have hsize' : (m+1)*(r.val*M) ≤ M^2 := by
    have hcast : ((m : ℝ)+1)*((r.val : ℝ)*M) ≤ (M : ℝ)^2 := by
      have h := (div_lt_iff₀ hM').mp hsize
      have h' : (u+1)*(r.val : ℝ) < M := by
        apply (lt_div_iff₀ hr').mp
        simpa only [one_div, inv_mul_eq_div] using h
      have h'' : ((m : ℝ)+1)*(r.val : ℝ) ≤ (u+1)*(r.val : ℝ) :=
        mul_le_mul_of_nonneg_right (show (m : ℝ)+1 ≤ u+1 by linarith) hr'.le
      simpa only [mul_assoc, pow_two] using
        mul_le_mul_of_nonneg_right (h''.trans h'.le) hM'.le
    exact_mod_cast hcast
  obtain ⟨Y, hY, hYcount⟩ :=
    schmidt_block_cutoff_exceptions_le_uncut s.property hr hM hsize' hx
  let S := (range M).filter (fun j =>
    (schmidtGoodAdjacentPairs s.val K (x*r.val^j) : ℝ) ≤ u)
  let T := (range M).filter (fun j =>
    (schmidtGoodAdjacentPairs s.val 0 (Y*r.val^j) : ℝ) ≤ α*Real.log M)
  have hleft : S = (range M).filter (fun j =>
      schmidtGoodAdjacentPairs s.val K (x*r.val^j) ≤ m) := by
    apply filter_congr
    intro j _
    exact (Nat.le_floor_iff hu).symm
  have hright : ((range M).filter (fun j =>
      ((range (Y*r.val^j+1)).filter (schmidtGoodPair s.val (Y*r.val^j))).card ≤ m+2)) ⊆ T := by
    intro j hj
    obtain ⟨hj, hj'⟩ := mem_filter.mp hj
    refine mem_filter.mpr ⟨hj, ?_⟩
    have hh : schmidtGoodAdjacentPairs s.val 0 (Y*r.val^j) ≤ m+2 := by
      have he : schmidtGoodAdjacentPairs s.val 0 (Y*r.val^j) =
          ((range (Y*r.val^j+1)).filter (schmidtGoodPair s.val (Y*r.val^j))).card := by
        unfold schmidtGoodAdjacentPairs
        congr 1
      rw [he]
      exact hj'
    exact (by exact_mod_cast hh : (schmidtGoodAdjacentPairs s.val 0 (Y*r.val^j) : ℝ) ≤ (m : ℝ)+2).trans hm₂
  change (S.card : ℝ) ≤ _
  refine (Nat.cast_le.mpr ?_).trans (huncut Y M hY hM)
  rw [hleft]
  exact (show _ ≤ _ from hYcount).trans (card_le_card hright)


/-- Hilfssatz 4 with constants uniform in the cutoff and the multiplier. -/
theorem schmidt_fewAdjacentPairs_above_cutoff_le {r s : RadixBase} (hrs : ¬ commonBasePower r s) :
    ∃ α δ C : ℝ, 0 < α ∧ 0 < δ ∧ 0 ≤ C ∧
      ∀ᶠ N : ℕ in atTop, ∀ K l : ℕ, s.val^K ≤ l →
        (((range N).filter (fun j =>
          (schmidtGoodAdjacentPairs s.val K (l*r.val^j) : ℝ) ≤ α*Real.log N)).card : ℝ) ≤
          C*(N : ℝ)^(1-δ) := by
  obtain ⟨α, δ, C, hα, hδ, hC, huncut⟩ := schmidt_fewAdjacentPairs_log_le hrs
  let d := min δ 1
  have hd : 0 < d := lt_min hδ zero_lt_one
  have hd₁ : d ≤ 1 := min_le_right _ _
  have hlocal := schmidt_cutoff_local hα huncut
  obtain ⟨M₀, hM₀⟩ := eventually_atTop.mp hlocal
  let L := max M₀ 8
  refine ⟨α/12, d/3, (s.val : ℝ)+8*C, by positivity, by positivity, by positivity, ?_⟩
  filter_upwards [eventually_ge_atTop (L^3)] with N hN
  intro K l hl
  have hex : ∃ M : ℕ, N < (M+1)^3 := ⟨N, by
    have h := Nat.le_pow (a := N+1) (b := 3) (by decide)
    omega⟩
  let M := Nat.find hex
  have hMupper : N < (M+1)^3 := Nat.find_spec hex
  have hMlower : M^3 ≤ N := by
    by_cases h : M = 0
    · simp [h]
    have hprev := Nat.find_min hex (show M-1 < Nat.find hex by change M-1 < M; omega)
    rw [Nat.sub_add_cancel (by omega : 1 ≤ M)] at hprev
    exact le_of_not_gt hprev
  have hLM : L ≤ M := by
    by_contra! h
    exact (hMupper.trans_le ((Nat.pow_le_pow_left (show M+1 ≤ L from h) 3).trans hN)).false
  have hM₈ : 8 ≤ M := (le_max_right M₀ 8).trans hLM
  have hM : 0 < M := by omega
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  have hM₁ : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hNupper : N ≤ 8*M^3 := by
    calc
      _ ≤ (M+1)^3 := hMupper.le
      _ ≤ (2*M)^3 := Nat.pow_le_pow_left (by omega) _
      _ = _ := by ring
  have hN₁ : (1 : ℝ) ≤ N := by
    exact_mod_cast (show 1 ≤ N from (Nat.pow_pos hM).trans_le hMlower)
  have hNm : (N : ℝ) ≤ (M : ℝ)^4 := by
    have h := hNupper.trans (show 8*M^3 ≤ M^4 by
      rw [show M^4 = M*M^3 by ring]
      exact Nat.mul_le_mul_right _ hM₈)
    exact_mod_cast h
  have hthreshold : α/12*Real.log N ≤ α/3*Real.log M := by
    have h := Real.log_le_log (zero_lt_one.trans_le hN₁) hNm
    rw [Real.log_pow, Nat.cast_ofNat] at h
    have h' := mul_le_mul_of_nonneg_left h hα.le
    linarith
  have hblocks (x : ℕ) (hx : s.val^(K+M^2) ≤ x) :
      (((range M).filter (fun j =>
        (schmidtGoodAdjacentPairs s.val K (x*r.val^j) : ℝ) ≤ α/12*Real.log N)).card : ℝ) ≤
          C*(M : ℝ)^(1-d) := by
    refine (Nat.cast_le.mpr (card_le_card ?_)).trans
      ((hM₀ M ((le_max_left M₀ 8).trans hLM) K x hx).trans ?_)
    · intro j hj
      obtain ⟨hj, hg⟩ := mem_filter.mp hj
      exact mem_filter.mpr ⟨hj, hg.trans hthreshold⟩
    · exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hM₁
        (sub_le_sub_left (min_le_left δ 1) _)) hC
  refine (schmidt_cutoff_block_count_le r s hM hNupper hl (by positivity) hblocks).trans ?_
  have hMbound : (M : ℝ)^(3-d) ≤ (N : ℝ)^(1-d/3) := by
    have hre : ((3 : ℕ) : ℝ)*(1-d/3) = 3-d := by push_cast; ring
    rw [← hre, Real.rpow_natCast_mul hM'.le 3]
    exact Real.rpow_le_rpow (by positivity) (by exact_mod_cast hMlower) (by linarith)
  have hM₂ : (M : ℝ)^2 ≤ (M : ℝ)^(3-d) := by
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le hM₁ (by push_cast; linarith)
  have hcombine : (M : ℝ)^2*(M : ℝ)^(1-d) = (M : ℝ)^(3-d) := by
    rw [← Real.rpow_natCast, ← Real.rpow_add hM']
    norm_num
    congr 1
    ring
  calc
    _ = (s.val : ℝ)*(M : ℝ)^2+8*C*((M : ℝ)^2*(M : ℝ)^(1-d)) := by ring
    _ ≤ (s.val : ℝ)*(N : ℝ)^(1-d/3)+8*C*(N : ℝ)^(1-d/3) := by
      rw [hcombine]
      exact add_le_add (mul_le_mul_of_nonneg_left (hM₂.trans hMbound) (Nat.cast_nonneg _))
        (mul_le_mul_of_nonneg_left hMbound (by positivity))
    _ = _ := by ring

end Normality
