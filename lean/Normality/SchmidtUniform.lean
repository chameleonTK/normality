module

public import Normality.SchmidtNormalization
public import Normality.SchmidtPairCounts

@[expose] public section

namespace Normality

open Finset

private theorem schmidt_class_fiber_le {s r p l k L a b f : ℕ}
    (hs : 1 < s) (hr : 0 < r) (hl : 0 < l)
    (hp : p.Prime) (hps : p ∣ s)
    (hL : L = padicValNat p s*f)
    (ha' : a = (r.divMaxPow p)^(padicValNat p s*f))
    (hb' : b = (s.divMaxPow p)^(padicValNat p r*f))
    (hab : a ≠ b) (hc : schmidtPrimeModulus p ∣ a-b+(b-a))
    (ha : ¬p ∣ a) (hb : ¬p ∣ b)
    (S : Finset ℕ) (hS : S ⊆ range (s^k))
    (hval : ∀ n ∈ S, padicValNat p ((l*r^n).divMaxPow s) < padicValNat p s)
    (hidx : ∀ n ∈ S, ∀ m ∈ S, n ≡ m [MOD L])
    (hres : ∀ n ∈ S, ∀ m ∈ S, (l*r^n).divMaxPow s ≡ (l*r^m).divMaxPow s [MOD s^k]) :
    S.card ≤ (s/p)^k*p^(padicValNat p s+padicValNat p (a-b+(b-a))) := by
  obtain he | hne := S.eq_empty_or_nonempty
  · simp [he]
  let n₀ := S.min' hne
  have hn₀ : n₀ ∈ S := min'_mem _ _
  let g (n : ℕ) := (n-n₀)/L
  have hg (n : ℕ) (hn : n ∈ S) : n = n₀+L*g n := by
    have hle := min'_le S n hn
    have hd := (Nat.modEq_iff_dvd' hle).mp (hidx n₀ hn₀ n hn)
    dsimp [g]
    rw [Nat.mul_comm L, Nat.div_mul_cancel hd]
    exact (Nat.add_sub_of_le hle).symm
  let T := S.image g
  have hT : T.card = S.card := card_image_of_injOn (by
    intro n hn m hm hed
    rw [hg n hn, hg m hm, hed])
  let u (j : ℕ) := (l*r^(n₀+L*j)).divMaxPow s
  have hu₀ : (l*r^n₀).divMaxPow s ≠ 0 := by
    intro hz
    have heq := Nat.divMaxPow_mul_pow_padicValNat s (l*r^n₀)
    rw [hz, zero_mul] at heq
    exact (Nat.mul_pos hl (pow_pos hr _)).ne' heq.symm
  have hB := schmidt_radix_fiber_card_le_unordered hp hps hab hc ha hb hu₀ u T (k := k)
    (by
      intro j hj
      obtain ⟨n, hn, rfl⟩ := mem_image.mp hj
      exact mem_range.mpr (((Nat.div_le_self _ _).trans (Nat.sub_le _ _)).trans_lt
        (mem_range.mp (hS hn))))
    (by
      intro j hj
      obtain ⟨n, hn, rfl⟩ := mem_image.mp hj
      have hn' := hval n hn
      rw [hg n hn, hL] at hn'
      simpa only [u, hL, ha', hb'] using
        schmidt_normalized_progression_step hs hr hl hp hps (hval n₀ hn₀) hn')
    (by
      intro i hi j hj
      obtain ⟨n, hn, rfl⟩ := mem_image.mp hi
      obtain ⟨m, hm, rfl⟩ := mem_image.mp hj
      dsimp [u]
      rw [← hg n hn, ← hg m hm]
      exact hres n hn m hm)
  rw [← hT]
  exact hB.trans (Nat.mul_le_mul_left _
    (Nat.pow_le_pow_right hp.pos (Nat.add_le_add_right (hval n₀ hn₀).le _)))


private theorem schmidt_prime_fiber_le {r s : RadixBase}
    (hrs : ¬ commonBasePower r s) {p : ℕ} (hp : p.Prime) (hps : p ∣ s.val) :
    ∃ C : ℕ, ∀ l k z : ℕ, 0 < l →
      ((range (s.val^k)).filter (fun n =>
        padicValNat p ((l*r.val^n).divMaxPow s.val) < padicValNat p s.val ∧
        (l*r.val^n).divMaxPow s.val % s.val^k = z)).card ≤ (s.val/p)^k*C := by
  let : Fact p.Prime := ⟨hp⟩
  have hs : 1 < s.val := s.property
  have hr : 0 < r.val := lt_trans Nat.zero_lt_one r.property
  have hs₀ : s.val ≠ 0 := by omega
  let e := padicValNat p s.val
  let d := padicValNat p r.val
  let A := (r.val.divMaxPow p)^e
  let B := (s.val.divMaxPow p)^d
  have he : 0 < e := (padicValNat_dvd_iff_le hs₀).mp (by simpa using hps)
  have hA : ¬p ∣ A := fun h => Nat.not_dvd_divMaxPow hp.one_lt hr.ne' (hp.dvd_of_dvd_pow h)
  have hB : ¬p ∣ B := fun h => Nat.not_dvd_divMaxPow hp.one_lt hs₀ (hp.dvd_of_dvd_pow h)
  obtain ⟨f, hf, hmod⟩ := exists_pow_modEq_one_schmidtPrimeModulus hp hA hB
  let L := e*f
  let a := A^f
  let b := B^f
  have hab : a ≠ b := fun h =>
    schmidt_normalized_ratio_ne_one hrs hp hps (Nat.pow_left_injective hf.ne' h)
  have hdiff : schmidtPrimeModulus p ∣ a-b+(b-a) := by
    rcases le_total a b with h | h
    · rw [Nat.sub_eq_zero_of_le h, zero_add]
      exact (Nat.modEq_iff_dvd' h).mp hmod
    · rw [Nat.sub_eq_zero_of_le h, add_zero]
      exact (Nat.modEq_iff_dvd' h).mp hmod.symm
  let C₀ := p^(e+padicValNat p (a-b+(b-a)))
  refine ⟨L*C₀, ?_⟩
  intro l k z hl
  let Q := s.val^k
  let v (n : ℕ) := (l*r.val^n).divMaxPow s.val
  let S := (range Q).filter (fun n => padicValNat p (v n) < e ∧ v n%Q = z)
  have hmaps : (S : Set ℕ).MapsTo (fun n => n%L) (range L : Finset ℕ) := by
    intro n _
    exact mem_coe.mpr (mem_range.mpr (Nat.mod_lt n (Nat.mul_pos he hf)))
  change S.card ≤ _
  rw [card_eq_sum_card_fiberwise hmaps]
  calc
    _ ≤ ∑ _ ∈ range L, (s.val/p)^k*C₀ := by
      apply sum_le_sum
      intro j _
      apply schmidt_class_fiber_le hs hr hl hp hps rfl (by exact (pow_mul ..).symm)
        (by exact (pow_mul ..).symm) hab hdiff
        (fun h => hA (hp.dvd_of_dvd_pow h)) (fun h => hB (hp.dvd_of_dvd_pow h))
      · intro n hn
        exact (mem_filter.mp (mem_filter.mp hn).1).1
      · intro n hn
        exact (mem_filter.mp (mem_filter.mp hn).1).2.1
      · intro n hn m hm
        exact ((mem_filter.mp hn).2).trans (mem_filter.mp hm).2.symm
      · intro n hn m hm
        exact ((mem_filter.mp (mem_filter.mp hn).1).2.2).trans
          (mem_filter.mp (mem_filter.mp hm).1).2.2.symm
    _ = _ := by simp [mul_left_comm]

/-- For fixed independent radices, each residue of the normalized terms
has multiplicity at most a constant times `(s/2)^k` among the first `s^k` indices. -/
theorem schmidt_normalized_fiber_le {r s : RadixBase} (hrs : ¬ commonBasePower r s) :
    ∃ C : ℕ, ∀ l k z : ℕ, 0 < l →
      ((range (s.val^k)).filter (fun n =>
        (l*r.val^n).divMaxPow s.val % s.val^k = z)).card ≤ (s.val/2)^k*C := by
  classical
  have hs : 1 < s.val := s.property
  have hr : 0 < r.val := lt_trans Nat.zero_lt_one r.property
  have hp (p : s.val.primeFactors) : p.val.Prime ∧ p.val ∣ s.val :=
    (Nat.mem_primeFactors_of_ne_zero (by omega : s.val ≠ 0)).mp p.property
  choose C hC using fun p => schmidt_prime_fiber_le hrs (hp p).1 (hp p).2
  refine ⟨∑ p, C p, ?_⟩
  intro l k z hl
  let Q := s.val^k
  let v (n : ℕ) := (l*r.val^n).divMaxPow s.val
  let S := (range Q).filter (fun n => v n%Q = z)
  let F (p : s.val.primeFactors) := S.filter (fun n => padicValNat p.val (v n) < padicValNat p.val s.val)
  have hcover : S ⊆ univ.biUnion F := by
    intro n hn
    obtain ⟨p, hpr, hpd, hv⟩ := schmidt_exists_bounded_valuation hs
      (Nat.mul_pos hl (pow_pos hr n)).ne'
    let q : s.val.primeFactors := ⟨p, Nat.mem_primeFactors.mpr ⟨hpr, hpd, by omega⟩⟩
    exact mem_biUnion.mpr ⟨q, mem_univ _, mem_filter.mpr ⟨hn, hv⟩⟩
  change S.card ≤ _
  calc
    _ ≤ (univ.biUnion F).card := card_le_card hcover
    _ ≤ ∑ p, (F p).card := card_biUnion_le
    _ ≤ ∑ p, (s.val/2)^k*C p := by
      apply sum_le_sum
      intro p _
      have hsubset : F p ⊆ (range Q).filter (fun n =>
          padicValNat p.val (v n) < padicValNat p.val s.val ∧ v n%Q = z) := by
        intro n hn
        obtain ⟨hn, hv⟩ := mem_filter.mp hn
        obtain ⟨hn, hz⟩ := mem_filter.mp hn
        exact mem_filter.mpr ⟨hn, hv, hz⟩
      exact (card_le_card hsubset).trans ((hC p l k z hl).trans
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (Nat.div_le_div_left (hp p).1.two_le (by decide)) _)))
    _ = _ := (mul_sum ..).symm


/-- The number of good disjoint pairs in the first `2*m` digits. -/
def schmidtGoodDisjointPairs (s m n : ℕ) : ℕ :=
  ((univ : Finset (Fin m)).filter (fun j =>
    (n/s^(2*j.val))%s^2 ≠ 0 ∧ (n/s^(2*j.val))%s^2 ≠ s^2-1)).card

/-- Uniform exceptional-pair estimate at a full even radix range.
The constants depend only on the two radices. -/
theorem schmidt_normalized_fewPairs_le {r s : RadixBase}
    (hrs : ¬ commonBasePower r s) :
    ∃ (J C : ℕ), 0 < J ∧ ∀ l m : ℕ, 0 < l →
      (((range (s.val^(2*m))).filter (fun n =>
        schmidtGoodDisjointPairs s.val m ((l*r.val^n).divMaxPow s.val) ≤ m/J)).card : ℝ) ≤
        (C : ℝ)*(s.val : ℝ)^(2*m)*(15/16 : ℝ)^m := by
  obtain ⟨C, hC⟩ := schmidt_normalized_fiber_le hrs
  obtain ⟨J, hJ, hpair⟩ := schmidtFewGoodPairs_exp_card_le s.property
  refine ⟨J, C, hJ, ?_⟩
  intro l m hl
  let Q := s.val^(2*m)
  let v (n : ℕ) := (l*r.val^n).divMaxPow s.val
  let U := (range Q).filter (fun z => schmidtGoodDisjointPairs s.val m z ≤ m/J)
  let S := (range Q).filter (fun n => schmidtGoodDisjointPairs s.val m (v n) ≤ m/J)
  have hs : 1 < s.val := s.property
  have hmod (n : ℕ) : schmidtGoodDisjointPairs s.val m (n%Q) =
      schmidtGoodDisjointPairs s.val m n := by
    unfold schmidtGoodDisjointPairs
    congr 1
    apply filter_congr
    intro j _
    have hj : 2*j.val+2 ≤ 2*m := by have := j.isLt; omega
    have hd : s.val^(2*j.val)*s.val^2 ∣ Q := by
      rw [← pow_add]
      exact pow_dvd_pow _ hj
    rw [← Nat.mod_mul_right_div_self, Nat.mod_mod_of_dvd _ hd,
      Nat.mod_mul_right_div_self]
  have hmaps : (S : Set ℕ).MapsTo (fun n => v n%Q) (U : Set ℕ) := by
    intro n hn
    exact mem_coe.mpr (mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ (pow_pos (by omega) _)),
      (hmod (v n)).symm ▸ (mem_filter.mp (mem_coe.mp hn)).2⟩)
  have hS : S.card ≤ U.card*((s.val/2)^(2*m)*C) := by
    rw [card_eq_sum_card_fiberwise hmaps]
    calc
      _ ≤ ∑ _ ∈ U, (s.val/2)^(2*m)*C := by
        apply sum_le_sum
        intro z _
        refine (card_le_card ?_).trans (hC l (2*m) z hl)
        intro n hn
        exact mem_filter.mpr ⟨(mem_filter.mp (mem_filter.mp hn).1).1, (mem_filter.mp hn).2⟩
      _ = _ := by simp
  have hdivision : ((s.val/2 : ℕ) : ℝ) ≤ (s.val : ℝ)/2 := by
    rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 2)]
    exact_mod_cast Nat.div_mul_le_self s.val 2
  have hU : (U.card : ℝ) ≤ (15/4 : ℝ)^m := hpair m
  change (S.card : ℝ) ≤ _
  calc
    _ ≤ (U.card : ℝ)*(((s.val/2 : ℕ) : ℝ)^(2*m)*(C : ℝ)) := by exact_mod_cast hS
    _ ≤ (15/4 : ℝ)^m*(((s.val : ℝ)/2)^(2*m)*(C : ℝ)) := by
      gcongr
    _ = _ := by
      rw [div_pow (s.val : ℝ), pow_mul (2 : ℝ), show (2 : ℝ)^2 = 4 by norm_num]
      rw [show (15/16 : ℝ)^m = (15/4 : ℝ)^m/4^m by rw [← div_pow]; norm_num]
      ring


/-- Count adjacent pairs whose low digit is at position at least `K`
and whose two-digit value is neither zero nor maximal. -/
def schmidtGoodAdjacentPairs (s K n : ℕ) : ℕ :=
  ((range (n+1)).filter (fun k =>
    K ≤ k ∧ 1 ≤ (n/s^k)%s^2 ∧ (n/s^k)%s^2 < s^2-1)).card

private theorem schmidt_disjointPairs_le_adjacent {s n m : ℕ} (hs : 2 ≤ s) :
    schmidtGoodDisjointPairs s m (n.divMaxPow s) ≤ schmidtGoodAdjacentPairs s 0 n := by
  let t := padicValNat s n
  let u := n.divMaxPow s
  have hprod : u*s^t = n := Nat.divMaxPow_mul_pow_padicValNat s n
  have hs' : 1 < s := hs
  let f (j : Fin m) := t+2*j.val
  unfold schmidtGoodDisjointPairs schmidtGoodAdjacentPairs
  apply card_le_card_of_injOn f
  · intro j hj
    have hj' := (mem_filter.mp (mem_coe.mp hj)).2
    change (u/s^(2*j.val))%s^2 ≠ 0 ∧ (u/s^(2*j.val))%s^2 ≠ s^2-1 at hj'
    have he : n/s^(f j) = u/s^(2*j.val) := by
      change n/s^(t+2*j.val) = _
      rw [pow_add, ← Nat.div_div_eq_div_mul, ← hprod,
        Nat.mul_div_cancel _ (pow_pos (by omega) _)]
    have hpos : 0 < (n/s^(f j))%s^2 := by
      rw [he]
      exact Nat.pos_of_ne_zero hj'.1
    have hlt : (n/s^(f j))%s^2 < s^2-1 := by
      rw [he]
      have := Nat.mod_lt (u/s^(2*j.val)) (pow_pos (by omega : 0 < s) 2)
      omega
    have hsize : s^(f j) ≤ n := by
      by_contra! h
      simp [Nat.div_eq_of_lt h] at hpos
    exact mem_coe.mpr (mem_filter.mpr ⟨mem_range.mpr
      ((Nat.lt_pow_self hs').trans_le hsize |>.trans (Nat.lt_succ_self n)), Nat.zero_le _, hpos, hlt⟩)
  · intro i _ j _ h
    apply Fin.ext
    change t+2*i.val = t+2*j.val at h
    omega

/-- The exceptional count for adjacent pairs in the original integers.
The radix range can be chosen above any shorter prefix of indices. -/
theorem schmidt_fewAdjacentPairs_le {r s : RadixBase} (hrs : ¬ commonBasePower r s) :
    ∃ (J C : ℕ), 0 < J ∧ ∀ l N m : ℕ, 0 < l → N ≤ s.val^(2*m) →
      (((range N).filter (fun n => schmidtGoodAdjacentPairs s.val 0 (l*r.val^n) ≤ m/J)).card : ℝ) ≤
        (C : ℝ)*(s.val : ℝ)^(2*m)*(15/16 : ℝ)^m := by
  obtain ⟨J, C, hJ, h⟩ := schmidt_normalized_fewPairs_le hrs
  refine ⟨J, C, hJ, ?_⟩
  intro l N m hl hN
  refine (Nat.cast_le.mpr (card_le_card ?_)).trans (h l m hl)
  intro n hn
  obtain ⟨hn, hp⟩ := mem_filter.mp hn
  exact mem_filter.mpr ⟨mem_range.mpr ((mem_range.mp hn).trans_le hN),
    (schmidt_disjointPairs_le_adjacent s.property).trans hp⟩


/-- Hilfssatz 3 at arbitrary prefix lengths. The bases are fixed before
the multiplier and prefix length vary. -/
theorem schmidt_fewAdjacentPairs_log_le {r s : RadixBase} (hrs : ¬ commonBasePower r s) :
    ∃ α δ C : ℝ, 0 < α ∧ 0 < δ ∧ 0 ≤ C ∧ ∀ l N : ℕ, 0 < l → 0 < N →
      (((range N).filter (fun n =>
        (schmidtGoodAdjacentPairs s.val 0 (l*r.val^n) : ℝ) ≤ α*Real.log N)).card : ℝ) ≤
        C*(N : ℝ)^(1-δ) := by
  obtain ⟨J, C, hJ, hcount⟩ := schmidt_fewAdjacentPairs_le hrs
  let q := s.val^2
  let Q : ℝ := q
  have hq : 1 < q := one_lt_pow₀ s.property (by decide)
  have hQ : 1 < Q := by dsimp [Q]; exact_mod_cast hq
  have hlogQ := Real.log_pos hQ
  let α := 1/((J : ℝ)*Real.log Q)
  let δ := -Real.log (15/16)/Real.log Q
  have hα : 0 < α := by dsimp [α]; positivity
  have hδ : 0 < δ :=
    div_pos (neg_pos.mpr (Real.log_neg (by norm_num) (by norm_num))) hlogQ
  refine ⟨α, δ, C*Q, hα, hδ, by positivity, ?_⟩
  intro l N hl hN
  let m := Nat.clog q N
  have hm : N ≤ q^m := Nat.le_pow_clog hq N
  have hm' : (N : ℝ) ≤ Q^m := by dsimp [Q]; exact_mod_cast hm
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hmUpper : Q^m ≤ Q*(N : ℝ) := by
    by_cases h : 1 < N
    · have hm₀ := (Nat.lt_clog_iff_pow_lt hq).mpr (show q^0 < N by simpa using h)
      have hlt := Nat.pow_pred_clog_lt_self hq h
      change q^(m-1) < N at hlt
      have hlt' : Q^(m-1) < (N : ℝ) := by dsimp [Q]; exact_mod_cast hlt
      rw [show m = (m-1)+1 from (Nat.sub_add_cancel hm₀).symm, pow_succ']
      exact mul_le_mul_of_nonneg_left hlt'.le (by positivity)
    · have h₁ : N = 1 := by omega
      simp [m, h₁, hQ.le]
  have hcut : α*Real.log N*(J : ℝ) ≤ m := by
    have hle := Real.log_le_log hN' hm'
    rw [Real.log_pow] at hle
    have hJ' : (0 : ℝ) < J := by exact_mod_cast hJ
    dsimp [α]
    calc
      _ = Real.log N / Real.log Q := by field_simp
      _ ≤ _ := (div_le_iff₀ hlogQ).mpr hle
  have hpow : (15/16 : ℝ)^m = (Q^m)^(-δ) := by
    have hbase : Q^(-δ) = 15/16 := by
      rw [Real.rpow_def_of_pos (by positivity), show Real.log Q * (-δ) = Real.log (15/16) by
        dsimp [δ]; field_simp, Real.exp_log (by norm_num)]
    rw [← Real.rpow_natCast_mul (by positivity), mul_comm, Real.rpow_mul_natCast (by positivity), hbase]
  let S := (range N).filter (fun n =>
    (schmidtGoodAdjacentPairs s.val 0 (l*r.val^n) : ℝ) ≤ α*Real.log N)
  let T := (range N).filter (fun n => schmidtGoodAdjacentPairs s.val 0 (l*r.val^n) ≤ m/J)
  have hST : S ⊆ T := by
    intro n hn
    obtain ⟨hn, hh⟩ := mem_filter.mp hn
    refine mem_filter.mpr ⟨hn, (Nat.le_div_iff_mul_le hJ).mpr ?_⟩
    exact_mod_cast (mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg J)).trans hcut
  change (S.card : ℝ) ≤ _
  calc
    _ ≤ (T.card : ℝ) := Nat.cast_le.mpr (card_le_card hST)
    _ ≤ (C : ℝ)*(s.val : ℝ)^(2*m)*(15/16 : ℝ)^m :=
      hcount l N m hl (by rwa [pow_mul])
    _ = (C : ℝ)*Q^m*(Q^m)^(-δ) := by
      rw [hpow, pow_mul]
      simp [Q, q]
    _ ≤ (C : ℝ)*(Q*(N : ℝ))*(N : ℝ)^(-δ) := by
      exact mul_le_mul (mul_le_mul_of_nonneg_left hmUpper (Nat.cast_nonneg C))
        (Real.rpow_le_rpow_of_nonpos hN' hm' (neg_nonpos.mpr hδ.le)) (by positivity) (by positivity)
    _ = _ := by
      rw [show 1-δ = 1+(-δ) by ring, Real.rpow_add hN', Real.rpow_one]
      ring

end Normality
