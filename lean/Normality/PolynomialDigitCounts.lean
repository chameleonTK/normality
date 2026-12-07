module

public import Normality.PolynomialRadixIntervals
public import Normality.PolynomialConcatenationTail
public import Normality.NumeralResidueWindows

@[expose] public section

namespace Normality

open Polynomial Finset Filter
open scoped Topology

private theorem numeral_word_interval_iff {b k s : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (n : ℕ) :
    n%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s) ↔
      Int.fract ((n : ℝ)/(b : ℝ)^(s+k)) ∈ Set.Ico
        ((numeralWindowValue w : ℝ)/(b : ℝ)^k)
        (((numeralWindowValue w : ℝ)+1)/(b : ℝ)^k) := by
  rw [show (b : ℝ)^(s+k) = (↑(b^(s+k) : ℕ) : ℝ) by simp,
    Int.fract_div_natCast_eq_div_natCast_mod, mem_Ico, Set.mem_Ico, Nat.cast_pow]
  simp only [pow_add]
  have hps : 0 < (b : ℝ)^s := by
    have : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
    positivity
  have hpk : 0 < (b : ℝ)^k := by
    have : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
    positivity
  have hd : (0 : ℝ) < (b : ℝ)^s*(b : ℝ)^k := mul_pos hps hpk
  let r : ℝ := (n % (b^s*b^k) : ℕ)
  let v : ℝ := numeralWindowValue w
  let S := (b : ℝ)^s
  let K := (b : ℝ)^k
  have h₁ : v/K ≤ r/(S*K) ↔ v*S ≤ r := by
    rw [div_le_div_iff₀ hpk hd, ← mul_assoc]
    exact mul_le_mul_iff_of_pos_right hpk
  have h₂ : r/(S*K) < (v+1)/K ↔ r < (v+1)*S := by
    rw [div_lt_div_iff₀ hd hpk, ← mul_assoc]
    exact mul_lt_mul_iff_of_pos_right hpk
  have he₁ : numeralWindowValue w*b^s ≤ n%(b^s*b^k) ↔ v*S ≤ r := by
    dsimp [v, S, r]
    norm_cast
  have he₂ : n%(b^s*b^k) < (numeralWindowValue w+1)*b^s ↔ r < (v+1)*S := by
    dsimp [v, S, r]
    norm_cast
  exact and_congr (he₁.trans h₁.symm) (he₂.trans h₂.symm)

/-- The normalized residue interval count is uniform on the central
radix scales, with both interval endpoints determined by the word. -/
theorem polynomial_word_prefix_interval_bound {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (P : Polynomial ℝ) (d : ℕ)
    (hd : P.natDegree = d+1) (a : ℕ → ℕ) (hP : ∀ i : ℕ, P.eval (i : ℝ) = a i)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ L η : ℝ, 0 < L ∧ 0 < η ∧ ∀ M N s : ℕ, N ≤ M →
      L ≤ (b : ℝ)^((s+k)/(d+1)) → (b : ℝ)^((s+k)/(d+1)) ≤ η*M →
      |(((range N).filter (fun n => a n%b^(s+k) ∈ Ico (numeralWindowValue w*b^s)
          ((numeralWindowValue w+1)*b^s))).card : ℝ) - (1/(b : ℝ)^k)*(N : ℝ)| ≤ ε*M := by
  let u := (numeralWindowValue w : ℝ)/(b : ℝ)^k
  let v := ((numeralWindowValue w : ℝ)+1)/(b : ℝ)^k
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hdpos : 0 < (b : ℝ)^k := by positivity
  have hp : v-u = 1/(b : ℝ)^k := by
    dsimp [u, v]
    rw [← sub_div]
    ring
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have huv : u < v := by
    apply sub_pos.mp
    rw [hp]
    positivity
  have hv : v ≤ 1 := (div_le_one hdpos).2 (by
    exact_mod_cast Nat.succ_le_of_lt (numeralWindowValue_lt hb w))
  have hlen : v < u+1 := by
    have he := (div_lt_one hdpos).2 (one_lt_pow₀ hbR hk.ne')
    linarith
  obtain ⟨L, η, hL, hη, h⟩ := polynomialRadix_prefix_interval_bound P d b hd
    (by omega) hu huv hv hlen hε
  refine ⟨L, η, hL, hη, ?_⟩
  intro M N s hNM hlo hhi
  have ht := h M N (s+k) hNM hlo hhi
  have hs (n : ℕ) : Int.fract (P.eval (n : ℝ)/(b : ℝ)^(s+k)) ∈ Set.Ico u v ↔
      a n%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s) := by
    rw [hP]
    exact (numeral_word_interval_iff hb w (a n)).symm
  rw [hp, filter_congr (fun n _ => hs n)] at ht
  exact ht

private theorem monotone_threshold_suffix (a : ℕ → ℕ) (ha : Monotone a) (N T : ℕ) :
    ∃ A ≤ N, (range N).filter (fun n => T ≤ a n) = Ico A N := by
  let p (n : ℕ) := N ≤ n ∨ T ≤ a n
  let hex : ∃ n, p n := ⟨N, Or.inl le_rfl⟩
  let A := Nat.find hex
  have hA : A ≤ N := Nat.find_min' hex (Or.inl le_rfl)
  refine ⟨A, hA, ?_⟩
  ext n
  simp only [mem_filter, mem_range, mem_Ico]
  constructor
  · rintro ⟨hn, hT⟩
    exact ⟨Nat.find_min' hex (Or.inr hT), hn⟩
  · rintro ⟨hnA, hn⟩
    obtain h | h := Nat.find_spec hex
    · omega
    · exact ⟨hn, h.trans (ha hnA)⟩

/-- The centered count for a single digit position, counting only inputs
whose numeral has enough digits for the requested window. -/
noncomputable def numeralColumnDiscrepancy {b k : ℕ}
    (a : ℕ → ℕ) (w : Fin k → Fin b) (N s : ℕ) : ℝ :=
  let D := (range N).filter (fun n => b^(s+k-1) ≤ a n)
  let test (n : ℕ) := a n%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s)
  ((D.filter test).card : ℝ) - (1/(b : ℝ)^k)*D.card

/-- Every legal column on a central radix scale has small centered count.
The legal suffix is a difference of two prefixes. -/
theorem polynomial_columnDiscrepancy_bound {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (P : Polynomial ℝ) (d : ℕ)
    (hd : P.natDegree = d+1) (a : ℕ → ℕ) (ha : Monotone a)
    (hP : ∀ i : ℕ, P.eval (i : ℝ) = a i) {ε : ℝ} (hε : 0 < ε) :
    ∃ L η : ℝ, 0 < L ∧ 0 < η ∧ ∀ N s : ℕ,
      L ≤ (b : ℝ)^((s+k)/(d+1)) → (b : ℝ)^((s+k)/(d+1)) ≤ η*N →
      |numeralColumnDiscrepancy a w N s| ≤ 2*ε*N := by
  classical
  obtain ⟨L, η, hL, hη, h⟩ := polynomial_word_prefix_interval_bound hb w hk P d hd a hP hε
  refine ⟨L, η, hL, hη, ?_⟩
  intro N s h₁ h₂
  obtain ⟨A, hA, hcut⟩ := monotone_threshold_suffix a ha N (b^(s+k-1))
  let test (n : ℕ) := a n%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s)
  let p : ℝ := 1/(b : ℝ)^k
  let c (n : ℕ) : ℝ := ((range n).filter test).card
  have hNerr : |c N-p*N| ≤ ε*N := h N N s le_rfl h₁ h₂
  have hAerr : |c A-p*A| ≤ ε*N := h N A s hA h₁ h₂
  have hpartition : (range A).filter test ∪ (Ico A N).filter test = (range N).filter test := by
    ext i
    simp only [mem_union, mem_Ico, mem_range, mem_filter]
    constructor
    · rintro (⟨hi, ht⟩ | ⟨⟨_, hi⟩, ht⟩)
      · exact ⟨hi.trans_le hA, ht⟩
      · exact ⟨hi, ht⟩
    · rintro ⟨hi, ht⟩
      by_cases hh : i < A
      · exact Or.inl ⟨hh, ht⟩
      · exact Or.inr ⟨⟨le_of_not_gt hh, hi⟩, ht⟩
  have hdisj : Disjoint ((range A).filter test) ((Ico A N).filter test) := by
    apply disjoint_left.mpr
    intro i hi hj
    have hi' := mem_range.mp (mem_filter.mp hi).1
    have hj' := (mem_Ico.mp (mem_filter.mp hj).1).1
    omega
  have hsum := card_union_of_disjoint hdisj
  rw [hpartition] at hsum
  have hc : (((Ico A N).filter test).card : ℝ) = c N-c A := by
    have h' : c N = c A + (((Ico A N).filter test).card : ℝ) := by
      dsimp only [c]
      exact_mod_cast hsum
    linarith
  unfold numeralColumnDiscrepancy
  rw [hcut]
  change |(((Ico A N).filter test).card : ℝ) - p*((Ico A N).card : ℝ)| ≤ _
  rw [hc, Nat.card_Ico, Nat.cast_sub hA, show c N-c A - p*((N : ℝ)-A) =
    (c N-p*N)-(c A-p*A) by ring]
  exact (abs_sub _ _).trans (by linarith)

private theorem numeralColumnDiscrepancy_abs_le {b k : ℕ} (hb : 2 ≤ b)
    (a : ℕ → ℕ) (w : Fin k → Fin b) (N s : ℕ) :
    |numeralColumnDiscrepancy a w N s| ≤ N := by
  let D := (range N).filter (fun n => b^(s+k-1) ≤ a n)
  let test (n : ℕ) := a n%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s)
  let p : ℝ := 1/(b : ℝ)^k
  have hbR : (1 : ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have hp : 0 ≤ p ∧ p ≤ 1 := ⟨by dsimp [p]; positivity,
    (div_le_one (by positivity)).mpr (one_le_pow₀ hbR)⟩
  have hN : (D.card : ℝ) ≤ N := by
    exact_mod_cast (card_filter_le _ _).trans_eq (card_range N)
  have hc : ((D.filter test).card : ℝ) ≤ D.card := by exact_mod_cast card_filter_le _ _
  have hz : 0 ≤ ((D.filter test).card : ℝ) := Nat.cast_nonneg _
  have hp₀ : 0 ≤ p*(D.card : ℝ) := by positivity
  have hp₁ : p*(D.card : ℝ) ≤ D.card := mul_le_of_le_one_left (Nat.cast_nonneg _) hp.2
  change |((D.filter test).card : ℝ)-p*D.card| ≤ N
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem sum_numeralColumnDiscrepancy_eq {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (a : ℕ → ℕ) (ha : Monotone a) (N : ℕ) :
    (∑ s ∈ range ((b.digits (a N)).length+1-k), numeralColumnDiscrepancy a w N s) =
      (∑ i ∈ range N, ((finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ) -
        (1/(b : ℝ)^k)*(((b.digits (a i)).length+1-k : ℕ) : ℝ))) := by
  classical
  let p : ℝ := 1/(b : ℝ)^k
  let J (n : ℕ) := (b.digits (a n)).length+1-k
  let H (s i : ℕ) := b^(s+k-1) ≤ a i
  let R (s i : ℕ) := a i%b^(s+k) ∈ Ico (numeralWindowValue w*b^s) ((numeralWindowValue w+1)*b^s)
  have hJ (i s : ℕ) : s < J i ↔ H s i := by
    unfold H
    rw [← Nat.lt_digits_length_iff (by omega : 1 < b)]
    dsimp [J]
    omega
  have hrewrite (s : ℕ) : numeralColumnDiscrepancy a w N s =
      ∑ i ∈ range N, if H s i then (if R s i then (1 : ℝ) else 0)-p else 0 := by
    simp only [numeralColumnDiscrepancy, filter_filter]
    change (({i ∈ range N | H s i ∧ R s i}).card : ℝ) -
        p*(({i ∈ range N | H s i}).card : ℝ) = _
    rw [natCast_card_filter, natCast_card_filter, mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro i _
    by_cases hh : H s i <;> by_cases hr : R s i <;> simp [hh, hr]
  simp_rw [hrewrite]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  have hlen := Nat.le_length_digits_le b _ _ (ha (mem_range.mp hi).le)
  have hle : J i ≤ J N := Nat.sub_le_sub_right (Nat.add_le_add_right hlen _) _
  change (∑ s ∈ range (J N), if H s i then (if R s i then (1 : ℝ) else 0)-p else 0) = _
  rw [← sum_subset (range_mono hle) (f := fun s => if H s i then (if R s i then (1 : ℝ) else 0)-p else 0)
    (fun s _ hs => by
      have hn : ¬ H s i := fun h => hs (mem_range.mpr ((hJ i s).mpr h))
      simp only [hn, ite_false])]
  rw [finiteWordOccurrenceCount_numeral_eq_sum_residue hb, Nat.cast_sum]
  calc
    _ = ∑ s ∈ range (J i), ((if R s i then (1 : ℝ) else 0)-p) := by
      apply sum_congr rfl
      intro s hs
      simp only [(hJ i s).mp (mem_range.mp hs), ite_true]
    _ = _ := by
      simp only [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, J, R, p, Nat.cast_ite,
        Nat.cast_one, Nat.cast_zero, mul_comm]

private theorem radix_band_card_le (b D : ℕ) (hb : 1 < b) (hD : 0 < D) (C : ℝ) :
    ∃ K : ℕ, ∀ (x : ℝ), 0 < x → ∀ (S : Finset ℕ) (k : ℕ),
      (∀ s ∈ S, x ≤ (b : ℝ)^((s+k)/D) ∧ (b : ℝ)^((s+k)/D) ≤ C*x) →
      S.card ≤ K := by
  classical
  have hbR : (1 : ℝ) < b := by exact_mod_cast hb
  obtain ⟨j, hj⟩ := ((tendsto_pow_atTop_atTop_of_one_lt hbR).eventually (eventually_gt_atTop C)).exists
  refine ⟨(j+1)*D, ?_⟩
  intro x hx S k hS
  by_cases hne : S.Nonempty
  · let s₀ := S.min' hne
    have hs₀ : s₀ ∈ S := S.min'_mem hne
    rw [← card_range ((j+1)*D)]
    apply card_le_card_of_injOn (fun s : ℕ => s-s₀)
    · intro s hs
      have hl := (hS s₀ hs₀).1
      have hr := (hS s hs).2
      have hpow : (b : ℝ)^((s+k)/D) < (b : ℝ)^(j+((s₀+k)/D)) := by
        rw [pow_add]
        exact hr.trans_lt ((mul_lt_mul_of_pos_right hj hx).trans_le
          (mul_le_mul_of_nonneg_left hl (by positivity)))
      have h1 := (pow_lt_pow_iff_right₀ hbR).mp hpow
      have h2 := (Nat.div_lt_iff_lt_mul hD).mp h1
      rw [Nat.add_mul] at h2
      have h3 := Nat.div_mul_le_self (s₀+k) D
      apply mem_range.mpr
      change s-s₀ < (j+1)*D
      rw [Nat.add_mul, Nat.one_mul]
      omega
    · intro i hi j hj' hij
      change i-s₀ = j-s₀ at hij
      have hi' : s₀ ≤ i := S.min'_le i hi
      have hj'' : s₀ ≤ j := S.min'_le j hj'
      omega
  · simp [not_nonempty_iff_eq_empty.mp hne]

private theorem polynomial_eventually_degree_bound (P : Polynomial ℝ) (D : ℕ)
    (hD : P.natDegree = D) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : ℕ in atTop, P.eval (n : ℝ) ≤ C*(n : ℝ)^D := by
  let Q : Polynomial ℝ := X^D
  have hl : P.degree ≤ Q.degree := by
    rw [show Q.degree = (D : WithBot ℕ) by simp [Q], ← hD]
    exact degree_le_natDegree
  obtain ⟨C, h⟩ := Asymptotics.isBigO_iff.mp (P.isBigO_atTop_of_degree_le Q hl)
  refine ⟨max C 1, (zero_lt_one.trans_le (le_max_right _ _)), ?_⟩
  filter_upwards [tendsto_natCast_atTop_atTop.eventually h] with n hn
  change ‖P.eval (n : ℝ)‖ ≤ C*‖Q.eval (n : ℝ)‖ at hn
  have hNorm : ‖Q.eval (n : ℝ)‖ = (n : ℝ)^D := by
    simp only [Q, eval_pow, eval_X, Real.norm_eq_abs]
    exact abs_of_nonneg (by positivity)
  rw [hNorm, Real.norm_eq_abs] at hn
  exact (le_abs_self _).trans (hn.trans
    (mul_le_mul_of_nonneg_right (le_max_left C 1) (by positivity)))

private theorem radix_bad_columns_bounded {b k : ℕ} (hb : 2 ≤ b) (hk : 0 < k)
    (P : Polynomial ℝ) (d : ℕ) (hd : P.natDegree = d+1)
    (a : ℕ → ℕ) (hP : ∀ i : ℕ, P.eval (i : ℝ) = a i)
    {L η : ℝ} (hη : 0 < η) :
    ∃ K : ℕ, ∀ᶠ N : ℕ in atTop,
      ((range ((b.digits (a N)).length+1-k)).filter
        (fun s => ¬(L ≤ (b : ℝ)^((s+k)/(d+1)) ∧ (b : ℝ)^((s+k)/(d+1)) ≤ η*N))).card ≤ K := by
  classical
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  obtain ⟨C, hC, hpoly⟩ := polynomial_eventually_degree_bound P (d+1) hd
  let U := max 1 ((b : ℝ)*C)
  obtain ⟨Kl, hl⟩ := radix_band_card_le b (d+1) (by omega) (by omega) L
  obtain ⟨Ku, hu⟩ := radix_band_card_le b (d+1) (by omega) (by omega) (U/η)
  refine ⟨Kl+Ku, ?_⟩
  filter_upwards [hpoly, eventually_gt_atTop (0 : ℕ)] with N hN hN₀
  rw [hP] at hN
  let S := range ((b.digits (a N)).length+1-k)
  let r (s : ℕ) := (b : ℝ)^((s+k)/(d+1))
  let Lo := S.filter (fun s => r s < L)
  let Hi := S.filter (fun s => η*(N : ℝ) < r s)
  have hlow : Lo.card ≤ Kl := hl 1 zero_lt_one Lo k (fun s hs =>
    ⟨one_le_pow₀ hbR.le, by simpa only [mul_one] using (mem_filter.mp hs).2.le⟩)
  have hR (s : ℕ) (hs : s ∈ S) : r s ≤ U*N := by
    have hs₁ := mem_range.mp hs
    have hlen : s+k-1 < (b.digits (a N)).length := by omega
    have hbpow : b^(s+k-1) ≤ a N := (Nat.lt_digits_length_iff (by omega) _).mp hlen
    have hpow : b^(s+k) ≤ b*a N := by
      rw [show s+k = (s+k-1)+1 by omega, pow_succ']
      exact Nat.mul_le_mul_left _ hbpow
    have hu : r s^(d+1) ≤ (U*(N : ℝ))^(d+1) := by
      calc
        _ ≤ (b : ℝ)^(s+k) := by
          rw [show r s = (b : ℝ)^((s+k)/(d+1)) from rfl, ← pow_mul]
          exact (pow_le_pow_iff_right₀ hbR).mpr (Nat.div_mul_le_self _ _)
        _ ≤ (b : ℝ)*a N := by exact_mod_cast hpow
        _ ≤ (b : ℝ)*C*(N : ℝ)^(d+1) := by
          rw [mul_assoc]
          exact mul_le_mul_of_nonneg_left hN (by positivity)
        _ ≤ U^(d+1)*(N : ℝ)^(d+1) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact (le_max_right _ _).trans (le_self_pow₀ (le_max_left _ _) (by omega))
        _ = _ := (mul_pow _ _ _).symm
    exact le_of_pow_le_pow_left₀ (by omega : d+1 ≠ 0) (by dsimp [U]; positivity) hu
  have hhigh : Hi.card ≤ Ku := hu (η*N) (by have : (0 : ℝ) < N := Nat.cast_pos.mpr hN₀; positivity)
    Hi k (fun s hs => ⟨(mem_filter.mp hs).2.le, by
      rw [← mul_assoc, div_mul_cancel₀ _ hη.ne']
      exact hR s (mem_filter.mp hs).1⟩)
  have hsubset : S.filter (fun s => ¬(L ≤ r s ∧ r s ≤ η*N)) ⊆ Lo ∪ Hi := by
    intro s hs
    have hh := (mem_filter.mp hs).2
    push Not at hh
    simp only [mem_union, Lo, Hi, mem_filter, (mem_filter.mp hs).1, true_and]
    by_cases hh' : L ≤ r s
    · exact Or.inr (hh hh')
    · exact Or.inl (lt_of_not_ge hh')
  exact (card_le_card hsubset).trans ((card_union_le _ _).trans (Nat.add_le_add hlow hhigh))

/-- Aggregate internal word frequencies of a strictly increasing
positive polynomial sequence converge to the uniform radix frequencies. -/
theorem polynomial_aggregate_word_frequency {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (P : Polynomial ℝ) (d : ℕ)
    (hd : P.natDegree = d+1) (a : ℕ → ℕ) (hstrict : StrictMono a)
    (ha : ∀ i, 0 < a i) (hP : ∀ i : ℕ, P.eval (i : ℝ) = a i)
    (C : ℝ) (hpoly : ∀ᶠ n in atTop, (a n : ℝ) ≤ (n+1 : ℝ)^C) :
    Tendsto (fun N : ℕ => (∑ i ∈ range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)) /
      (concatenationCutoff (fun i => (b.digits (a i)).length) N : ℝ))
      atTop (𝓝 (1/(b : ℝ)^k)) := by
  classical
  let len (i : ℕ) := (b.digits (a i)).length
  let D := concatenationCutoff len
  let p : ℝ := 1/(b : ℝ)^k
  let count (N : ℕ) := ∑ i ∈ range N, (finiteWordOccurrenceCount (numeralWord b hb (a i)) w : ℝ)
  let mass (N : ℕ) := ∑ i ∈ range N, ((len i+1-k : ℕ) : ℝ)
  have hp : 0 ≤ p := by dsimp [p]; positivity
  have hmono : Monotone len := fun i j h => Nat.le_length_digits_le _ _ _ (hstrict.monotone h)
  have hlen (i : ℕ) : 0 < len i := numeralLength_pos b hb (ha i)
  have hthin := (numeralConcatenation_ratios_of_polynomialGrowth hb a hstrict ha C hpoly).1
  obtain ⟨K, hK⟩ := numeralLength_eventually_le_half_of_polynomialGrowth hb a hstrict ha C hpoly
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let e := ε/(8*((K : ℝ)+1))
  have he : 0 < e := by dsimp [e]; positivity
  obtain ⟨L, η, hL, hη, hgood⟩ := polynomial_columnDiscrepancy_bound hb w hk P d hd a
    hstrict.monotone hP he
  obtain ⟨B, hB⟩ := radix_bad_columns_bounded hb hk P d hd a hP hη
  have ht : Tendsto (fun N : ℕ => ((B : ℝ)+p*k)*((N : ℝ)/(D N : ℝ))) atTop (𝓝 0) := by
    simpa using hthin.const_mul ((B : ℝ)+p*k)
  filter_upwards [hK, hB, eventually_gt_atTop (0 : ℕ),
    ht.eventually (eventually_lt_nhds (show (0 : ℝ) < ε/2 by positivity))] with N hcomp hbad hN hsmall
  let S := range (len N+1-k)
  let g (s : ℕ) := L ≤ (b : ℝ)^((s+k)/(d+1)) ∧ (b : ℝ)^((s+k)/(d+1)) ≤ η*N
  have hD : (0 : ℝ) < D N := Nat.cast_pos.mpr
    (hN.trans_le ((strictMono_concatenationCutoff len hlen).id_le N))
  have hmass (i : ℕ) : |((len i+1-k : ℕ) : ℝ)-(len i : ℝ)| ≤ k := by
    have h₁ : ((len i+1-k : ℕ) : ℝ) ≤ len i := by exact_mod_cast (show len i+1-k ≤ len i by omega)
    have h₂ : (len i : ℝ) ≤ ((len i+1-k : ℕ) : ℝ)+k := by
      exact_mod_cast (show len i ≤ (len i+1-k)+k by omega)
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have hm : |mass N-(D N : ℝ)| ≤ (k : ℝ)*N := by
    unfold mass D concatenationCutoff
    rw [Nat.cast_sum, ← sum_sub_distrib]
    exact (abs_sum_le_sum_abs _ _).trans ((sum_le_sum (fun i _ => hmass i)).trans_eq (by simp [mul_comm]))
  have hcounts : count N-p*mass N = ∑ s ∈ S, numeralColumnDiscrepancy a w N s := by
    unfold count mass
    rw [mul_sum, ← sum_sub_distrib]
    exact (sum_numeralColumnDiscrepancy_eq hb w hk a hstrict.monotone N).symm
  have hDlen : (N : ℝ)*(len N : ℝ) ≤ 2*K*(D N : ℝ) := by
    have hMid : (N : ℝ)*(len (N/2) : ℝ) ≤ 2*(D N : ℝ) := by
      exact_mod_cast mul_halfLength_le_twice_concatenationCutoff len hmono N
    have hC : (len N : ℝ) ≤ (K : ℝ)*(len (N/2) : ℝ) := by exact_mod_cast hcomp
    nlinarith [mul_le_mul_of_nonneg_left hC (Nat.cast_nonneg (α := ℝ) N),
      mul_le_mul_of_nonneg_left hMid (Nat.cast_nonneg (α := ℝ) K)]
  have hsum : |count N-p*mass N| ≤ 2*e*(N : ℝ)*(len N : ℝ)+(B : ℝ)*N := by
    rw [hcounts]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    rw [← sum_filter_add_sum_filter_not S g]
    apply add_le_add
    · have hs : (S.card : ℝ) ≤ len N := by
        exact_mod_cast (show S.card ≤ len N by dsimp [S]; rw [card_range]; omega)
      exact (sum_le_sum (g := fun _ => 2*e*(N : ℝ)) (fun s hs =>
        hgood N s (mem_filter.mp hs).2.1 (mem_filter.mp hs).2.2)).trans
        (by simp only [sum_const, nsmul_eq_mul]; rw [mul_comm (2*e*(N : ℝ))]
            exact mul_le_mul_of_nonneg_right ((by exact_mod_cast card_filter_le S g :
              ((S.filter g).card : ℝ) ≤ S.card).trans hs) (by positivity))
    · have hb' : ((S.filter (fun s => ¬g s)).card : ℝ) ≤ B := by
        exact_mod_cast (show (S.filter (fun s => ¬g s)).card ≤ B from hbad)
      exact (sum_le_sum (g := fun _ => (N : ℝ)) (fun s _ =>
        numeralColumnDiscrepancy_abs_le hb a w N s)).trans
        (by simp only [sum_const, nsmul_eq_mul]; exact mul_le_mul_of_nonneg_right hb' (by positivity))
  have ht₂ : |count N-p*(D N : ℝ)| ≤ 2*e*(N : ℝ)*(len N : ℝ)+((B : ℝ)+p*k)*N := by
    have heq : count N-p*(D N : ℝ) = (count N-p*mass N)+p*(mass N-(D N : ℝ)) := by ring
    rw [heq]
    have hpM : |p*(mass N-(D N : ℝ))| ≤ p*((k : ℝ)*N) := by
      rw [abs_mul, abs_of_nonneg hp]
      exact mul_le_mul_of_nonneg_left hm hp
    exact ((abs_add_le _ _).trans (add_le_add hsum hpM)).trans_eq (by ring)
  have hε' : 2*e*(2*(K : ℝ)) ≤ ε/2 := by
    dsimp [e]
    have hd₁ : 0 < 8*((K : ℝ)+1) := by positivity
    rw [show 2*(ε/(8*((K : ℝ)+1)))*(2*(K : ℝ)) =
      (4*ε*(K : ℝ))/(8*((K : ℝ)+1)) by ring]
    apply (div_le_iff₀ hd₁).mpr
    nlinarith
  rw [Real.dist_eq]
  change |count N/(D N : ℝ)-p| < ε
  rw [show count N/(D N : ℝ)-p = (count N-p*(D N : ℝ))/(D N : ℝ) by
    rw [sub_div, mul_div_cancel_right₀ _ hD.ne'], abs_div, abs_of_pos hD, div_lt_iff₀ hD]
  have hterm := mul_le_mul_of_nonneg_left hDlen (by positivity : 0 ≤ 2*e)
  have hterm₂ := mul_le_mul_of_nonneg_right hε' hD.le
  have hsmall' : ((B : ℝ)+p*k)*N < ε/2*(D N : ℝ) := by
    apply (div_lt_iff₀ hD).mp
    rw [mul_div_assoc]
    exact hsmall
  nlinarith only [ht₂, hterm, hterm₂, hsmall']

/-- T12. A nonconstant real polynomial taking positive integer values
at positive integers gives a normal concatenation in its construction
base. The index i represents the positive integer input i+1. -/
theorem isNormalReal_concatenatePolynomial {b : ℕ} (hb : 2 ≤ b)
    (P : Polynomial ℝ) (hdeg : 0 < P.degree) (a : ℕ → ℕ)
    (ha : ∀ i, 0 < a i) (hP : ∀ i : ℕ, P.eval ((i : ℝ)+1) = a i) :
    isNormalReal b (numeralConcatenationReal b hb a ha) := by
  obtain ⟨M, hmono, hpow⟩ := polynomialNumeral_strictMono_growth_tail P hdeg a ha hP
  let Q := P.comp (X+Polynomial.C ((M : ℝ)+1))
  let d := P.natDegree-1
  have hd : 0 < P.natDegree := natDegree_pos_iff_degree_pos.mpr hdeg
  have hQd : Q.natDegree = d+1 := by
    simp only [Q, natDegree_comp, natDegree_X_add_C, mul_one, d]
    omega
  have hQ (i : ℕ) : Q.eval (i : ℝ) = a (M+i) := by
    rw [← hP]
    simp only [Q, eval_comp, eval_add, eval_X, eval_C, Nat.cast_add]
    congr 1
    ring
  let len (i : ℕ) := (b.digits (a i)).length
  let hlen (i : ℕ) : 0 < len i := numeralLength_pos b hb (ha i)
  let word (i : ℕ) := numeralWord b hb (a i)
  let x := concatenateWords len hlen word
  let y := concatenateWords (fun i => len (M+i)) (fun i => hlen (M+i))
    (fun i => word (M+i))
  let C : ℝ := ((2*(P.natDegree+1) : ℕ) : ℝ)
  have hgrowth : ∀ᶠ i : ℕ in atTop, (a (M+i) : ℝ) ≤ ((i : ℝ)+1)^C := by
    simpa only [C, Real.rpow_natCast] using hpow
  have htail : isNormalStream b y := by
    apply isNormalStream_concatenateNumerals_of_aggregateFrequency hb (fun i => a (M+i))
      hmono (fun i => ha (M+i)) C hgrowth
    intro k hk w
    exact polynomial_aggregate_word_frequency hb w hk Q d hQd (fun i => a (M+i)) hmono
      (fun i => ha (M+i)) hQ C hgrowth
  have hshift (n : ℕ) : x (concatenationCutoff len M+n) = y n :=
    concatenateWords_tail len hlen word M n
  exact isNormalReal_of_normalStream
    ((isNormalStream_iff_prepend_prefix y x (concatenationCutoff len M) hshift).2 htail)

end Normality
