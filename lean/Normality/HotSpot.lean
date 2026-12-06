module

public import Normality.GridDomination
public import Normality.FinitePrefix

@[expose] public section

namespace Normality

open Filter MeasureTheory Set
open scoped Topology

private theorem count_gridCell_eq {b : ℕ} (hb : 2 ≤ b) (x : ℝ)
    (k : ℕ) (hk : 0 < k) (j : Fin (b^k)) (N : ℕ) [NeZero b] :
    (empiricalSequenceMeasure (fun n => b^n • (x : UnitAddCircle)) N :
        Measure UnitAddCircle).real (circleGridCell (b^k) j) =
      (occurrenceCount (radixDigits b x) ((radixWordEquiv b k).symm j) N.succ : ℝ) /
        (N.succ : ℝ) := by
  classical
  have hd : 1 < b^k := one_lt_pow₀ (show 1 < b by omega) hk.ne'
  have h₀ : 0 < (b : ℝ)^k := by positivity
  have hu : 0 ≤ (j.val : ℝ) / (b : ℝ)^k := by positivity
  have hv : ((j.val : ℝ)+1) / (b : ℝ)^k ≤ 1 :=
    (div_le_one h₀).2 (by exact_mod_cast Nat.succ_le_of_lt j.isLt)
  rw [measureReal_def, empirical_apply_toReal _ _ (measurableSet_circleGridCell hd j)]
  unfold occurrenceCount
  congr 2
  apply congrArg Finset.card
  apply Finset.filter_congr
  intro n _
  rw [← radixOrbit_coe_eq_power, circleGridCell]
  simp only [Nat.cast_pow]
  rw [mem_arc_iff hu hv (radixOrbit_mem_Ico b x n), occursAt_radixDigits_iff,
    Equiv.apply_symm_apply]
  rfl

private theorem isNormalReal_of_eventually_upper {b : ℕ} (hb : 2 ≤ b)
    (x : ℝ) [NeZero b] {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      ∀ᶠ N in atTop, (occurrenceCount (radixDigits b x) w N : ℝ) / N ≤ C / (b : ℝ)^k + ε) :
    isNormalReal b x := by
  apply (isNormalReal_iff_isUniformlyDistributedCircle_power hb x).2
  apply isUniformlyDistributedCircle_of_eventuallyDominatesOrbitTests hb _ hC
  apply eventuallyDominatesOrbitTests_of_gridMass hb _ hC
  intro k hk j ε hε
  filter_upwards [(tendsto_add_atTop_nat 1).eventually
    (h k hk ((radixWordEquiv b k).symm j) ε hε)] with N hN
  rw [count_gridCell_eq hb x k hk j N]
  exact hN

private theorem ofDigits_lt_one_of_digit_ne_last {b : ℕ} (hb : 1 < b)
    (s : ℕ → Fin b) (j : ℕ) (hj : s j ≠ ⟨b-1, by omega⟩) :
    Real.ofDigits s < 1 := by
  let m : Fin b := ⟨b-1, by omega⟩
  have hcast : (m.val : ℝ) = (b : ℝ) - 1 := by
    change ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1
    rw [Nat.cast_sub (by omega), Nat.cast_one]
  have hall (i : ℕ) : Real.ofDigitsTerm s i ≤ Real.ofDigitsTerm (fun _ => m) i := by
    simpa only [Real.ofDigitsTerm, hcast] using (Real.ofDigitsTerm_le (digits := s) (n := i))
  have hv : (s j).val < m.val := by
    have hne : (s j).val ≠ m.val := fun e => hj (Fin.ext e)
    have hl := (s j).isLt
    dsimp [m] at hne ⊢
    omega
  have hstrict : Real.ofDigitsTerm s j < Real.ofDigitsTerm (fun _ => m) j := by
    unfold Real.ofDigitsTerm
    exact mul_lt_mul_of_pos_right (by exact_mod_cast hv) (by positivity)
  rw [← Real.ofDigits_const_last_eq_one' hb]
  exact Summable.tsum_lt_tsum hall hstrict Real.summable_ofDigitsTerm Real.summable_ofDigitsTerm

/-- A stream with no tail of maximal digits is recovered exactly by the
canonical expansion of its real encoding. -/
theorem radixDigits_ofDigits_eq_of_not_eventually_last {b : ℕ} (hb : 2 ≤ b) [NeZero b]
    (s : ℕ → Fin b) (h : ∀ n, ∃ j, s (n+j) ≠ ⟨b-1, by omega⟩) :
    radixDigits b (Real.ofDigits s) = s := by
  have htail (n : ℕ) : Real.ofDigits (fun i => s (n+i)) ∈ Ico (0 : ℝ) 1 := by
    obtain ⟨j, hj⟩ := h n
    exact ⟨Real.ofDigits_nonneg _, ofDigits_lt_one_of_digit_ne_last (by omega) _ j hj⟩
  have hOrbit (n : ℕ) : radixOrbit b (Real.ofDigits s) n = Real.ofDigits (fun i => s (n+i)) := by
    rw [radixOrbit, Real.ofDigits_eq_sum_add_ofDigits s n, mul_add, ← mul_assoc,
      mul_inv_cancel₀ (by positivity), one_mul, ← radixWordEquiv_prefix s n, Int.fract_natCast_add]
    simpa only [Nat.add_comm] using Int.fract_eq_self.mpr (htail n)
  funext n
  apply Fin.ext
  rw [radixDigits_val_eq_floor, hOrbit n]
  have hscaled : (b : ℝ) * Real.ofDigits (fun i => s (n+i)) =
      ((s n).val : ℝ) + Real.ofDigits (fun i => s (n+(i+1))) := by
    rw [Real.ofDigits_eq_sum_add_ofDigits _ 1, Finset.sum_range_one, Real.ofDigitsTerm,
      zero_add, pow_one, Nat.add_zero]
    have hbR : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne b)
    field_simp
  rw [hscaled]
  have hnext := htail (n+1)
  have he : (fun i : ℕ => s (n + (i + 1))) = fun i => s ((n+1)+i) := by
    funext i
    congr 1
    omega
  rw [he, add_comm, Nat.floor_add_natCast hnext.1, Nat.floor_eq_zero.mpr hnext.2, zero_add]

private theorem not_eventually_last_of_uniform_upper {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      ∀ᶠ N in atTop, (occurrenceCount s w N : ℝ) / N ≤ C / (b : ℝ)^k + ε) :
    ∀ n, ∃ j, s (n+j) ≠ ⟨b-1, by omega⟩ := by
  classical
  intro d
  by_contra! htail
  have hbR : 1 < (b : ℝ) := by exact_mod_cast (show 1 < b by omega)
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (4*C + 1) hbR
  have hkpos : 0 < k := by
    by_contra! hzero
    have he : k = 0 := by omega
    rw [he, pow_zero] at hk
    linarith
  let w : Fin k → Fin b := fun _ => ⟨b-1, by omega⟩
  have hratio : C / (b : ℝ)^k < 1/4 := (div_lt_iff₀ (by positivity)).2 (by linarith)
  have hupper := h k hkpos w (1/4) (by norm_num)
  have hbad : ∀ᶠ N : ℕ in atTop, False := by
    filter_upwards [hupper, eventually_ge_atTop (2*d+1)] with N hN hNd
    have hdrop : occurrenceCount (fun j => s (d+j)) w N = N := by
      unfold occurrenceCount
      have hall (n : ℕ) : occursAt (fun j => s (d+j)) w n :=
        fun i => htail (n+i.val)
      simp [hall]
    have hh := (abs_le.mp (abs_occurrenceCount_sub_drop_le s w d N)).1
    rw [hdrop] at hh
    have hNR : 0 < (N : ℝ) := Nat.cast_pos.mpr (by omega)
    have hnreal : (2 : ℝ) * d + 1 ≤ N := by exact_mod_cast hNd
    have hlow : (1/2 : ℝ) ≤ (occurrenceCount s w N : ℝ) / N :=
      (le_div_iff₀ hNR).2 (by linarith)
    linarith
  exact (eventually_false_iff_eq_bot.1 hbad ▸ (atTop_neBot : (atTop : Filter ℕ).NeBot)).ne rfl

/-- Piatetski–Shapiro's uniform cylinder bound for overlapping word counts,
in the eventual-upper form. One constant works for every length. -/
theorem isNormalStream_of_uniform_eventually_upper {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ k > 0, ∀ w : Fin k → Fin b, ∀ ε > (0 : ℝ),
      ∀ᶠ N in atTop, (occurrenceCount s w N : ℝ) / N ≤ C / (b : ℝ)^k + ε) :
    isNormalStream b s := by
  let : NeZero b := ⟨by omega⟩
  have he := radixDigits_ofDigits_eq_of_not_eventually_last hb s
    (not_eventually_last_of_uniform_upper hb s hC h)
  have hn : isNormalReal b (Real.ofDigits s) := isNormalReal_of_eventually_upper hb _ hC (by
    rw [he]
    exact h)
  simpa only [isNormalReal, dite_eq_left (NeZero.ne b), he] using hn

/-- The classical limsup form of the same criterion. -/
theorem isNormalStream_of_uniform_limsup {b : ℕ} (hb : 2 ≤ b)
    (s : ℕ → Fin b) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ k > 0, ∀ w : Fin k → Fin b,
      limsup (fun N : ℕ => (occurrenceCount s w N : ℝ) / N) atTop ≤ C / (b : ℝ)^k) :
    isNormalStream b s := by
  apply isNormalStream_of_uniform_eventually_upper hb s hC
  intro k hk w ε hε
  have hbound : IsBoundedUnder (· ≤ ·) (atTop : Filter ℕ)
      (fun N : ℕ => (occurrenceCount s w N : ℝ) / N) := by
    refine ⟨1, eventually_map.2 (Eventually.of_forall fun N : ℕ => ?_)⟩
    by_cases hN : N = 0
    · simp [hN]
    · exact (div_le_one (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hN))).2
        (by exact_mod_cast occurrenceCount_le_starts s w N)
  exact (eventually_lt_add_pos_of_limsup_le hbound (h k hk w) hε).mono (fun _ hN => hN.le)

end Normality
