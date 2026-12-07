module

public import Normality.BasePrescription
public import Normality.FinitePrefix
public import Normality.GroupedDigits

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- A fixed digit cannot have its uniform limiting frequency if it is
absent from intervals that occupy a positive fraction of arbitrarily
long prefixes. The left endpoints need not tend to infinity. -/
theorem not_tendsto_digit_frequency_of_omitted_intervals
    {b : ℕ} (hb : 2 ≤ b) (s : ℕ → Fin b) (d : Fin b) (A B : ℕ → ℕ)
    {δ : ℝ} (hδ : 0 < δ) (hB : Tendsto B atTop atTop)
    (hsize : ∀ᶠ i in atTop, δ*(B i : ℝ) ≤ (B i : ℝ)-(A i : ℝ))
    (homit : ∀ᶠ i in atTop, ∀ j, A i ≤ j → j < B i → s j ≠ d) :
    ¬ Tendsto (fun N : ℕ => (occurrenceCount s (fun _ : Fin 1 => d) N : ℝ)/(N : ℝ))
      atTop (𝓝 (1/(b : ℝ))) := by
  classical
  intro hfreq
  let w : Fin 1 → Fin b := fun _ => d
  let C (n : ℕ) := occurrenceCount s w n
  let p : ℝ := 1/(b : ℝ)
  let ε := p*δ/4
  have hp : 0 < p := by
    have : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
    dsimp [p]
    positivity
  have hε : 0 < ε := by dsimp [ε]; positivity
  obtain ⟨L, hL⟩ := Metric.tendsto_atTop.mp hfreq ε hε
  have hbound (n : ℕ) (hn : L ≤ n) (hn' : 0 < n) :
      (p-ε)*(n : ℝ) < (C n : ℝ) ∧ (C n : ℝ) < (p+ε)*(n : ℝ) := by
    have h := hL n hn
    change dist ((C n : ℝ)/(n : ℝ)) p < ε at h
    rw [Real.dist_eq, abs_lt] at h
    have hnR : (0 : ℝ) < n := by exact_mod_cast hn'
    exact ⟨(lt_div_iff₀ hnR).mp (by linarith [h.1]), (div_lt_iff₀ hnR).mp (by linarith [h.2])⟩
  have hupper (n : ℕ) : (C n : ℝ) ≤ (p+ε)*(n : ℝ)+(L : ℝ) := by
    by_cases hn : L ≤ n ∧ 0 < n
    · exact (hbound n hn.1 hn.2).2.le.trans (le_add_of_nonneg_right (Nat.cast_nonneg _))
    · have hn' : n ≤ L := by omega
      have hc : (C n : ℝ) ≤ (L : ℝ) := by
        exact_mod_cast (occurrenceCount_le_starts s w n).trans hn'
      exact hc.trans (le_add_of_nonneg_left (by positivity))
  obtain ⟨Q : ℕ, hQ⟩ := exists_nat_gt (2 * (L : ℝ)/(p*δ))
  have hQ' : (L : ℝ) < (p*δ/2)*(Q : ℝ) := by
    have h := (div_lt_iff₀ (mul_pos hp hδ)).mp hQ
    linarith
  obtain ⟨i, hiL, hiQ, hisize, hiomit⟩ :=
    ((hB.eventually_ge_atTop (max L 1)).and ((hB.eventually_ge_atTop Q).and
      (hsize.and homit))).exists
  have hiAB : (A i : ℝ) ≤ B i := by nlinarith [mul_nonneg hδ.le (Nat.cast_nonneg (B i))]
  have hiAB' : A i ≤ B i := by exact_mod_cast hiAB
  have hC : C (B i) = C (A i) := by
    have hzero : occurrenceCount (fun j => s (A i+j)) w (B i-A i) = 0 := by
      unfold occurrenceCount
      rw [Finset.filter_false_of_mem]
      · simp
      · intro j hj hocc
        have hj' := Finset.mem_range.mp hj
        exact hiomit (A i+j) (by omega) (by omega)
          (by simpa only [w, Fin.val_zero, Nat.add_zero] using hocc (0 : Fin 1))
    have he := occurrenceCount_add_prefix s w (A i) (B i-A i)
    rw [Nat.add_sub_of_le hiAB', hzero, Nat.add_zero] at he
    exact he
  have hlow := (hbound (B i) ((le_max_left _ _).trans hiL) ((le_max_right _ _).trans hiL)).1
  rw [hC] at hlow
  have hsmall : (L : ℝ) < (p*δ/2)*(B i : ℝ) := hQ'.trans_le
    (mul_le_mul_of_nonneg_left (by exact_mod_cast hiQ) (by positivity))
  have hdiff := mul_le_mul_of_nonneg_left hisize hp.le
  have hab := mul_le_mul_of_nonneg_left hiAB hε.le
  have he : ε*(B i : ℝ) = (p*δ/4)*(B i : ℝ) := rfl
  linarith [hupper (A i)]

/-- Positive-density intervals omitting a fixed digit obstruct even simple
normality of a real with the specified canonical digits. -/
theorem not_isSimplyNormalReal_of_omitted_intervals {b : ℕ} [NeZero b] (hb : 2 ≤ b)
    (x : ℝ) (d : Fin b) (A B : ℕ → ℕ)
    {δ : ℝ} (hδ : 0 < δ) (hB : Tendsto B atTop atTop)
    (hsize : ∀ᶠ i in atTop, δ*(B i : ℝ) ≤ (B i : ℝ)-(A i : ℝ))
    (homit : ∀ᶠ i in atTop, ∀ j, A i ≤ j → j < B i → radixDigits b x j ≠ d) :
    ¬ isSimplyNormalReal b x := by
  intro hn
  exact not_tendsto_digit_frequency_of_omitted_intervals hb (radixDigits b x) d A B hδ hB hsize homit
    (hn.2 (inferInstance : NeZero b) d)

/-- The omitted-digit obstruction also rules out full normality. -/
theorem not_isNormalReal_of_omitted_intervals {b : ℕ} [NeZero b] (hb : 2 ≤ b)
    (x : ℝ) (d : Fin b) (A B : ℕ → ℕ)
    {δ : ℝ} (hδ : 0 < δ) (hB : Tendsto B atTop atTop)
    (hsize : ∀ᶠ i in atTop, δ*(B i : ℝ) ≤ (B i : ℝ)-(A i : ℝ))
    (homit : ∀ᶠ i in atTop, ∀ j, A i ≤ j → j < B i → radixDigits b x j ≠ d) :
    ¬ isNormalReal b x := by
  intro hn
  apply not_isSimplyNormalReal_of_omitted_intervals hb x d A B hδ hB hsize homit
  simpa only [pow_one] using IsNormalReal.simplyNormal_basePow (b := b) (m := 1) hn Nat.one_pos

/-- For a saturated target spectrum it suffices to check one representative
of each common-power class. -/
theorem normalBaseSpectrum_eq_of_commonPower_representatives (x : ℝ) (T R : Set RadixBase)
    (hT : ∀ {a b : RadixBase}, commonBasePower a b → (a ∈ T ↔ b ∈ T))
    (hR : ∀ a : RadixBase, ∃ b ∈ R, commonBasePower a b)
    (hcheck : ∀ b ∈ R, b ∈ normalBaseSpectrum x ↔ b ∈ T) :
    normalBaseSpectrum x = T := by
  ext a
  obtain ⟨b, hb, hab⟩ := hR a
  exact (normalBaseSpectrum_saturated x hab).trans ((hcheck b hb).trans (hT hab).symm)

/-- Every common-power class has a representative at least three, so the
binary alphabet can be avoided when checking a saturated spectrum. -/
theorem normalBaseSpectrum_eq_of_ge_three (x : ℝ) (T : Set RadixBase)
    (hT : ∀ {a b : RadixBase}, commonBasePower a b → (a ∈ T ↔ b ∈ T))
    (hcheck : ∀ b : RadixBase, 3 ≤ b.val → (b ∈ normalBaseSpectrum x ↔ b ∈ T)) :
    normalBaseSpectrum x = T := by
  apply normalBaseSpectrum_eq_of_commonPower_representatives x T {b | 3 ≤ b.val} hT _ hcheck
  intro a
  have ha := a.property
  let b : RadixBase := ⟨a.val^2, by nlinarith⟩
  exact ⟨b, by change 3 ≤ a.val^2; nlinarith, 2, 1, by decide, by decide, (pow_one _).symm⟩


/-- Two fractional parts in the same half-open radix cell have the same
canonical digits throughout its prefix. -/
theorem radixDigits_prefix_eq_of_same_radixInterval {b k : ℕ} [NeZero b]
    (x y : ℝ) (a : Fin (b^k)) (hx : radixOrbit b x 0 ∈ radixInterval b k a)
    (hy : radixOrbit b y 0 ∈ radixInterval b k a) {j : ℕ} (hj : j < k) :
    radixDigits b x j = radixDigits b y j := by
  let w : Fin k → Fin b := (radixWordEquiv b k).symm a
  have hword : radixWordEquiv b k w = a := (radixWordEquiv b k).apply_symm_apply a
  have hox : occursAt (radixDigits b x) w 0 :=
    (occursAt_radixDigits_iff x w 0).mpr (hword.symm ▸ hx)
  have hoy : occursAt (radixDigits b y) w 0 :=
    (occursAt_radixDigits_iff y w 0).mpr (hword.symm ▸ hy)
  simpa only [Nat.zero_add] using (hox ⟨j, hj⟩).trans (hoy ⟨j, hj⟩).symm


/-- A finite word placed in the base-adic extension interval after position
m is read at that position in every real in the interval. -/
theorem occursAt_of_mem_radix_extension_interval {b k : ℕ} [NeZero b]
    (w : Fin k → Fin b) (m : ℕ) (a : ℤ) (x : ℝ)
    (hx : x ∈ Set.Ico
      ((a : ℝ)/(b : ℝ)^m + ((radixWordEquiv b k w).val : ℝ)/(b : ℝ)^(m+k))
      ((a : ℝ)/(b : ℝ)^m + (((radixWordEquiv b k w).val : ℝ)+1)/(b : ℝ)^(m+k))) :
    occursAt (radixDigits b x) w m := by
  let z : ℝ := (b : ℝ)^m*x-(a : ℝ)
  let c := radixWordEquiv b k w
  have hb : (0 : ℝ) < b := by exact_mod_cast NeZero.pos b
  have hm : 0 < (b : ℝ)^m := pow_pos hb _
  have hk : 0 < (b : ℝ)^k := pow_pos hb _
  have he (v : ℝ) : (a : ℝ)/(b : ℝ)^m + v/(b : ℝ)^(m+k) =
      ((a : ℝ) + v/(b : ℝ)^k)/(b : ℝ)^m := by
    rw [add_div, div_div, ← pow_add, Nat.add_comm k m]
  rw [Set.mem_Ico, he, he, div_le_iff₀ hm, lt_div_iff₀ hm, mul_comm x] at hx
  have hz : z ∈ radixInterval b k c := by
    change ((c.val : ℝ)/(b : ℝ)^k ≤ z) ∧ (z < ((c.val : ℝ)+1)/(b : ℝ)^k)
    dsimp [z]
    exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
  have hz' : z ∈ Set.Ico (0 : ℝ) 1 := by
    have hc : (c.val : ℝ)+1 ≤ (b : ℝ)^k := by exact_mod_cast Nat.succ_le_of_lt c.isLt
    exact ⟨(div_nonneg (Nat.cast_nonneg _) hk.le).trans hz.1,
      hz.2.trans_le ((div_le_one hk).mpr hc)⟩
  apply (occursAt_radixDigits_iff x w m).mpr
  rw [radixOrbit, ← Int.fract_sub_intCast _ a, show (b : ℝ)^m*x-(a : ℝ) = z from rfl,
    Int.fract_eq_self.mpr hz']
  exact hz

end Normality
