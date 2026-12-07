module

public import Normality.R17Effective
public import Normality.EffectiveNormality

@[expose] public section

/-!
# Dynamics and limit of the effective R17 construction
-/

namespace Normality

open Finset Filter
open scoped Topology

/-- Numerator, depth and level of the `n`-th effective state. -/
def ec (n : ℕ) : ℕ := (effState n).1.1
def em (n : ℕ) : ℕ := (effState n).1.2
def ep (n : ℕ) : ℕ := (effState n).2

theorem bnd_ge (p m : ℕ) : 12 * m + 2048 ≤ bnd p m := by
  unfold bnd
  have : (0 + 7) * (2 * m + 2) ≤ (p + 7) * (2 * m + 2) := Nat.mul_le_mul_right _ (by omega)
  omega

theorem tryLevels_isSome {c m p : ℕ} (hc : c < 2 ^ m) :
    ∃ z q', tryLevels c m (bnd p m) (p + 1) = some (z, q') := by
  have h0 := test_zero hc
  have hs : (findAt 0 c m (bnd p m)).isSome := by
    refine findAt_isSome (bnd_ge p m) ?_ h0
    have : c * 2 ^ (12 * m + 2048 - m) < 2 ^ m * 2 ^ (12 * m + 2048 - m) :=
      Nat.mul_lt_mul_of_pos_right hc (by positivity)
    rwa [← pow_add, show m + (12 * m + 2048 - m) = 12 * m + 2048 by omega] at this
  obtain ⟨z, q', h, -⟩ := tryLevels_ge (Nat.zero_le (p + 1)) hs
  exact ⟨z, q', h⟩

theorem effStep_spec {c m p : ℕ} (hc : c < 2 ^ m) :
    (effStep ((c, m), p)).2 ≤ p + 1 ∧
      Test (effStep ((c, m), p)).2 c m (effStep ((c, m), p)).1.1 (effStep ((c, m), p)).1.2 ∧
      (effStep ((c, m), p)).1.1 < 2 ^ (effStep ((c, m), p)).1.2 := by
  obtain ⟨z, q', h⟩ := tryLevels_isSome (p := p) hc
  have hst : effStep ((c, m), p) = (z, q') := by simp [effStep, h]
  obtain ⟨h1, h2, -, h4⟩ := tryLevels_spec h
  rw [hst]; exact ⟨h1, h2, h4⟩

theorem effStep_level_ge {c m p q₀ : ℕ} (hc : c < 2 ^ m) (hq : q₀ ≤ p + 1)
    (hs : (findAt q₀ c m (bnd p m)).isSome) : q₀ ≤ (effStep ((c, m), p)).2 := by
  obtain ⟨z, q', h, hq'⟩ := tryLevels_ge hq hs
  have hst : effStep ((c, m), p) = (z, q') := by simp [effStep, h]
  rw [hst]; exact hq'

theorem effState_succ (n : ℕ) : effState (n + 1) = effStep ((ec n, em n), ep n) := rfl

theorem ec_lt (n : ℕ) : ec n < 2 ^ em n := by
  induction n with
  | zero => simp [ec, em, effState]
  | succ n ih =>
      have := (effStep_spec (p := ep n) ih).2.2
      simpa [ec, em, effState_succ] using this

theorem ep_succ_le (n : ℕ) : ep (n + 1) ≤ ep n + 1 := by
  have := (effStep_spec (p := ep n) (ec_lt n)).1
  simpa [ep, effState_succ] using this

theorem test_succ (n : ℕ) : Test (ep (n + 1)) (ec n) (em n) (ec (n + 1)) (em (n + 1)) := by
  have := (effStep_spec (p := ep n) (ec_lt n)).2.1
  simpa [ec, em, ep, effState_succ] using this

theorem em_succ_ge (n : ℕ) : em n + 2 ≤ em (n + 1) := (test_succ n).1.1

theorem em_ge (n : ℕ) : 2 * n ≤ em n := by
  induction n with
  | zero => simp [em, effState]
  | succ n ih => have := em_succ_ge n; omega

theorem em_mono : Monotone em :=
  monotone_nat_of_le_succ fun n => (Nat.le_add_right _ 2).trans (em_succ_ge n)

theorem em_tendsto : Tendsto em atTop atTop :=
  tendsto_atTop_mono em_ge (tendsto_id.const_mul_atTop' (by norm_num : 0 < 2))

attribute [irreducible] ec em ep

/-- **Levels tend to infinity.** -/
theorem ep_eventually_ge (P : ℕ) : ∃ n₀, ∀ n, n₀ ≤ n → P ≤ ep n := by
  classical
  have hM : ∀ q ∈ range (P + 1), ∃ M : ℕ, ∀ m, M ≤ m → ∀ c, c < 2 ^ m → ∀ p, q ≤ p + 1 →
      ∃ c' D, D ≤ bnd p m ∧ c' < 2 ^ D ∧ Test q c m c' D := fun q _ => level_achievable q
  choose! Mf hMf using hM
  set M := (range (P + 1)).sup Mf
  obtain ⟨n₁, hn₁⟩ := (em_tendsto.eventually_ge_atTop M).exists_forall_of_atTop
  have hstep : ∀ n, n₁ ≤ n → min (ep n + 1) P ≤ ep (n + 1) := by
    intro n hn
    set q₀ := min (ep n + 1) P
    have hq₀ : q₀ ∈ range (P + 1) := mem_range.mpr (by omega)
    have hMq : Mf q₀ ≤ em n := (le_sup hq₀).trans (hn₁ n hn)
    obtain ⟨c', D, hD, hc', ht⟩ := hMf q₀ hq₀ (em n) hMq (ec n) (ec_lt n) (ep n) (by omega)
    have hs := findAt_isSome hD hc' ht
    have := effStep_level_ge (ec_lt n) (show q₀ ≤ ep n + 1 by omega) hs
    simpa [ep, effState_succ] using this
  refine ⟨n₁ + P, fun n hn => ?_⟩
  have key : ∀ k, min k P ≤ ep (n₁ + k) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
        have := hstep (n₁ + k) (by omega)
        rw [show n₁ + (k + 1) = n₁ + k + 1 by ring]
        omega
  have := key (n - n₁)
  rw [show n₁ + (n - n₁) = n by omega] at this
  omega

/-! ### The intervals and their common point -/

noncomputable def effI (n : ℕ) : Set ℝ := dyI (ec n) (em n)

theorem effI_succ_subset (n : ℕ) : effI (n + 1) ⊆ effI n := dyI_subset_of_Tcont (test_succ n).1

theorem exists_mem_effI : ∃! x : ℝ, ∀ n, x ∈ effI n := by
  refine existsUnique_mem_shrinking_intervals (fun n => (ec n : ℝ) / 2 ^ em n)
    (fun n => ((ec n : ℝ) + 1) / 2 ^ em n)
    (fun n => div_le_div_of_nonneg_right (by linarith) (by positivity))
    (antitone_nat_of_succ_le fun n => effI_succ_subset n) ?_
  have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1)).comp em_tendsto
  refine h.congr fun n => ?_
  simp only [Function.comp, one_div, inv_pow]
  field_simp
  ring

/-- The effective R17 number. -/
noncomputable def effX : ℝ := Classical.choose exists_mem_effI.exists

theorem effX_mem (n : ℕ) : effX ∈ effI n := Classical.choose_spec exists_mem_effI.exists n

theorem effX_mem_Icc01 : effX ∈ Set.Icc (0 : ℝ) 1 := by
  have := effX_mem 0
  simpa [effI, dyI, ec, em, effState] using this

theorem meets_effI {n k : ℕ} (hk : k ≤ ep (n + 1)) : MeetsLiouvilleCondition (effI (n + 1)) k := by
  obtain ⟨A, qq, hqq, h⟩ := liouville_of_Tliou (test_succ n).2.2.1
  intro x hx
  refine ⟨A, qq, hqq, (h x hx).trans_le ?_⟩
  have : (1 : ℝ) < qq := by exact_mod_cast hqq
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ this.le hk)

theorem effX_liouville_meets (k : ℕ) : ∃ I : Set ℝ, effX ∈ I ∧ MeetsLiouvilleCondition I k := by
  obtain ⟨n₀, hn₀⟩ := ep_eventually_ge k
  exact ⟨effI (n₀ + 1), effX_mem _, meets_effI (hn₀ _ (by omega))⟩

/-! ### Digit counts on cube blocks -/

theorem dcnt_Ico_add (b : ℕ) (x : ℝ) (d : ℕ) {s t u : ℕ} (hst : s ≤ t) (htu : t ≤ u) :
    dcnt b x d s u = dcnt b x d s t + dcnt b x d t u := by
  unfold dcnt
  rw [← Finset.Ico_union_Ico_eq_Ico hst htu, filter_union, card_union_of_disjoint]
  exact disjoint_filter_filter (Finset.Ico_disjoint_Ico_consecutive s t u)

/-- Window start in base `b` at the `k`-th state. -/
def eA (b k : ℕ) : ℕ := wstart b (em k)

theorem eA_mono (b : ℕ) : Monotone (eA b) := fun _ _ h => wstart_mono b (em_mono h)

theorem eA_double {b k : ℕ} (hb : 2 ≤ b) (hbk : b ≤ ep (k + 1) + 6) :
    2 * eA b k ≤ eA b (k + 1) := by
  have h1 := (test_succ k).2.1.1
  have h2 := le_mul_wstart hb (em (k + 1))
  have h3 := wstart_le hb (em k)
  have h4 : b * (2 * em k + 2) ≤ b * wstart b (em (k + 1)) := by
    have : b * (2 * em k + 2) ≤ (ep (k + 1) + 6) * (2 * em k + 2) := Nat.mul_le_mul_right _ hbk
    omega
  have h5 := Nat.le_of_mul_le_mul_left h4 (by omega)
  unfold eA; omega

theorem exists_lt_eA {b : ℕ} (hb : 2 ≤ b) (N : ℕ) : ∃ s, N < eA b (s + 1) := by
  refine ⟨b * N, ?_⟩
  have h1 := le_mul_wstart hb (em (b * N + 1))
  have h2 := em_ge (b * N + 1)
  unfold eA
  by_contra h
  push Not at h
  have : b * wstart b (em (b * N + 1)) ≤ b * N := Nat.mul_le_mul_left _ h
  nlinarith

/-- A tested piece in stage `k + 1`, with level at least `P`, has small relative error. -/
theorem piece_error {k P b d n : ℕ} {x : ℝ} (hx : ∀ j, x ∈ effI j) (hk : 1 ≤ k) (hb : 2 ≤ b)
    (hbP : b ≤ P + 1) (hP : P ≤ ep (k + 1)) (hd : d < b) (hn : n < em (k + 1) + 2)
    (hlt : pS b (em k) n < pE b (em (k + 1)) n) (hn1 : 1 ≤ n) :
    |(dcnt b x d (pS b (em k) n) (pE b (em (k + 1)) n) : ℝ) -
        ((pE b (em (k + 1)) n - pS b (em k) n : ℕ) : ℝ) / b| ≤
      3 / 2 * (blen n : ℝ) / (P + 1) + 6 * (blen n : ℝ) / n := by
  set p := ep (k + 1)
  have hD1 : 1 ≤ em (k + 1) := by have := em_ge (k + 1); omega
  have hbound := dcnt_piece_bound (test_succ k).2.2.2 hb (by omega) hd hn hlt hD1 (hx (k + 1))
  -- the block index dominates the level
  have hgrow : (ep k + 2) ^ 10 ≤ em k := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    exact (test_succ j).2.1.2
  have hpk : p ≤ ep k + 1 := ep_succ_le k
  have hp10 : (p + 1) ^ 10 ≤ em k := le_trans (Nat.pow_le_pow_left (by omega) _) hgrow
  have hw : wstart b (em k) < (n + 1) ^ 3 :=
    (le_max_right _ _).trans_lt (hlt.trans_le (min_le_left _ _))
  have hmw : em k ≤ b * wstart b (em k) := le_mul_wstart hb _
  have hcube : (p + 1) ^ 3 ≤ n := by
    by_contra h
    push Not at h
    have h1 : (n + 1) ^ 3 ≤ ((p + 1) ^ 3) ^ 3 := Nat.pow_le_pow_left h _
    have h2 : (p + 1) ^ 10 < (p + 1) * (n + 1) ^ 3 := by
      calc (p + 1) ^ 10 ≤ em k := hp10
        _ ≤ b * wstart b (em k) := hmw
        _ ≤ (p + 1) * wstart b (em k) := Nat.mul_le_mul_right _ (by omega)
        _ < (p + 1) * (n + 1) ^ 3 := Nat.mul_lt_mul_of_pos_left hw (by omega)
    have h3 : (p + 1) * (n + 1) ^ 3 ≤ (p + 1) * ((p + 1) ^ 3) ^ 3 := Nat.mul_le_mul_left _ h1
    have h4 : (p + 1) * ((p + 1) ^ 3) ^ 3 = (p + 1) ^ 10 := by ring
    omega
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hblen : (n : ℝ) * n ≤ blen n := by
    have := blen_ge n; exact_mod_cast (show n * n ≤ blen n by nlinarith)
  have hcube' : ((p : ℝ) + 1) ^ 3 ≤ n := by exact_mod_cast hcube
  have hPp : (P : ℝ) ≤ p := by exact_mod_cast hP
  refine hbound.trans ?_
  have h1 : 3 / 2 * (blen n : ℝ) / (p + 1) ≤ 3 / 2 * (blen n : ℝ) / (P + 1) :=
    div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith)
  have h2 : ((p : ℝ) + 1) * (4 * ((p : ℝ) + 1) ^ 2 + 2) ≤ 6 * (blen n : ℝ) / n := by
    rw [le_div_iff₀ hn0]
    have hp1 : (1 : ℝ) ≤ p + 1 := by linarith [(Nat.cast_nonneg p : (0 : ℝ) ≤ p)]
    have : ((p : ℝ) + 1) * (4 * ((p : ℝ) + 1) ^ 2 + 2) ≤ 6 * ((p : ℝ) + 1) ^ 3 := by nlinarith
    nlinarith
  linarith

theorem effX_block_bound {b d P k₀ n : ℕ} (hb : 2 ≤ b) (hd : d < b) (hbP : b ≤ P + 1)
    (hk₀ : 1 ≤ k₀) (hlev : ∀ k, k₀ ≤ k → P ≤ ep k) (hn4 : 4 ≤ n) (hnA : eA b k₀ ≤ n ^ 3) :
    |(dcnt b effX d (n ^ 3) ((n + 1) ^ 3) : ℝ) - (blen n : ℝ) / b| ≤
      3 * (blen n : ℝ) / (P + 1) + 12 * (blen n : ℝ) / n := by
  have hx : ∀ j, effX ∈ effI j := effX_mem
  have hex := exists_lt_eA hb (n ^ 3)
  obtain ⟨s, hs1, hmin⟩ : ∃ s, n ^ 3 < eA b (s + 1) ∧ ∀ s' < s, ¬ n ^ 3 < eA b (s' + 1) :=
    ⟨Nat.find hex, Nat.find_spec hex, fun s' h => Nat.find_min hex h⟩
  have hsk : k₀ ≤ s := by
    by_contra h
    push Not at h
    have := eA_mono b (show s + 1 ≤ k₀ by omega)
    omega
  have hs0 : eA b s ≤ n ^ 3 := by
    have := hmin (s - 1) (by omega)
    rw [show s - 1 + 1 = s by omega] at this
    omega
  have hlt := cube_lt_succ_cube n
  have hnn : n ≤ n ^ 3 := by
    calc n = n ^ 1 := (pow_one n).symm
      _ ≤ n ^ 3 := Nat.pow_le_pow_right (by omega) (by norm_num)
  set e1 := min ((n + 1) ^ 3) (eA b (s + 1)) with he1
  have he1a : n ^ 3 ≤ e1 := le_min hlt.le hs1.le
  have he1b : e1 ≤ (n + 1) ^ 3 := min_le_left _ _
  rw [dcnt_Ico_add b effX d he1a he1b]
  have hblen : (blen n : ℝ) = ((e1 - n ^ 3 : ℕ) : ℝ) + (((n + 1) ^ 3 - e1 : ℕ) : ℝ) := by
    unfold blen; push_cast [Nat.cast_sub he1a, Nat.cast_sub he1b, Nat.cast_sub hlt.le]; ring
  have hA1le : eA b (s + 1) ≤ em (s + 1) + 1 := wstart_le hb _
  -- first piece: stage `s + 1`
  have hpS1 : pS b (em s) n = n ^ 3 := max_eq_left hs0
  have hpE1 : pE b (em (s + 1)) n = e1 := rfl
  have hbP' : b ≤ P + 1 := hbP
  have hP1 := hlev (s + 1) (by omega)
  have herr1 := piece_error hx (k := s) (n := n) (by omega) hb hbP hP1 hd (by omega)
    (by rw [hpS1, hpE1]; exact lt_min hlt hs1) (by omega)
  rw [hpS1, hpE1] at herr1
  -- second piece
  have herr2 : |(dcnt b effX d e1 ((n + 1) ^ 3) : ℝ) - (((n + 1) ^ 3 - e1 : ℕ) : ℝ) / b| ≤
      3 / 2 * (blen n : ℝ) / (P + 1) + 6 * (blen n : ℝ) / n := by
    have hnonneg : 0 ≤ 3 / 2 * (blen n : ℝ) / (P + 1) + 6 * (blen n : ℝ) / n := by positivity
    by_cases hcase : eA b (s + 1) < (n + 1) ^ 3
    · have he1' : e1 = eA b (s + 1) := min_eq_right hcase.le
      have hP2 := hlev (s + 1 + 1) (by omega)
      have hdbl : 2 * eA b (s + 1) ≤ eA b (s + 1 + 1) := eA_double hb (by omega)
      have h2n := cube_succ_le_two_mul hn4
      have hA2 : (n + 1) ^ 3 ≤ eA b (s + 1 + 1) := by omega
      have hA2le : eA b (s + 1 + 1) ≤ em (s + 1 + 1) + 1 := wstart_le hb _
      have hpS2 : pS b (em (s + 1)) n = e1 := by
        rw [he1']; exact max_eq_right hs1.le
      have hpE2 : pE b (em (s + 1 + 1)) n = (n + 1) ^ 3 := min_eq_left hA2
      have h := piece_error hx (k := s + 1) (n := n) (by omega) hb hbP hP2 hd (by unfold eA at hA2 hA2le; omega)
        (by rw [hpS2, hpE2, he1']; exact hcase) (by omega)
      rw [hpS2, hpE2] at h
      exact h
    · push Not at hcase
      have he1' : e1 = (n + 1) ^ 3 := min_eq_left hcase
      rw [he1']
      simp [dcnt]
      exact hnonneg
  rw [hblen]
  push_cast
  have heq : ((dcnt b effX d (n ^ 3) e1 : ℝ) + dcnt b effX d e1 ((n + 1) ^ 3)) -
      ((((e1 - n ^ 3 : ℕ) : ℝ) + (((n + 1) ^ 3 - e1 : ℕ) : ℝ)) / b) =
      ((dcnt b effX d (n ^ 3) e1 : ℝ) - ((e1 - n ^ 3 : ℕ) : ℝ) / b) +
      ((dcnt b effX d e1 ((n + 1) ^ 3) : ℝ) - (((n + 1) ^ 3 - e1 : ℕ) : ℝ) / b) := by ring
  rw [heq]
  refine (abs_add_le _ _).trans ?_
  have : 3 * (blen n : ℝ) / (P + 1) + 12 * (blen n : ℝ) / n =
      (3 / 2 * (blen n : ℝ) / (P + 1) + 6 * (blen n : ℝ) / n) +
      (3 / 2 * (blen n : ℝ) / (P + 1) + 6 * (blen n : ℝ) / n) := by ring
  rw [hblen] at this
  push_cast at this
  rw [this]
  rw [hblen] at herr1 herr2
  push_cast at herr1 herr2
  exact add_le_add herr1 herr2

/-! ### Simple normality in every base -/

theorem occurrenceCount_one_eq {b : ℕ} [NeZero b] (x : ℝ) (digit : Fin b) (N : ℕ) :
    occurrenceCount (radixDigits b x) (fun _ : Fin 1 => digit) N = dcnt b x digit.val 0 N := by
  classical
  unfold occurrenceCount dcnt
  rw [Finset.range_eq_Ico]
  congr 1
  ext j
  simp only [mem_filter, occursAt, Fin.forall_fin_one, Fin.val_zero, add_zero, Fin.ext_iff,
    radixDigits_val_eq_floor]

theorem cube_gap_littleO :
    (fun n : ℕ => (((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ)) =o[atTop] (fun n : ℕ => ((n ^ 3 : ℕ) : ℝ)) := by
  refine Asymptotics.isLittleO_iff.mpr fun c hc => ?_
  filter_upwards [eventually_ge_atTop (⌈7 / c⌉₊ + 1)] with n hn
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
  have hnc : 7 / c ≤ n := by
    have := Nat.le_ceil (7 / c)
    have : ((⌈7 / c⌉₊ : ℕ) : ℝ) + 1 ≤ n := by exact_mod_cast hn
    linarith
  have hgap : (((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ) = 3 * (n : ℝ) ^ 2 + 3 * n + 1 := blen_cast n
  simp only [hgap, Real.norm_eq_abs, Nat.cast_pow]
  rw [abs_of_nonneg (by positivity), abs_of_nonneg (by positivity)]
  have h7 : 7 ≤ c * n := by rw [div_le_iff₀ hc] at hnc; linarith
  nlinarith

theorem effX_simplyNormal {b : ℕ} (hb : 2 ≤ b) : isSimplyNormalReal b effX := by
  refine ⟨hb, fun hbz digit => ?_⟩
  set d := digit.val with hddef
  have hd : d < b := digit.isLt
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  set z : ℕ → ℂ := fun j =>
    (((if ⌊(b : ℝ) * radixOrbit b effX j⌋₊ = d then (1 : ℝ) else 0) - 1 / b : ℝ) : ℂ) with hz
  have hzb : ∀ j, ‖z j‖ ≤ 1 := by
    intro j
    simp only [hz, Complex.norm_real, Real.norm_eq_abs]
    have h1 : 1 / (b : ℝ) ≤ 1 := by rw [div_le_one hb0]; exact_mod_cast (show 1 ≤ b by omega)
    have h0 : 0 < 1 / (b : ℝ) := by positivity
    split_ifs <;> rw [abs_le] <;> constructor <;> linarith
  have hsum : ∀ s e, s ≤ e → ∑ j ∈ Ico s e, z j =
      (((dcnt b effX d s e : ℕ) : ℝ) - ((e - s : ℕ) : ℝ) / b : ℝ) := by
    intro s e hse
    simp only [hz]
    rw [← Complex.ofReal_sum, Finset.sum_sub_distrib, Finset.sum_ite, sum_const_zero, add_zero,
      sum_const, sum_const, Nat.card_Ico]
    unfold dcnt
    simp only [nsmul_eq_mul, mul_one]
    push_cast
    ring
  have hlo := schmidt_prefix_littleO_of_stages hzb (a := fun n => n ^ 3) (by simp)
    (fun m n h => Nat.pow_le_pow_left h 3) (tendsto_pow_atTop (by norm_num)) ?_ cube_gap_littleO
  · -- conclude the frequency limit
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp (Asymptotics.isLittleO_iff.mp hlo (half_pos hε))
    refine ⟨max N₀ 1, fun N hN => ?_⟩
    have h1 := hN₀ N (le_of_max_le_left hN)
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast le_of_max_le_right hN
    have hsN := hsum 0 N (Nat.zero_le N)
    rw [← Finset.range_eq_Ico] at hsN
    rw [hsN, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
      abs_of_nonneg (a := (N : ℝ)) (Nat.cast_nonneg N)] at h1
    rw [occurrenceCount_one_eq, Real.dist_eq]
    simp only [Nat.sub_zero] at h1
    have hN0 : (0 : ℝ) < N := by linarith
    have : (dcnt b effX d 0 N : ℝ) / N - 1 / b = ((dcnt b effX d 0 N : ℝ) - (N : ℝ) / b) / N := by
      field_simp
    rw [this, abs_div, abs_of_pos hN0, div_lt_iff₀ hN0]
    have : ε / 2 * N < ε * N := by nlinarith
    linarith
  · -- block cancellation
    refine Asymptotics.isLittleO_iff.mpr fun ε hε => ?_
    set P : ℕ := b + ⌈6 / ε⌉₊ with hP
    obtain ⟨k₁, hk₁⟩ := ep_eventually_ge P
    set k₀ := max k₁ 1
    have hlev : ∀ k, k₀ ≤ k → P ≤ ep k := fun k hk => hk₁ k (le_of_max_le_left hk)
    filter_upwards [eventually_ge_atTop (max (max 4 (eA b k₀)) (⌈24 / ε⌉₊ + 1))] with n hn
    have hn4 : 4 ≤ n := (le_max_left _ _).trans ((le_max_left _ _).trans hn)
    have hnA : eA b k₀ ≤ n ^ 3 := by
      have h1 : eA b k₀ ≤ n := (le_max_right _ _).trans ((le_max_left _ _).trans hn)
      have : n ≤ n ^ 3 := by
        calc n = n ^ 1 := (pow_one n).symm
          _ ≤ n ^ 3 := Nat.pow_le_pow_right (by omega) (by norm_num)
      omega
    have hbound := effX_block_bound hb hd (show b ≤ P + 1 by omega) (le_max_right _ _) hlev hn4 hnA
    show ‖∑ j ∈ Ico (n ^ 3) ((n + 1) ^ 3), z j‖ ≤ ε * ‖(((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ)‖
    rw [hsum _ _ (cube_lt_succ_cube n).le, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
      abs_of_nonneg (a := (((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ)) (Nat.cast_nonneg _)]
    have hbl : (((n + 1) ^ 3 - n ^ 3 : ℕ) : ℝ) = blen n := rfl
    rw [hbl]
    refine hbound.trans ?_
    have hB : (0 : ℝ) ≤ blen n := Nat.cast_nonneg _
    have hPε : 6 / ε ≤ P := by
      have := Nat.le_ceil (6 / ε)
      have : ((⌈6 / ε⌉₊ : ℕ) : ℝ) ≤ P := by exact_mod_cast (show ⌈6 / ε⌉₊ ≤ P by omega)
      linarith
    have hnε : 24 / ε ≤ n := by
      have := Nat.le_ceil (24 / ε)
      have h2 : ⌈24 / ε⌉₊ ≤ n := by omega
      have : ((⌈24 / ε⌉₊ : ℕ) : ℝ) ≤ n := by exact_mod_cast h2
      linarith
    have hn0 : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
    have h1 : 3 * (blen n : ℝ) / (P + 1) ≤ ε / 2 * blen n := by
      rw [div_le_iff₀ (by positivity)]
      have : 6 ≤ ε * P := by rw [div_le_iff₀ hε] at hPε; linarith
      nlinarith
    have h2 : 12 * (blen n : ℝ) / n ≤ ε / 2 * blen n := by
      rw [div_le_iff₀ hn0]
      have : 24 ≤ ε * n := by rw [div_le_iff₀ hε] at hnε; linarith
      nlinarith
    linarith

/-- **The effective R17 number is absolutely normal.** -/
theorem effX_isAbsolutelyNormal : isAbsolutelyNormal effX :=
  (isAbsolutelyNormal_iff_simplyNormal_in_all_bases effX).mpr fun _ hb => effX_simplyNormal hb

/-- **The effective R17 number is a Liouville number.** -/
theorem effX_liouville : Liouville effX :=
  liouville_of_forall_meetsLiouvilleCondition
    (irrational_of_isAbsolutelyNormal effX_isAbsolutelyNormal) effX_liouville_meets

end Normality
