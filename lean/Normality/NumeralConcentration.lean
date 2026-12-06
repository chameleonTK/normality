module

public import Normality.ConcatenationWindows
public import Mathlib.Probability.Moments.SubGaussian
public import Mathlib.Probability.Distributions.Uniform

@[expose] public section

namespace Normality

open MeasureTheory MeasureTheory.Measure ProbabilityTheory
open scoped ENNReal NNReal

/-- A subfamily of distinct coordinates in a finite independent sample has the
product distribution on those coordinates. -/
private theorem map_pi_injective_coordinates {ι κ A : Type*} [Fintype ι] [Fintype κ]
    [MeasurableSpace A] (μ : Measure A) [IsProbabilityMeasure μ]
    (f : ι → κ) (hf : Function.Injective f) :
    (Measure.pi (fun _ : κ => μ)).map (fun x i => x (f i)) = Measure.pi (fun _ : ι => μ) := by
  classical
  symm
  apply Measure.pi_eq
  intro s hs
  let t := Function.extend f s (fun _ => Set.univ)
  have ht (j : κ) : MeasurableSet (t j) := by
    by_cases hj : ∃ i, f i = j
    · obtain ⟨i, rfl⟩ := hj
      simpa only [t, hf.extend_apply] using hs i
    · simpa only [t, Function.extend_apply' _ _ _ hj] using MeasurableSet.univ
  have hpre : (fun (x : κ → A) i => x (f i)) ⁻¹' Set.univ.pi s = Set.univ.pi t := by
    ext x
    simp only [Set.mem_preimage, Set.mem_univ_pi]
    constructor
    · intro hx j
      by_cases hj : ∃ i, f i = j
      · obtain ⟨i, rfl⟩ := hj
        simpa only [t, hf.extend_apply] using hx i
      · simp [t, Function.extend_apply' _ _ _ hj]
    · intro hx i
      simpa only [t, hf.extend_apply] using hx (f i)
  rw [Measure.map_apply (measurable_pi_iff.mpr fun i => measurable_pi_apply (f i))
    (.univ_pi hs), hpre, Measure.pi_pi]
  have he (j : κ) : μ (t j) = Function.extend f (fun i => μ (s i)) 1 j := by
    by_cases hj : ∃ i, f i = j
    · obtain ⟨i, rfl⟩ := hj
      simp only [t, hf.extend_apply]
    · simp [t, Function.extend_apply' _ _ _ hj]
  simp_rw [he]
  exact Finset.prod_extend_one_of_injective _ hf (fun _ => Finset.mem_univ _)

private theorem map_pi_blocks {ι κ ν A : Type*} [Fintype ι] [Fintype κ] [Fintype ν]
    [Countable A] [MeasurableSpace A] [MeasurableSingletonClass A]
    (μ : Measure A) [IsProbabilityMeasure μ]
    (f : ι × κ → ν) (hf : Function.Injective f) :
    (Measure.pi (fun _ : ν => μ)).map (fun x i j => x (f (i, j))) =
      Measure.pi (fun _ : ι => Measure.pi (fun _ : κ => μ)) := by
  classical
  let curry : (ι × κ → A) → (ι → κ → A) := fun x i j => x (i, j)
  have hm : Measurable curry :=
    measurable_pi_iff.mpr fun _ => measurable_pi_iff.mpr fun _ => measurable_pi_apply _
  have hp : Measurable (fun (x : ν → A) p => x (f p)) :=
    measurable_pi_iff.mpr fun _ => measurable_pi_apply _
  change (Measure.pi (fun _ : ν => μ)).map (curry ∘ (fun x p => x (f p))) = _
  rw [← Measure.map_map hm hp, map_pi_injective_coordinates μ f hf]
  apply Measure.ext_of_singleton
  intro x
  have hpre : curry ⁻¹' {x} = {fun p : ι × κ => x p.1 p.2} := by
    ext z
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      funext p
      exact congrFun (congrFun h p.1) p.2
    · rintro rfl
      rfl
  rw [Measure.map_apply hm (measurableSet_singleton _), hpre]
  simp only [Measure.pi_singleton, Fintype.prod_prod_type]

private theorem uniformDigit_isProbability {b : ℕ} (hb : 0 < b) :
    IsProbabilityMeasure (uniformOfFinset (Finset.univ : Finset (Fin b))) := by
  constructor
  rw [Measure.uniformOfFinset_apply]
  simp only [Set.mem_univ, Finset.filter_true, Finset.card_univ, Fintype.card_fin]
  exact ENNReal.div_self (by exact_mod_cast hb.ne') (by simp)

private theorem uniformWordMeasure_eq_uniform {b m : ℕ} (hb : 0 < b) :
    (Measure.pi (fun _ : Fin m => uniformOfFinset (Finset.univ : Finset (Fin b)))) =
      uniformOfFinset (Finset.univ : Finset (Fin m → Fin b)) := by
  have : IsProbabilityMeasure (uniformOfFinset (Finset.univ : Finset (Fin b))) :=
    uniformDigit_isProbability hb
  apply Measure.ext_of_singleton
  intro x
  simp [ENNReal.inv_pow]

private theorem indicator_mean_of_block {b m k : ℕ} (hb : 0 < b)
    (f : Fin k → Fin m) (hf : Function.Injective f) (w : Fin k → Fin b) :
    let μ := Measure.pi (fun _ : Fin m => uniformOfFinset (Finset.univ : Finset (Fin b)))
    (∫ x, (if (fun j => x (f j)) = w then (1 : ℝ) else 0) ∂μ) = 1 / (b : ℝ) ^ k := by
  classical
  have : IsProbabilityMeasure (uniformOfFinset (Finset.univ : Finset (Fin b))) :=
    uniformDigit_isProbability hb
  intro μ
  let g (x : Fin m → Fin b) : Fin k → Fin b := fun j => x (f j)
  let E := g ⁻¹' {w}
  have hg : Measurable g := measurable_pi_iff.mpr fun _ => measurable_pi_apply _
  have hE : MeasurableSet E := hg (measurableSet_singleton _)
  have he : (fun x => if (fun j => x (f j)) = w then (1 : ℝ) else 0) =
      E.indicator (fun _ => (1 : ℝ)) := by
    ext x
    simp [E, g, Set.indicator]
  rw [he]
  change (∫ x, E.indicator (1 : (Fin m → Fin b) → ℝ) x ∂μ) = _
  rw [integral_indicator_one hE, measureReal_def]
  change (μ (g ⁻¹' {w})).toReal = _
  rw [← Measure.map_apply hg (measurableSet_singleton w)]
  change ((μ.map g) {w}).toReal = _
  rw [map_pi_injective_coordinates _ f hf, uniformWordMeasure_eq_uniform hb]
  simp [one_div]

/-- Two-sided Hoeffding bound for one class of disjoint windows, expressed
in terms of any independent functions taking values in the unit interval. -/
theorem measureReal_abs_centered_sum_ge_le {Ω ι : Type*}
    [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : ι → Ω → ℝ} (hi : iIndepFun X μ)
    (hm : ∀ i, Measurable (X i)) (hb : ∀ i ω, X i ω ∈ Set.Icc (0 : ℝ) 1)
    (s : Finset ι) {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ |∑ i ∈ s, (X i ω - ∫ x, X i x ∂μ)|} ≤
      2 * Real.exp (-ε ^ 2 / ((s.card : ℝ) / 2)) := by
  let Y (i : ι) (ω : Ω) := X i ω - ∫ x, X i x ∂μ
  have hY : iIndepFun Y μ :=
    hi.comp (fun i x => x - ∫ ω, X i ω ∂μ) (fun _ => measurable_id.sub_const _)
  have hsub (i : ι) : HasSubgaussianMGF (Y i) ((1 : ℝ≥0) / 4) μ := by
    have h := hasSubgaussianMGF_of_mem_Icc (hm i).aemeasurable (ae_of_all μ (hb i))
    convert h using 1
    norm_num
  have hs := HasSubgaussianMGF.sum_of_iIndepFun hY
    (s := s) (fun i _ => hsub i)
  let Z (ω : Ω) : ℝ := ∑ i ∈ s, Y i ω
  have hplus := hs.measure_ge_le hε
  have hminus := hs.neg.measure_ge_le hε
  have hparameter : 2 * (↑(∑ _ ∈ s, (1 : ℝ≥0) / 4) : ℝ) = (s.card : ℝ) / 2 := by
    simp only [Finset.sum_const, nsmul_eq_mul, NNReal.coe_mul, NNReal.coe_natCast]
    norm_num
    ring
  have hsets : {ω | ε ≤ |Z ω|} = {ω | ε ≤ Z ω} ∪ {ω | ε ≤ (-Z) ω} := by
    ext ω
    simp only [Set.mem_ofPred_eq, Set.mem_union, Pi.neg_apply, le_abs]
  change μ.real {ω | ε ≤ |Z ω|} ≤ _
  rw [hsets]
  rw [hparameter] at hplus hminus
  calc
    _ ≤ μ.real {ω | ε ≤ Z ω} + μ.real {ω | ε ≤ (-Z) ω} := measureReal_union_le _ _
    _ ≤ _ := by
      simpa only [two_mul] using add_le_add hplus hminus

private theorem measure_blockClass {ι : Type*} [Fintype ι] {b m k : ℕ} (hb : 0 < b)
    (f : ι × Fin k → Fin m) (hf : Function.Injective f) (w : Fin k → Fin b)
    {ε : ℝ} (hε : 0 ≤ ε) :
    let μ := Measure.pi (fun _ : Fin m => uniformOfFinset (Finset.univ : Finset (Fin b)))
    μ.real {x | ε ≤ |∑ i : ι, ((if (fun j => x (f (i, j))) = w then (1 : ℝ) else 0) -
      1 / (b : ℝ) ^ k)|} ≤ 2 * Real.exp (-ε ^ 2 / ((Fintype.card ι : ℝ) / 2)) := by
  classical
  let μ₀ := uniformOfFinset (Finset.univ : Finset (Fin b))
  have : IsProbabilityMeasure μ₀ := uniformDigit_isProbability hb
  intro μ
  let g (i : ι) (x : Fin m → Fin b) (j : Fin k) := x (f (i, j))
  have hmap : μ.map (fun x i => g i x) = Measure.pi (fun _ : ι =>
      Measure.pi (fun _ : Fin k => μ₀)) := map_pi_blocks μ₀ f hf
  have hgm (i : ι) : Measurable (g i) := measurable_pi_iff.mpr fun _ => measurable_pi_apply _
  have hgi : iIndepFun g μ := by
    apply (iIndepFun_iff_map_fun_eq_pi_map (fun i => (hgm i).aemeasurable)).2
    rw [hmap]
    congr 1
    funext i
    exact (map_pi_injective_coordinates μ₀ (fun j => f (i, j))
      (fun _ _ h => congrArg Prod.snd (hf h))).symm
  let hit (y : Fin k → Fin b) : ℝ := if y = w then 1 else 0
  have hi : iIndepFun (fun i x => hit (g i x)) μ :=
    hgi.comp (fun _ => hit) (fun _ => measurable_of_finite _)
  have he (i : ι) : (∫ x, hit (g i x) ∂μ) = 1 / (b : ℝ) ^ k :=
    indicator_mean_of_block hb _ (fun _ _ h => congrArg Prod.snd (hf h)) w
  simpa only [he, Finset.card_univ, hit, g] using
    measureReal_abs_centered_sum_ge_le hi (fun i => (measurable_of_finite hit).comp (hgm i))
      (fun _ x => by dsimp [hit]; split <;> norm_num) Finset.univ hε

/-- For fixed word length, atypical overlapping counts among all length-`m`
words lie in the union of the `k` disjoint-window deviation events. -/
theorem card_deviatingFiniteWords_le {b k m : ℕ} (hb : 2 ≤ b) (hk : 0 < k) (hm : k ≤ m)
    (w : Fin k → Fin b) {ε : ℝ} (hε : 0 < ε) :
    ((Finset.univ.filter fun v : Fin m → Fin b =>
      ε * (m : ℝ) ≤ |(finiteWordOccurrenceCount v w : ℝ) -
        (1 / (b : ℝ)^k) * ((m+1-k : ℕ) : ℝ)|).card : ℝ) ≤
      (2 * (k : ℝ)) * (b : ℝ)^m * Real.exp (-2 * ε^2 * (m : ℝ) / (k : ℝ)^2) := by
  classical
  let μ₀ := uniformOfFinset (Finset.univ : Finset (Fin b))
  let μ := Measure.pi (fun _ : Fin m => μ₀)
  have : IsProbabilityMeasure μ₀ := uniformDigit_isProbability (by omega)
  let : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  have hmpos : 0 < (m : ℝ) := Nat.cast_pos.mpr (hk.trans_le hm)
  have hkpos : 0 < (k : ℝ) := Nat.cast_pos.mpr hk
  let p : ℝ := 1 / (b : ℝ)^k
  let I := Fin (m+1-k)
  let phase (i : I) : Fin k := ⟨i.val % k, Nat.mod_lt _ hk⟩
  let coord (i : I) (j : Fin k) : Fin m := ⟨i.val + j.val, by
    have hi := i.isLt
    have hj := j.isLt
    omega⟩
  let Y (v : Fin m → Fin b) (i : I) : ℝ :=
    (if (fun j => v (coord i j)) = w then 1 else 0) - p
  let A (v : Fin m → Fin b) (r : Fin k) : ℝ :=
    ∑ i ∈ (Finset.univ : Finset I).filter (fun i => phase i = r), Y v i
  let δ : ℝ := ε * m / k
  let bad := {v : Fin m → Fin b | ε * (m : ℝ) ≤
    |(finiteWordOccurrenceCount v w : ℝ) - p * ((m+1-k : ℕ) : ℝ)|}
  have hsum (v : Fin m → Fin b) : (finiteWordOccurrenceCount v w : ℝ) -
      p * ((m+1-k : ℕ) : ℝ) = ∑ r : Fin k, A v r := by
    unfold A
    rw [Finset.sum_fiberwise]
    have hcardI : Fintype.card I = m+1-k := Fintype.card_fin _
    simp only [Y, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, hcardI, nsmul_eq_mul]
    rw [mul_comm p]
    congr 1
    unfold finiteWordOccurrenceCount
    rw [← Finset.sum_boole]
    refine Finset.sum_bij (fun i hi => (⟨i, Finset.mem_range.1 hi⟩ : I))
      (fun _ _ => Finset.mem_univ _) (fun _ _ _ _ h => congrArg Fin.val h)
      (fun j _ => ⟨j.val, Finset.mem_range.2 j.isLt, Fin.ext rfl⟩) ?_
    intro i hi
    have hi' := Finset.mem_range.mp hi
    have he : (∀ j : Fin k, ∃ h : i+j.val < m, v ⟨i+j.val, h⟩ = w j) ↔
        (fun j => v (coord ⟨i, hi'⟩ j)) = w := by
      constructor
      · intro h
        funext j
        obtain ⟨_, hj⟩ := h j
        exact hj
      · intro h j
        exact ⟨(coord ⟨i, hi'⟩ j).isLt, congrFun h j⟩
    simp only [he]
  have hcover : bad ⊆ ⋃ r : Fin k, {v | δ ≤ |A v r|} := by
    intro v hv
    apply Set.mem_iUnion.2
    by_contra! h
    have hbound := (Finset.abs_sum_le_sum_abs (fun r : Fin k => A v r) Finset.univ)
    have ht : (∑ r : Fin k, |A v r|) < ∑ _r : Fin k, δ := by
      apply Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty
      exact fun r _ => lt_of_not_ge (h r)
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at ht
    have hδ : (k : ℝ) * δ = ε * m := by dsimp [δ]; field_simp
    rw [hδ] at ht
    change ε * (m : ℝ) ≤ _ at hv
    rw [hsum] at hv
    exact (hbound.trans_lt ht).not_ge hv
  have hprob (r : Fin k) : μ.real {v | δ ≤ |A v r|} ≤
      2 * Real.exp (-2 * ε^2 * (m : ℝ) / (k : ℝ)^2) := by
    let s := (Finset.univ : Finset I).filter (fun i => phase i = r)
    by_cases hsempty : s.Nonempty
    · let f (ij : s × Fin k) := coord ij.1.val ij.2
      have hf : Function.Injective f := by
        intro ⟨i, j⟩ ⟨i', j'⟩ he
        have hval : i.val.val + j.val = i'.val.val + j'.val := congrArg Fin.val he
        have hr := congrArg Fin.val ((Finset.mem_filter.1 i.prop).2.trans
          (Finset.mem_filter.1 i'.prop).2.symm)
        change i.val.val % k = i'.val.val % k at hr
        have hj := j.isLt
        have hj' := j'.isLt
        have hdecomp := Nat.div_add_mod i.val.val k
        have hdecomp' := Nat.div_add_mod i'.val.val k
        have hdq : i.val.val / k = i'.val.val / k := by
          by_contra hne
          rcases lt_or_gt_of_ne hne with hl | hl
          · have h := Nat.mul_le_mul_left k (Nat.succ_le_of_lt hl)
            rw [Nat.mul_succ] at h
            omega
          · have h := Nat.mul_le_mul_left k (Nat.succ_le_of_lt hl)
            rw [Nat.mul_succ] at h
            omega
        have hii : i.val.val = i'.val.val := by rw [hdq, hr] at hdecomp; omega
        have hjj : j.val = j'.val := by omega
        exact Prod.ext (Subtype.ext (Fin.ext hii)) (Fin.ext hjj)
      have hδpos : 0 < δ := by dsimp [δ]; positivity
      have hclass := measure_blockClass (by omega : 0 < b) f hf w hδpos.le
      have heq (v : Fin m → Fin b) :
          (∑ i : s, ((if (fun j => v (f (i, j))) = w then (1 : ℝ) else 0) - p)) = A v r := by
        change (∑ i : s, Y v i.val) = _
        exact Finset.sum_coe_sort s (Y v)
      change μ.real {x | δ ≤ |∑ i : s, ((if (fun j => x (f (i, j))) = w then (1 : ℝ) else 0) - p)|}
        ≤ _ at hclass
      simp only [heq, Fintype.card_coe] at hclass
      apply hclass.trans
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by norm_num)
      have hspos : 0 < (s.card : ℝ) := by exact_mod_cast hsempty.card_pos
      have hsm : (s.card : ℝ) ≤ (m : ℝ) := by
        exact_mod_cast (Finset.card_filter_le _ _).trans (by simp [I]; omega)
      dsimp [δ]
      rw [div_pow, neg_div, show -2 * ε^2 * (m : ℝ) / (k : ℝ)^2 =
        -(2 * ε^2 * (m : ℝ) / (k : ℝ)^2) by ring, neg_le_neg_iff]
      apply (le_div_iff₀ (by positivity : 0 < (s.card : ℝ) / 2)).2
      field_simp [hkpos.ne']
      nlinarith [mul_nonneg (sq_nonneg ε) (mul_nonneg hmpos.le (sub_nonneg.mpr hsm))]
    · have hs : s = ∅ := Finset.not_nonempty_iff_eq_empty.mp hsempty
      have he : {v | δ ≤ |A v r|} = ∅ := by
        have hδ : 0 < δ := by dsimp [δ]; positivity
        ext v
        change (δ ≤ |∑ i ∈ s, Y v i|) ↔ False
        simp [hs, hδ.not_ge]
      rw [he, measureReal_empty]
      positivity
  have htail : μ.real bad ≤ (2 * (k : ℝ)) *
      Real.exp (-2 * ε^2 * (m : ℝ) / (k : ℝ)^2) := by
    calc
      _ ≤ μ.real (⋃ r : Fin k, {v | δ ≤ |A v r|}) := measureReal_mono hcover
      _ ≤ ∑ r : Fin k, μ.real {v | δ ≤ |A v r|} := measureReal_iUnion_fintype_le _
      _ ≤ ∑ _r : Fin k, 2 * Real.exp (-2 * ε^2 * (m : ℝ) / (k : ℝ)^2) :=
        Finset.sum_le_sum (fun r _ => hprob r)
      _ = _ := by simp; ring
  change (Measure.pi (fun _ : Fin m => μ₀)).real bad ≤ _ at htail
  rw [uniformWordMeasure_eq_uniform (by omega : 0 < b), measureReal_def,
    Measure.uniformOfFinset_apply, ENNReal.toReal_div] at htail
  simp only [ENNReal.toReal_natCast, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
    Nat.cast_pow] at htail
  have hfin := (div_le_iff₀ (show 0 < (b : ℝ)^m by positivity)).1 htail
  simpa only [bad, Set.mem_ofPred_eq, p, mul_right_comm] using hfin

end Normality
