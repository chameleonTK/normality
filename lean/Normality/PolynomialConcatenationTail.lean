module

public import Normality.ConcatenationAggregate
public import Normality.PolynomialNumeralGrowth

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- Dropping an integral number of complete numerals is exactly dropping
the corresponding digit prefix. -/
theorem concatenateWords_tail {b : ℕ} (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (word : ∀ i, Fin (length i) → Fin b) (m n : ℕ) :
    concatenateWords length hlen word (concatenationCutoff length m+n) =
      concatenateWords (fun i => length (m+i)) (fun i => hlen (m+i))
        (fun i => word (m+i)) n := by
  let len (i : ℕ) := length (m+i)
  let i := concatenationTermIndex len (fun i => hlen (m+i)) n
  obtain ⟨hl, hh⟩ := concatenationTermIndex_spec len (fun i => hlen (m+i)) n
  change concatenationCutoff len i ≤ n at hl
  change n < concatenationCutoff len (i+1) at hh
  let j : Fin (len i) := ⟨n-concatenationCutoff len i, by
    rw [show concatenationCutoff len (i+1) = concatenationCutoff len i+len i from
      Finset.sum_range_succ _ _] at hh
    omega⟩
  have hn : n = concatenationCutoff len i+j.val := by
    dsimp [j]
    omega
  have hcut : concatenationCutoff length (m+i) =
      concatenationCutoff length m+concatenationCutoff len i := by
    exact Finset.sum_range_add _ _ _
  rw [hn, concatenateWords_apply]
  rw [show concatenationCutoff length m+(concatenationCutoff len i+j.val) =
      concatenationCutoff length (m+i)+j.val by omega, concatenateWords_apply]

/-- The increasing tail of the positive integer sequence of values of
a nonconstant polynomial also has an eventual polynomial upper bound. -/
theorem polynomialNumeral_strictMono_growth_tail
    (P : Polynomial ℝ) (hdeg : 0 < P.degree) (a : ℕ → ℕ)
    (ha : ∀ i, 0 < a i) (hP : ∀ i : ℕ, P.eval ((i : ℝ)+1) = a i) :
    ∃ M : ℕ, StrictMono (fun i => a (M+i)) ∧
      ∀ᶠ i : ℕ in atTop, (a (M+i) : ℝ) ≤ ((i : ℝ)+1)^(2*(P.natDegree+1)) := by
  obtain ⟨R, hR⟩ := polynomial_strictMonoOn_tail_of_natEval_pos P hdeg (fun n =>
    by rw [hP]; exact_mod_cast ha n)
  obtain ⟨M, hM⟩ := exists_nat_ge R
  refine ⟨M, ?_, ?_⟩
  · intro i j hij
    have hge (n : ℕ) : R ≤ ((M+n : ℕ) : ℝ)+1 :=
      hM.trans (by push_cast; linarith [Nat.cast_nonneg (α := ℝ) n])
    have he := hR (hge i) (hge j) (show ((M+i : ℕ) : ℝ)+1 < ((M+j : ℕ) : ℝ)+1 by
      push_cast
      linarith [show (i : ℝ) < j by exact_mod_cast hij])
    dsimp only at he
    rw [hP, hP] at he
    exact_mod_cast he
  have ht : Tendsto (fun i : ℕ => M+i) atTop atTop := by
    simpa only [Nat.add_comm] using tendsto_add_atTop_nat M
  filter_upwards [ht.eventually (polynomial_natEval_eventually_le_pow P),
    eventually_ge_atTop (max M 1)] with i hi hi'
  have hMi : (M : ℝ) ≤ i := by exact_mod_cast (le_max_left _ _).trans hi'
  have h1i : (1 : ℝ) ≤ i := by exact_mod_cast (le_max_right _ _).trans hi'
  rw [hP] at hi
  refine hi.trans ?_
  rw [pow_mul]
  apply pow_le_pow_left₀ (by positivity)
  push_cast
  nlinarith [mul_nonneg (sub_nonneg.mpr h1i) (show (0 : ℝ) ≤ i by positivity)]

/-- Removing finitely many summands preserves an aggregate frequency
limit when the denominator is a cumulative positive digit length. -/
theorem tendsto_aggregateFrequency_tail (length : ℕ → ℕ) (hlen : ∀ i, 0 < length i)
    (count : ℕ → ℝ) (M : ℕ) (p : ℝ)
    (h : Tendsto (fun N : ℕ => (∑ i ∈ Finset.range N, count i) /
      (concatenationCutoff length N : ℝ)) atTop (𝓝 p)) :
    Tendsto (fun N : ℕ => (∑ i ∈ Finset.range N, count (M+i)) /
      (concatenationCutoff (fun i => length (M+i)) N : ℝ)) atTop (𝓝 p) := by
  let D := concatenationCutoff length
  let C (N : ℕ) := ∑ i ∈ Finset.range N, count i
  have ht : Tendsto (fun N : ℕ => M+N) atTop atTop := by
    simpa only [Nat.add_comm] using tendsto_add_atTop_nat M
  have hD : Tendsto (fun N : ℕ => (D (M+N) : ℝ)) atTop atTop := by
    have hmono := (strictMono_concatenationCutoff length hlen).id_le
    apply tendsto_atTop_mono (fun n => ?_) (tendsto_natCast_atTop_atTop.comp ht)
    change ((M+n : ℕ) : ℝ) ≤ (D (M+n) : ℝ)
    exact_mod_cast (show M+n ≤ D (M+n) from hmono (M+n))
  have hC₀ : Tendsto (fun N : ℕ => C M/(D (M+N) : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hD
  have hD₀ : Tendsto (fun N : ℕ => (D M : ℝ)/(D (M+N) : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hD
  have hr := ((h.comp ht).sub hC₀).div (tendsto_const_nhds.sub hD₀) (show (1 : ℝ)-0 ≠ 0 by norm_num)
  simp only [sub_zero, div_one] at hr
  refine hr.congr' ?_
  filter_upwards [hD.eventually (eventually_gt_atTop (0 : ℝ))] with N hDN
  change ((C (M+N)/(D (M+N) : ℝ))-(C M/(D (M+N) : ℝ))) /
    (1-(D M : ℝ)/(D (M+N) : ℝ)) = _
  rw [← sub_div, show (1 : ℝ) = (D (M+N) : ℝ)/(D (M+N) : ℝ) by rw [div_self hDN.ne'],
    ← sub_div, div_div_div_cancel_right₀ hDN.ne']
  have hcut : D (M+N) = D M + concatenationCutoff (fun i => length (M+i)) N :=
    Finset.sum_range_add _ _ _
  have hcount : C (M+N) = C M + ∑ i ∈ Finset.range N, count (M+i) :=
    Finset.sum_range_add _ _ _
  rw [hcut, hcount, Nat.cast_add]
  simp

/-- Positive integer-valued polynomial numerals give a normal
concatenation if their aggregate internal frequencies converge.
Both the arithmetic limit and the conclusion include the complete
initial segment. -/
theorem isNormalReal_concatenatePolynomial_of_tailAggregate {b : ℕ} (hb : 2 ≤ b)
    (P : Polynomial ℝ) (hdeg : 0 < P.degree) (a : ℕ → ℕ)
    (ha : ∀ i, 0 < a i) (hP : ∀ i : ℕ, P.eval ((i : ℝ)+1) = a i)
    (hfreq : ∀ k : ℕ, 0 < k → ∀ w : Fin k → Fin b,
      Tendsto (fun N : ℕ =>
        (∑ i ∈ Finset.range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)) /
          (concatenationCutoff (fun i => (b.digits (a i)).length) N : ℝ))
        atTop (𝓝 (1/(b : ℝ)^k))) :
    isNormalReal b (numeralConcatenationReal b hb a ha) := by
  obtain ⟨M, hmono, hpow⟩ := polynomialNumeral_strictMono_growth_tail P hdeg a ha hP
  let length (i : ℕ) := (b.digits (a i)).length
  let hlen (i : ℕ) : 0 < length i := numeralLength_pos b hb (ha i)
  let word (i : ℕ) := numeralWord b hb (a i)
  let x := concatenateWords length hlen word
  let y := concatenateWords (fun i => length (M+i)) (fun i => hlen (M+i))
    (fun i => word (M+i))
  have htail : isNormalStream b y := by
    apply isNormalStream_concatenateNumerals_of_aggregateFrequency hb (fun i => a (M+i))
      hmono (fun i => ha (M+i)) ((2*(P.natDegree+1) : ℕ) : ℝ)
    · simpa only [Real.rpow_natCast] using hpow
    · intro k hk w
      exact tendsto_aggregateFrequency_tail length hlen
        (fun i => (finiteWordOccurrenceCount (word i) w : ℝ)) M _ (hfreq k hk w)
  have hshift (n : ℕ) : x (concatenationCutoff length M+n) = y n :=
    concatenateWords_tail length hlen word M n
  exact isNormalReal_of_normalStream
    ((isNormalStream_iff_prepend_prefix y x (concatenationCutoff length M) hshift).2 htail)

end Normality
