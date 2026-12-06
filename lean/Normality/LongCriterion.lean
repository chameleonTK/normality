module

public import Normality.GroupedDigits
public import Normality.OneSided

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

/-- Starts at phase `r` fit entirely inside an aligned group of length
`r + k + t` precisely when the group extends the middle word by a
prefix of length `r` and a suffix of length `t`. -/
theorem groupedPhaseCount_eq_sum_extensions {b k : ℕ} (s : ℕ → Fin b)
    (w : Fin k → Fin b) (r t N : ℕ) :
    (∑ n ∈ Finset.range N, if occursAt s w ((r+k+t)*n+r) then 1 else 0) =
      ∑ p : (Fin r → Fin b) × (Fin t → Fin b), ∑ n ∈ Finset.range N,
        if occursAt s (Fin.append (Fin.append p.1 w) p.2) ((r+k+t)*n) then 1 else 0 := by
  let m := r+k+t
  let leftWord (n : ℕ) (i : Fin r) := s (m*n+i.val)
  let rightWord (n : ℕ) (i : Fin t) := s (m*n+(r+k+i.val))
  let S := (Finset.range N).filter (fun n => occursAt s w (m*n+r))
  have h := Finset.card_eq_sum_card_fiberwise
    (f := fun n => (leftWord n, rightWord n)) (s := S) (t := Finset.univ) (by simp)
  rw [← Finset.sum_filter]
  change (∑ _ ∈ S, (1 : ℕ)) = _
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one]
  rw [h]
  apply Finset.sum_congr rfl
  intro p _
  rcases p with ⟨u, v⟩
  rw [← Finset.sum_filter]
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one]
  apply congrArg Finset.card
  ext n
  simp only [S, m, Finset.mem_filter, Prod.mk.injEq, occursAt, Fin.forall_fin_add,
    Fin.append_left, Fin.append_right, Fin.val_castAdd, Fin.val_natAdd, leftWord, rightWord,
    funext_iff, Nat.add_assoc]
  tauto

/-- A one-digit count in the power base equals the aligned count of
the corresponding whole group in the original base. -/
theorem count_powerDigit_eq_aligned {b m : ℕ} [NeZero b] [NeZero (b^m)]
    (x : ℝ) (v : Fin m → Fin b) (N : ℕ) :
    occurrenceCount (radixDigits (b^m) x) (fun _ : Fin 1 => radixWordEquiv b m v) N =
      ∑ n ∈ Finset.range N, if occursAt (radixDigits b x) v (m*n) then 1 else 0 := by
  rw [occurrenceCount_eq_sum_indicator]
  apply Finset.sum_congr rfl
  intro n _
  have he : occursAt (radixDigits (b^m) x) (fun _ : Fin 1 => radixWordEquiv b m v) n ↔
      radixDigits (b^m) x n = radixWordEquiv b m v := by
    simp only [occursAt, Fin.forall_fin_one, Fin.val_zero, add_zero]
  rw [he, ← occursAt_aligned_iff_powerDigit]

/-- For a simply normal power base, every fixed internal phase
has the expected frequency of the given shorter word. -/
theorem tendsto_groupedPhaseFrequency_of_simplyNormal {b k : ℕ} (hb : 2 ≤ b)
    (x : ℝ) (w : Fin k → Fin b) (r t : ℕ) (hn : isSimplyNormalReal (b^(r+k+t)) x) :
    Tendsto (fun N : ℕ => ((∑ n ∈ Finset.range N,
      if occursAt (@radixDigits b ⟨by omega⟩ x) w ((r+k+t)*n+r) then 1 else 0 : ℕ) : ℝ) /
      (N : ℝ)) atTop (𝓝 (1 / (b : ℝ)^k)) := by
  let m := r+k+t
  let : NeZero b := ⟨by omega⟩
  let hd : NeZero (b^m) := ⟨pow_ne_zero _ (by omega)⟩
  have hlim := tendsto_finsetSum (Finset.univ : Finset ((Fin r → Fin b) × (Fin t → Fin b)))
    (fun p _ => hn.2 hd (radixWordEquiv b m (Fin.append (Fin.append p.1 w) p.2)))
  have htarget : (∑ _ : (Fin r → Fin b) × (Fin t → Fin b), 1 / (↑(b^m) : ℝ)) =
      1 / (b : ℝ)^k := by
    dsimp [m]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fun,
      Fintype.card_fin, nsmul_eq_mul, Nat.cast_mul, Nat.cast_pow, pow_add]
    field_simp
  rw [htarget] at hlim
  dsimp only [m] at hlim
  simpa only [groupedPhaseCount_eq_sum_extensions, Nat.cast_sum, Finset.sum_div,
    count_powerDigit_eq_aligned] using hlim

/-- The last completed whole-group cutoff tends to infinity, and its
ratio to the original prefix tends to one. -/
private theorem tendsto_groupCutoff (m : ℕ) (hm : 0 < m) :
    Tendsto (fun N : ℕ => N / m) atTop atTop ∧
    Tendsto (fun N : ℕ => (↑(m * (N/m)) : ℝ) / (N : ℝ)) atTop (𝓝 1) := by
  constructor
  · apply tendsto_atTop.2
    intro k
    filter_upwards [eventually_ge_atTop (k*m)] with N hN
    exact (Nat.le_div_iff_mul_le hm).2 hN
  · have hrem : Tendsto (fun N : ℕ => (↑(N % m) : ℝ) / (N : ℝ)) atTop (𝓝 0) := by
      have hbound : Tendsto (fun N : ℕ => (m : ℝ) / (N : ℝ)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
      refine squeeze_zero (fun _ => by positivity) (fun N => ?_) hbound
      exact div_le_div_of_nonneg_right (by exact_mod_cast (Nat.mod_lt N hm).le)
        (Nat.cast_nonneg N)
    have hc : Tendsto (fun _ : ℕ => (1 : ℝ)) atTop (𝓝 1) := tendsto_const_nhds
    have h := hc.sub hrem
    simp only [sub_zero] at h
    apply h.congr'
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
    have he : (↑(m * (N/m)) : ℝ) + (↑(N%m) : ℝ) = N := by
      exact_mod_cast (show m*(N/m) + N%m = N by rw [add_comm, Nat.mod_add_div])
    apply (eq_div_iff (Nat.cast_ne_zero.mpr hN.ne')).2
    rw [sub_mul, one_mul, div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr hN.ne')]
    linarith

/-- Every phase that fits inside a whole group contributes its expected
frequency. The other phases can only increase the count. -/
theorem eventually_lower_of_simplyNormal_basePow {b k m : ℕ} [NeZero b]
    (hb : 2 ≤ b) (hk : 0 < k) (hkm : k ≤ m) (x : ℝ) (w : Fin k → Fin b)
    (hn : isSimplyNormalReal (b^m) x) {a : ℝ}
    (ha : a < (((m+1-k : ℕ) : ℝ) * (1 / (b : ℝ)^k) / (m : ℝ))) :
    ∀ᶠ N : ℕ in atTop, a ≤ (occurrenceCount (radixDigits b x) w N : ℝ) / (N : ℝ) := by
  have hm := hk.trans_le hkm
  let q : ℝ := 1 / (b : ℝ)^k
  let s := radixDigits b x
  let A (J : ℕ) : ℕ := ∑ r ∈ Finset.range (m+1-k), ∑ n ∈ Finset.range J,
    (if occursAt s w (m*n+r) then 1 else 0)
  have hphase (r) (hr : r ∈ Finset.range (m+1-k)) :
      Tendsto (fun J : ℕ => (↑(∑ n ∈ Finset.range J,
        if occursAt s w (m*n+r) then 1 else 0 : ℕ) : ℝ) / (J : ℝ)) atTop (𝓝 q) := by
    have hrk : r+k ≤ m := by have := Finset.mem_range.1 hr; omega
    obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hrk
    exact tendsto_groupedPhaseFrequency_of_simplyNormal hb x w r t hn
  have hA : Tendsto (fun J : ℕ => (A J : ℝ) / (J : ℝ)) atTop (𝓝 ((m+1-k : ℕ) * q)) := by
    simpa only [A, Nat.cast_sum, Finset.sum_div, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      using tendsto_finsetSum (Finset.range (m+1-k)) hphase
  have hA' : Tendsto (fun J : ℕ => (A J : ℝ) / (↑(m*J) : ℝ)) atTop
      (𝓝 (((m+1-k : ℕ) : ℝ) * q / (m : ℝ))) := by
    simpa only [Nat.cast_mul, div_div, mul_comm] using hA.div_const (m : ℝ)
  obtain ⟨hJ, hratio⟩ := tendsto_groupCutoff m hm
  have htotal : Tendsto (fun N : ℕ => (A (N/m) : ℝ) / (N : ℝ)) atTop
      (𝓝 (((m+1-k : ℕ) : ℝ) * q / (m : ℝ))) := by
    have ht := (hA'.comp hJ).mul hratio
    simp only [mul_one, Function.comp_def] at ht
    apply ht.congr'
    filter_upwards [hJ.eventually (eventually_gt_atTop (0 : ℕ))] with N hN
    rw [← mul_div_assoc, div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr (Nat.mul_ne_zero hm.ne' hN.ne'))]
  filter_upwards [(tendsto_order.1 htotal).1 _ ha] with N hN
  apply hN.le.trans
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  exact_mod_cast calc
    A (N/m) ≤ occurrenceCount s w (m*(N/m)) := by
      rw [occurrenceCount_grouped_phases]
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · exact Finset.range_mono (by omega)
      · exact fun _ _ _ => Nat.zero_le _
    _ ≤ occurrenceCount s w N := occurrenceCount_mono s w
      (by simpa only [Nat.mul_comm m] using Nat.div_mul_le_self N m)

/-- Long's implication from simple normality in an unbounded set of
positive powers to normality in the original base. -/
theorem isNormalReal_of_cofinal_simplyNormal_basePowers {b : ℕ} (hb : 2 ≤ b)
    (x : ℝ) (L : Set ℕ)
    (hL : ∀ a : ℕ, ∃ m ∈ L, a ≤ m)
    (hn : ∀ m ∈ L, 0 < m → isSimplyNormalReal (b^m) x) :
    isNormalReal b x := by
  let hb0 : NeZero b := ⟨by omega⟩
  rw [isNormalReal, dite_eq_left hb0.out]
  apply isNormalStream_of_eventually_lower hb
  intro k hk w ε hε
  obtain ⟨a, ha⟩ := exists_nat_gt ((k : ℝ) / ε)
  obtain ⟨m, hmL, ham⟩ := hL (max k a)
  have hkm : k ≤ m := (le_max_left _ _).trans ham
  have hm : 0 < m := hk.trans_le hkm
  have hme : (k : ℝ) < (m : ℝ) * ε :=
    (div_lt_iff₀ hε).1 (ha.trans_le (by exact_mod_cast (le_max_right k a).trans ham))
  let q : ℝ := 1 / (b : ℝ)^k
  have hq : 0 ≤ q := by dsimp [q]; positivity
  have hq1 : q ≤ 1 := by
    apply div_le_one_of_le₀ _ (by positivity)
    exact one_le_pow₀ (by exact_mod_cast (show 1 ≤ b by omega))
  apply eventually_lower_of_simplyNormal_basePow hb hk hkm x w (hn m hmL hm)
  apply (lt_div_iff₀ (by positivity : 0 < (m : ℝ))).2
  change (q - ε) * (m : ℝ) < ((m+1-k : ℕ) : ℝ) * q
  push_cast [Nat.cast_sub (show k ≤ m+1 by omega)]
  nlinarith [mul_le_mul_of_nonneg_left hq1 (show 0 ≤ (k : ℝ) by positivity)]

/-- Long's characterization using an unbounded set of positive powers. -/
theorem isNormalReal_iff_cofinal_simplyNormal_basePowers {b : ℕ} (hb : 2 ≤ b)
    (x : ℝ) (L : Set ℕ) (hL : ∀ a : ℕ, ∃ m ∈ L, a ≤ m) :
    isNormalReal b x ↔ ∀ m ∈ L, 0 < m → isSimplyNormalReal (b^m) x :=
  ⟨fun h _ _ hm => IsNormalReal.simplyNormal_basePow h hm,
    isNormalReal_of_cofinal_simplyNormal_basePowers hb x L hL⟩

/-- Simple normality descends from any positive power of the base. -/
theorem isSimplyNormalReal_of_basePow {b m : ℕ} (hb : 2 ≤ b) (hm : 0 < m)
    (x : ℝ) (hn : isSimplyNormalReal (b^m) x) : isSimplyNormalReal b x := by
  refine ⟨hb, fun hb0 digit => ?_⟩
  let s := @radixDigits b hb0 x
  have hall := tendsto_of_finite_lower_estimates
    (fun (w : Fin 1 → Fin b) N => (occurrenceCount s w N : ℝ) / (N : ℝ))
    (fun _ => 1 / (b : ℝ)) (by
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
        pow_one, nsmul_eq_mul]
      field_simp)
    (by
      filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
      exact sum_wordFrequency s 1 hN)
  apply hall _ (fun _ => digit)
  intro w ε hε
  apply eventually_lower_of_simplyNormal_basePow hb Nat.one_pos hm x w hn
  simp only [Nat.add_sub_cancel, pow_one]
  rw [mul_div_cancel_left₀ _ (by positivity : (m : ℝ) ≠ 0)]
  exact sub_lt_self _ hε

end Normality
