module

public import Normality.NumeralDensity
public import Normality.NumeralConcentration
public import Normality.NormalStreamReal

@[expose] public section

namespace Normality

open Filter
open scoped Classical Topology

private def wordOfLength {b m : ℕ} (hb : 2 ≤ b)
    (a : {a : ℕ // (b.digits a).length = m}) (i : Fin m) : Fin b :=
  numeralWord b hb a ⟨i.val, by simpa only [a.prop] using i.isLt⟩

private theorem wordOfLength_injective {b m : ℕ} (hb : 2 ≤ b) :
    Function.Injective (wordOfLength (m := m) hb) := by
  intro a c h
  apply Subtype.ext
  have he : (b.digits a.val).reverse = (b.digits c.val).reverse := by
    apply List.ext_getElem
    · simp [a.prop, c.prop]
    · intro j hj hj'
      have hjm : j < m := by simpa only [List.length_reverse, a.prop] using hj
      exact congrArg Fin.val (congrFun h ⟨j, hjm⟩)
  have hd : b.digits a.val = b.digits c.val := by simpa using congrArg List.reverse he
  simpa only [Nat.ofDigits_digits] using congrArg (Nat.ofDigits b) hd

private theorem card_length_le {b m : ℕ} (hb : 2 ≤ b)
    (s : Finset ℕ) (hs : ∀ a ∈ s, (b.digits a).length = m) :
    s.card ≤ b ^ m := by
  let f (a : s) := wordOfLength hb ⟨a.val, hs a.val a.prop⟩
  have hf : Function.Injective f := fun a c h =>
    Subtype.ext (congrArg (fun x : {a : ℕ // (b.digits a).length = m} => x.val)
      (wordOfLength_injective hb h))
  simpa using Fintype.card_le_of_injective f hf

private theorem count_wordOfLength {b k m : ℕ} (hb : 2 ≤ b)
    (a : {a : ℕ // (b.digits a).length = m}) (w : Fin k → Fin b) :
    finiteWordOccurrenceCount (wordOfLength hb a) w =
      finiteWordOccurrenceCount (numeralWord b hb a.val) w := by
  obtain ⟨a, rfl⟩ := a
  rfl

private theorem card_ambient_deviating_le {b k m : ℕ} (hb : 2 ≤ b)
    (hk : 0 < k) (hm : k ≤ m) (w : Fin k → Fin b) {ε : ℝ} (hε : 0 < ε)
    (hsize : (k : ℝ) ≤ (ε / 2) * m)
    (s : Finset ℕ) (hs : ∀ a ∈ s, (b.digits a).length = m ∧ atypicalNumeral hb w ε a) :
    (s.card : ℝ) ≤ 2 * (k : ℝ) * (b : ℝ)^m *
      Real.exp (-2 * (ε/2)^2 * (m : ℝ) / (k : ℝ)^2) := by
  let p : ℝ := 1 / (b : ℝ)^k
  have hp : 0 ≤ p := by dsimp [p]; positivity
  have hp1 : p ≤ 1 := by
    apply div_le_one_of_le₀ _ (by positivity)
    exact one_le_pow₀ (by exact_mod_cast (show 1 ≤ b by omega))
  let t := Finset.univ.filter fun v : Fin m → Fin b =>
    (ε/2) * (m : ℝ) ≤ |(finiteWordOccurrenceCount v w : ℝ) - p * ((m+1-k : ℕ) : ℝ)|
  let f (a : s) := wordOfLength hb ⟨a.val, (hs a.val a.prop).1⟩
  have hf : Function.Injective f := fun a c h =>
    Subtype.ext (congrArg (fun x : {a : ℕ // (b.digits a).length = m} => x.val)
      (wordOfLength_injective hb h))
  have hmem (a : s) : f a ∈ t := by
    have hal := (hs a.val a.prop).1
    have ha := (hs a.val a.prop).2
    change ε * ((b.digits a.val).length : ℝ) <
      |(finiteWordOccurrenceCount (numeralWord b hb a.val) w : ℝ) -
        p * ((b.digits a.val).length : ℝ)| at ha
    simp only [t, Finset.mem_filter, Finset.mem_univ, true_and, f, count_wordOfLength]
    have h₁ : ((m+1-k : ℕ) : ℝ) ≤ m := by exact_mod_cast (show m+1-k ≤ m by omega)
    have h₂ : (m : ℝ) - ((m+1-k : ℕ) : ℝ) ≤ k := by
      have hle : m ≤ m+1-k+k := by omega
      have hleR : (m : ℝ) ≤ ((m+1-k : ℕ) : ℝ) + k := by exact_mod_cast hle
      linarith
    let z : ℝ := finiteWordOccurrenceCount (numeralWord b hb a.val) w
    have hdiff : |p * ((m+1-k : ℕ) : ℝ) - p * m| ≤ k := by
      rw [← mul_sub, abs_mul, abs_of_nonneg hp, abs_of_nonpos (sub_nonpos.mpr h₁)]
      exact (mul_le_mul_of_nonneg_left (by linarith : -(((m+1-k : ℕ) : ℝ) - m) ≤ k) hp).trans
        (by nlinarith)
    have ht := abs_add_le (z - p * ((m+1-k : ℕ) : ℝ)) (p * ((m+1-k : ℕ) : ℝ) - p * m)
    rw [show z - p * ((m+1-k : ℕ) : ℝ) + (p * ((m+1-k : ℕ) : ℝ) - p * m) =
      z - p * m by ring] at ht
    have ha' : ε * (m : ℝ) < |z - p * m| := by simpa only [hal, z] using ha
    change (ε / 2) * (m : ℝ) ≤ |z - p * ((m+1-k : ℕ) : ℝ)|
    linarith
  have hcard := Fintype.card_le_of_injective (fun a : s => (⟨f a, hmem a⟩ : t))
    (fun _ _ h => hf (congrArg Subtype.val h))
  have hcardR : (s.card : ℝ) ≤ (t.card : ℝ) := by
    exact_mod_cast (by simpa only [Fintype.card_coe] using hcard : s.card ≤ t.card)
  exact hcardR.trans (card_deviatingFiniteWords_le hb hk hm w (half_pos hε))

/-- A fixed word and tolerance give a power saving among ordinary numerals. -/
theorem atypicalNumeral_count_bound {b k : ℕ} (hb : 2 ≤ b) (hk : 0 < k)
    (w : Fin k → Fin b) {ε : ℝ} (hε : 0 < ε) :
    ∃ α : ℝ, 0 < α ∧ α < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧
      ∀ᶠ X : ℕ in atTop,
        (exceptionalNumeralCount (atypicalNumeral hb w ε) X : ℝ) ≤ C * (X : ℝ) ^ α := by
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hbpos : (0 : ℝ) < b := zero_lt_one.trans hbR
  have hkR : (0 : ℝ) < k := Nat.cast_pos.mpr hk
  let q : ℝ := 2 * (ε/2)^2 / (k : ℝ)^2
  have hq : 0 < q := by dsimp [q]; positivity
  let c := min q (Real.log b / 2)
  have hlog : 0 < Real.log (b : ℝ) := Real.log_pos hbR
  have hc : 0 < c := lt_min hq (half_pos hlog)
  have hcq : c ≤ q := min_le_left _ _
  have hclog : c < Real.log b := (min_le_right _ _).trans_lt (by linarith)
  let α := 1 - c / Real.log b
  have hα : 0 < α := sub_pos.mpr ((div_lt_one hlog).2 hclog)
  have hα1 : α < 1 := sub_lt_self _ (div_pos hc hlog)
  let r := (b : ℝ)^α
  have hr : 1 < r := Real.one_lt_rpow hbR hα
  have hr_eq : r = (b : ℝ) * Real.exp (-c) := by
    dsimp [r, α]
    rw [Real.rpow_def_of_pos hbpos]
    have he : Real.log (b : ℝ) * (1 - c / Real.log b) = Real.log b + -c := by
      field_simp
      ring
    rw [he, Real.exp_add, Real.exp_log hbpos]
  obtain ⟨M₀, hM₀⟩ := exists_nat_ge ((k : ℝ) / (ε/2))
  let M := max M₀ k
  let K := (b : ℝ)^M + 2 * k
  have hK : 0 ≤ K := by dsimp [K]; positivity
  have hrpos : 0 < r - 1 := sub_pos.mpr hr
  refine ⟨α, hα, hα1, K * ((b : ℝ)^2)^α / (r-1), by positivity, ?_⟩
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with X hX
  let s := (Finset.range X).filter (atypicalNumeral hb w ε)
  let D := (b.digits X).length
  let S (m : ℕ) := s.filter (fun a => (b.digits a).length = m)
  have hsplit : s.card = ∑ m ∈ Finset.range (D+1), (S m).card := by
    apply Finset.card_eq_sum_card_fiberwise
    intro a ha
    have hal := (Finset.mem_filter.1 ha).1
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le
      (Nat.le_length_digits_le b _ _ (Nat.le_of_lt (Finset.mem_range.1 hal))))
  have hper (m : ℕ) : ((S m).card : ℝ) ≤ K * r^m := by
    have hS (a : ℕ) (ha : a ∈ S m) : (b.digits a).length = m ∧ atypicalNumeral hb w ε a :=
      ⟨(Finset.mem_filter.1 ha).2, (Finset.mem_filter.1 (Finset.mem_filter.1 ha).1).2⟩
    by_cases hm : M ≤ m
    · have hm₀ : M₀ ≤ m := (le_max_left _ _).trans hm
      have hmk : k ≤ m := (le_max_right _ _).trans hm
      have hsize : (k : ℝ) ≤ (ε/2) * m := by
        have h := hM₀.trans (show (M₀ : ℝ) ≤ m by exact_mod_cast hm₀)
        simpa only [mul_comm (m : ℝ) (ε/2)] using (div_le_iff₀ (half_pos hε)).1 h
      have hestimate := card_ambient_deviating_le hb hk hmk w hε hsize (S m) hS
      have he : Real.exp (-2 * (ε/2)^2 * (m : ℝ) / (k : ℝ)^2) ≤ (Real.exp (-c))^m := by
        rw [← Real.exp_nat_mul]
        apply Real.exp_le_exp.mpr
        have h := mul_le_mul_of_nonneg_right hcq (Nat.cast_nonneg m)
        dsimp [q] at h
        convert neg_le_neg h using 1 <;> ring
      calc
        _ ≤ _ := hestimate
        _ ≤ 2 * (k : ℝ) * (b : ℝ)^m * (Real.exp (-c))^m :=
          mul_le_mul_of_nonneg_left he (by positivity)
        _ = 2 * (k : ℝ) * r^m := by rw [hr_eq, mul_pow]; ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (by positivity :
          0 ≤ (b : ℝ)^M)) (by positivity)
    · have hcard := card_length_le hb (S m) (fun a ha => (hS a ha).1)
      calc
        _ ≤ (b : ℝ)^m := by exact_mod_cast hcard
        _ ≤ (b : ℝ)^M := pow_le_pow_right₀ hbR.le (by omega)
        _ ≤ K := le_add_of_nonneg_right (by positivity)
        _ ≤ K * r^m := le_mul_of_one_le_right hK (one_le_pow₀ hr.le)
  have hDpos : 0 < D := numeralLength_pos b hb hX
  have hpow : b^(D-1) ≤ X := (Nat.lt_digits_length_iff (by omega : 1 < b) _).mp (by omega : D-1 < D)
  have hterm : (b : ℝ)^(D+1) ≤ (b : ℝ)^2 * (X : ℝ) := by
    rw [show D+1 = 2+(D-1) by omega, pow_add]
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast hpow) (by positivity)
  have htermR : r^(D+1) ≤ ((b : ℝ)^2)^α * (X : ℝ)^α := by
    dsimp [r]
    rw [← Real.rpow_mul_natCast hbpos.le, mul_comm α, Real.rpow_natCast_mul hbpos.le,
      ← Real.mul_rpow (by positivity : 0 ≤ (b : ℝ)^2) (Nat.cast_nonneg _)]
    exact Real.rpow_le_rpow (by positivity) hterm hα.le
  change (s.card : ℝ) ≤ _
  rw [hsplit, Nat.cast_sum]
  calc
    _ ≤ ∑ m ∈ Finset.range (D+1), K * r^m := Finset.sum_le_sum (fun m _ => hper m)
    _ = K * ((r^(D+1) - 1) / (r - 1)) := by rw [← Finset.mul_sum, geom_sum_eq hr.ne']
    _ ≤ K * (r^(D+1) / (r - 1)) :=
      mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right (by linarith) hrpos.le) hK
    _ ≤ K * ((((b : ℝ)^2)^α * (X : ℝ)^α) / (r - 1)) :=
      mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right htermR hrpos.le) hK
    _ = _ := by ring

/-- The real encoded by the concatenated numerals of a selection. -/
noncomputable def numeralConcatenationReal (b : ℕ) (hb : 2 ≤ b) (a : ℕ → ℕ)
    (ha : ∀ i, 0 < a i) : ℝ :=
  Real.ofDigits (concatenateWords (fun i => (b.digits (a i)).length)
    (fun i => numeralLength_pos b hb (ha i)) (fun i => numeralWord b hb (a i)))

/-- Copeland–Erdős in any fixed integer base, with a strict integer cutoff. -/
theorem isNormalReal_copelandErdos {b : ℕ} (hb : 2 ≤ b) (a : ℕ → ℕ)
    (hmono : StrictMono a) (ha : ∀ i, 0 < a i)
    (hdense : ∀ θ : ℝ, 0 < θ → θ < 1 →
      ∀ᶠ X : ℕ in atTop, (X : ℝ) ^ θ ≤ (selectedNumeralCount a X : ℝ)) :
    isNormalReal b (numeralConcatenationReal b hb a ha) := by
  apply isNormalReal_of_normalStream
  apply isNormalStream_of_selectedNumeralCount_of_count_bound hb a hmono ha hdense
  intro k hk w ε hε
  exact atypicalNumeral_count_bound hb hk w hε

/-- The same criterion with the inclusive integer cutoff of the original theorem. -/
theorem isNormalReal_copelandErdos_inclusive {b : ℕ} (hb : 2 ≤ b) (a : ℕ → ℕ)
    (hmono : StrictMono a) (ha : ∀ i, 0 < a i)
    (hdense : ∀ θ : ℝ, 0 < θ → θ < 1 →
      ∀ᶠ X : ℕ in atTop, (X : ℝ) ^ θ ≤ (selectedNumeralCount a (X+1) : ℝ)) :
    isNormalReal b (numeralConcatenationReal b hb a ha) := by
  apply isNormalReal_copelandErdos hb a hmono ha
  intro θ hθ hθone
  let t := (θ+1)/2
  have hθt : θ < t := by dsimp [t]; linarith
  have ht : t < 1 := by dsimp [t]; linarith
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hdense t (hθ.trans hθt) ht)
  have hlim := (tendsto_rpow_atTop (sub_pos.mpr hθt)).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
  obtain ⟨M, hM⟩ := eventually_atTop.1 (hlim.eventually_ge_atTop ((2 : ℝ)^θ))
  filter_upwards [eventually_ge_atTop (N+1), eventually_ge_atTop (M+1),
    eventually_ge_atTop (2 : ℕ)] with X hXN hXM hX
  let y := X-1
  have hy : y+1 = X := by dsimp [y]; omega
  have hypos : 0 < (y : ℝ) := by exact_mod_cast (show 0 < y by dsimp [y]; omega)
  have hle : (X : ℝ) ≤ 2 * (y : ℝ) := by
    exact_mod_cast (show X ≤ 2*y by omega)
  have hs := hN y (by omega : N ≤ y)
  rw [hy] at hs
  have hm := hM y (by omega : M ≤ y)
  calc
    (X : ℝ)^θ ≤ (2 * (y : ℝ))^θ := Real.rpow_le_rpow (Nat.cast_nonneg _) hle hθ.le
    _ = (2 : ℝ)^θ * (y : ℝ)^θ := Real.mul_rpow (by norm_num) hypos.le
    _ ≤ (y : ℝ)^(t-θ) * (y : ℝ)^θ := mul_le_mul_of_nonneg_right hm (by positivity)
    _ = (y : ℝ)^t := by rw [← Real.rpow_add hypos, sub_add_cancel]
    _ ≤ _ := hs

/-- Champernowne's real is normal in its construction base. -/
theorem isNormalReal_champernowne {b : ℕ} (hb : 2 ≤ b) :
    isNormalReal b (numeralConcatenationReal b hb (fun n => n+1) (fun _ => Nat.succ_pos _)) := by
  apply isNormalReal_copelandErdos hb _ (fun _ _ h => Nat.succ_lt_succ h)
  intro θ hθ hθone
  have hcount (X : ℕ) (hX : 1 ≤ X) : selectedNumeralCount (fun n => n+1) X = X-1 := by
    have hn : X-1+1 = X := by omega
    rw [← selectedNumeralCount_at_term (a := fun n => n+1) (by simp)
      (fun _ _ h => Nat.succ_lt_succ h) (X-1), hn]
  have hlim := (tendsto_rpow_neg_atTop (sub_pos.mpr hθone)).comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
  have hsmall := hlim.eventually_lt_const (show (0 : ℝ) < 1/2 by norm_num)
  filter_upwards [hsmall, eventually_ge_atTop (2 : ℕ)] with n hn hn2
  have hnR : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  change (n : ℝ) ^ (-(1-θ)) < 1/2 at hn
  rw [neg_sub, Real.rpow_sub (by positivity), Real.rpow_one] at hn
  have hhalf := (div_lt_iff₀ (show 0 < (n : ℝ) by positivity)).1 hn
  rw [hcount n (by omega), Nat.cast_sub (by omega : 1 ≤ n), Nat.cast_one]
  linarith

end Normality
