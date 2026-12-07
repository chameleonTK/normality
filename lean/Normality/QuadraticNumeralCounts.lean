module

public import Normality.NumeralResidueWindows
public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.Analysis.SpecialFunctions.Log.Sum

@[expose] public section

namespace Normality

open Filter

/-- Internal occurrences summed over the numerals j²+δj, with 1 ≤ j ≤ X. -/
noncomputable def quadraticNumeralCount {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (δ X : ℕ) : ℕ :=
  ∑ i ∈ Finset.range X,
    finiteWordOccurrenceCount (numeralWord b hb ((i+1)^2 + δ*(i+1))) w

/-- Summing by the number of trailing digits, each term is a residue
count over the input cutoff with a minimum size for the output numeral. -/
theorem quadraticNumeralCount_eq_sum_residue {b k : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hk : 0 < k) (δ X : ℕ) :
    quadraticNumeralCount hb w δ X =
      ∑ s ∈ Finset.range ((b.digits (X^2+δ*X)).length + 1 - k),
        ((Finset.range X).filter (fun i =>
          b^(s+k-1) ≤ (i+1)^2+δ*(i+1) ∧
          ((i+1)^2+δ*(i+1)) % b^(s+k) ∈
            Finset.Ico (numeralWindowValue w * b^s)
              ((numeralWindowValue w + 1) * b^s))).card := by
  classical
  let g (i : ℕ) := i^2+δ*i
  let L := (b.digits (g X)).length + 1 - k
  let P (i s : ℕ) := g (i+1) % b^(s+k) ∈
    Finset.Ico (numeralWindowValue w * b^s) ((numeralWindowValue w + 1) * b^s)
  change _ = ∑ s ∈ Finset.range L,
    ((Finset.range X).filter (fun i => b^(s+k-1) ≤ g (i+1) ∧ P i s)).card
  unfold quadraticNumeralCount
  simp_rw [finiteWordOccurrenceCount_numeral_eq_sum_residue hb, Finset.card_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  have hiX : i+1 ≤ X := Finset.mem_range.mp hi
  have hmono : Monotone g := fun _ _ h =>
    Nat.add_le_add (Nat.pow_le_pow_left h 2) (Nat.mul_le_mul_left δ h)
  have hle : (b.digits (g (i+1))).length + 1 - k ≤ L := by
    dsimp [L]
    exact Nat.sub_le_sub_right (Nat.add_le_add_right
      (Nat.le_length_digits_le b _ _ (hmono hiX)) 1) k
  let J := (b.digits (g (i+1))).length + 1 - k
  have hJ (s : ℕ) : s < J ↔ b^(s+k-1) ≤ g (i+1) := by
    rw [← Nat.lt_digits_length_iff (by omega : 1 < b)]
    dsimp [J]
    omega
  change (∑ s ∈ Finset.range J, if P i s then 1 else 0) =
    ∑ s ∈ Finset.range L, if b^(s+k-1) ≤ g (i+1) ∧ P i s then 1 else 0
  calc
    _ = ∑ s ∈ Finset.range J, if b^(s+k-1) ≤ g (i+1) ∧ P i s then 1 else 0 := by
      apply Finset.sum_congr rfl
      intro s hs
      simp [(hJ s).mp (Finset.mem_range.mp hs)]
    _ = _ := by
      apply Finset.sum_subset (Finset.range_mono hle)
      intro s _ hs
      have ht : ¬ b^(s+k-1) ≤ g (i+1) :=
        fun h => hs (Finset.mem_range.mpr ((hJ s).mpr h))
      simp [ht]

private theorem log_quadratic_remainder {x δ : ℝ} (hx : 1 ≤ x) (hδ : δ ∈ Set.Icc 0 1) :
    0 ≤ Real.log (x^2+δ*x) - 2*Real.log x ∧
    Real.log (x^2+δ*x) - 2*Real.log x ≤ Real.log 2 := by
  have hp : 0 < x := zero_lt_one.trans_le hx
  have hd : 0 ≤ δ/x := div_nonneg hδ.1 hp.le
  have hd1 : δ/x ≤ 1 := (div_le_one hp).2 (hδ.2.trans hx)
  rw [show x^2+δ*x = x^2*(1+δ/x) by field_simp,
    Real.log_mul (pow_ne_zero _ hp.ne') (by positivity), Real.log_pow]
  push_cast
  have he : 2*Real.log x + Real.log (1+δ/x) - 2*Real.log x = Real.log (1+δ/x) := by ring
  rw [he]
  exact ⟨Real.log_nonneg (by linarith), Real.log_le_log (by positivity) (by linarith)⟩

/-- The number of positions where a length-`k` window fits inside each
quadratic numeral, summed over the cutoff. -/
def quadraticWindowMass (b k δ X : ℕ) : ℕ :=
  ∑ i ∈ Finset.range X, ((b.digits ((i+1)^2+δ*(i+1))).length + 1 - k)

/-- The deterministic mass of legal window starts has the same quadratic
main term with linear error. This uses digit lengths, independently of
how the starts are distributed among words. -/
theorem quadraticWindowMass_main_term {b δ : ℕ} (hb : 2 ≤ b) (hδ : δ ≤ 1) (k : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ X : ℕ,
      |(quadraticWindowMass b k δ X : ℝ) -
        2 * X * (Real.log X / Real.log b)| ≤ C * X := by
  let G := Real.log (b : ℝ)
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hG : 0 < G := Real.log_pos hbR
  let A : ℝ := (k : ℝ) + 2 + Real.log 2 / G
  have hA : 0 ≤ A := by dsimp [A]; positivity
  refine ⟨A + 2/G, by positivity, ?_⟩
  intro X
  let a (i : ℕ) : ℝ := ↑((b.digits ((i+1)^2+δ*(i+1))).length + 1 - k)
  let f (i : ℕ) : ℝ := Real.log ((i : ℝ)+1)
  have hpt (i : ℕ) : |a i - (2/G)*f i| ≤ A := by
    let n : ℕ := (i+1)^2+δ*(i+1)
    have hn : n ≠ 0 := by dsimp [n]; positivity
    have hlen : (b.digits n).length = b.log n + 1 := Nat.length_digits b n (by omega) hn
    have hℓ₁ : (↑(b.digits n).length : ℝ) ≤ Real.logb b n + 1 := by
      rw [hlen, Nat.cast_add, Nat.cast_one]
      exact add_le_add_left (Real.natLog_le_logb n b) 1
    have hℓ₂ : Real.logb b n ≤ (↑(b.digits n).length : ℝ) := by
      rw [hlen, ← Real.natFloor_logb_natCast b n]
      simpa only [Nat.cast_add, Nat.cast_one] using (Nat.lt_floor_add_one (Real.logb (b : ℝ) n)).le
    have hloN : (b.digits n).length ≤ ((b.digits n).length + 1 - k) + k := by omega
    have hhiN : ((b.digits n).length + 1 - k) ≤ (b.digits n).length + 1 := by omega
    have hlo : (↑(b.digits n).length : ℝ) ≤ a i + k := by
      dsimp [a]
      exact_mod_cast hloN
    have hhi : a i ≤ (↑(b.digits n).length : ℝ) + 1 := by
      dsimp [a]
      exact_mod_cast hhiN
    have hnR : (n : ℝ) = ((i : ℝ)+1)^2+(δ : ℝ)*((i : ℝ)+1) := by push_cast [n]; rfl
    obtain ⟨hr₀, hr₁⟩ := log_quadratic_remainder (show (1 : ℝ) ≤ i+1 by linarith [Nat.cast_nonneg (α := ℝ) i])
      (show (δ : ℝ) ∈ Set.Icc 0 1 from ⟨Nat.cast_nonneg _, by exact_mod_cast hδ⟩)
    have hlog : Real.logb b n - (2/G)*f i =
        (Real.log (n : ℝ) - 2*f i)/G := by
      unfold Real.logb G
      ring
    have hr₀' : 0 ≤ Real.logb b n - (2/G)*f i := by
      rw [hlog, hnR]
      exact div_nonneg hr₀ hG.le
    have hr₁' : Real.logb b n - (2/G)*f i ≤ Real.log 2 / G := by
      rw [hlog, hnR]
      exact div_le_div_of_nonneg_right hr₁ hG.le
    apply abs_le.mpr
    dsimp [A]
    have hp : 0 ≤ Real.log 2 / G := by positivity
    constructor <;> linarith
  let S := ∑ i ∈ Finset.range X, f i
  have hsum : |(∑ i ∈ Finset.range X, a i) - (2/G)*S| ≤ A*X := by
    rw [show (∑ i ∈ Finset.range X, a i) - (2/G)*S =
      ∑ i ∈ Finset.range X, (a i - (2/G)*f i) by
        rw [Finset.sum_sub_distrib, ← Finset.mul_sum]]
    exact (Finset.abs_sum_le_sum_abs _ _).trans
      ((Finset.sum_le_sum (fun i _ => hpt i)).trans_eq (by simp [mul_comm]))
  have hSlower : (X : ℝ)*Real.log X - X ≤ S := by
    rw [show S = Real.log X.factorial by exact Real.sum_log_add_one_eq_log_factorial X,
      ← Real.sum_log_eq_log_factorial X]
    exact Real.le_sum_log_nat X
  have hSupper : S ≤ (X : ℝ)*Real.log X := by
    calc
      S ≤ ∑ _ ∈ Finset.range X, Real.log (X : ℝ) := by
        apply Finset.sum_le_sum
        intro i hi
        exact Real.log_le_log (by positivity)
          (by exact_mod_cast (Nat.succ_le_of_lt (Finset.mem_range.mp hi)))
      _ = _ := by simp
  have hS : |(2/G)*S - 2 * X * (Real.log X/G)| ≤ (2/G)*X := by
    rw [show (2/G)*S - 2 * X * (Real.log X/G) =
      (2/G)*(S-X*Real.log X) by ring, abs_mul, abs_of_nonneg (by positivity : 0 ≤ 2/G)]
    exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨by linarith, by linarith⟩) (by positivity)
  rw [quadraticWindowMass, Nat.cast_sum]
  change |(∑ i ∈ Finset.range X, a i) - 2 * X * (Real.log X/G)| ≤ (A+2/G)*X
  rw [add_mul, ← sub_add_sub_cancel (∑ i ∈ Finset.range X, a i) ((2/G)*S)]
  exact (abs_add_le _ _).trans (add_le_add hsum hS)

/-- A linear discrepancy bound against the exact window mass suffices
for the quadratic fixed-word asymptotic. -/
theorem quadraticNumeralCount_main_term_of_windowMass {b k δ : ℕ}
    (hb : 2 ≤ b) (w : Fin k → Fin b) (hδ : δ ≤ 1)
    (hcount : ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ X : ℕ in atTop,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        (1/(b : ℝ)^k) * quadraticWindowMass b k δ X| ≤ K*X) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ X : ℕ in atTop,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        2 * (1/(b : ℝ)^k) * X * (Real.log X / Real.log b)| ≤ K*X := by
  obtain ⟨K, hK, hcount⟩ := hcount
  obtain ⟨C, hC, hmass⟩ := quadraticWindowMass_main_term hb hδ k
  let p : ℝ := 1/(b : ℝ)^k
  have hp : 0 ≤ p := by dsimp [p]; positivity
  refine ⟨K+p*C, by positivity, ?_⟩
  filter_upwards [hcount] with X hX
  have h := mul_le_mul_of_nonneg_left (hmass X) hp
  have h' : |p * (quadraticWindowMass b k δ X - 2*X*(Real.log X/Real.log b))| ≤
      p*C*X := by
    rw [abs_mul, abs_of_nonneg hp, mul_assoc p C]
    exact h
  rw [mul_sub] at h'
  change |(quadraticNumeralCount hb w δ X : ℝ) -
    2*p*X*(Real.log X/Real.log b)| ≤ (K+p*C)*X
  rw [show 2*p*X*(Real.log X/Real.log b) = p*(2*X*(Real.log X/Real.log b)) by ring,
    add_mul, ← sub_add_sub_cancel (quadraticNumeralCount hb w δ X : ℝ)
      (p*quadraticWindowMass b k δ X)]
  exact (abs_add_le _ _).trans (add_le_add hX h')

/-- For the empty word every available start contributes, so the
quadratic main term follows directly from the deterministic estimate. -/
theorem quadraticNumeralCount_empty_main_term {b δ : ℕ} (hb : 2 ≤ b)
    (w : Fin 0 → Fin b) (hδ : δ ≤ 1) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ X : ℕ,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        2*X*(Real.log X/Real.log b)| ≤ C*X := by
  have hempty (X : ℕ) : quadraticNumeralCount hb w δ X = quadraticWindowMass b 0 δ X := by
    unfold quadraticNumeralCount quadraticWindowMass
    apply Finset.sum_congr rfl
    intro i _
    simp [finiteWordOccurrenceCount]
  simpa only [← hempty] using quadraticWindowMass_main_term hb hδ 0

/-- The arithmetic input from Nakai–Shiokawa for x² or x²+x implies
the common quadratic main term with linear error. -/
theorem quadraticNumeralCount_main_term {b k δ : ℕ} (hb : 2 ≤ b)
    (w : Fin k → Fin b) (hδ : δ ≤ 1)
    (hcount : ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ X : ℕ in atTop,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        (1/(b : ℝ)^k) * X * (Real.log ((X : ℝ)^2 + (δ : ℝ)*X) / Real.log b)| ≤ K*X) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ X : ℕ in atTop,
      |(quadraticNumeralCount hb w δ X : ℝ) -
        2 * (1/(b : ℝ)^k) * X * (Real.log X / Real.log b)| ≤ K*X := by
  obtain ⟨K, hK, hcount⟩ := hcount
  let p : ℝ := 1/(b : ℝ)^k
  have hp : 0 ≤ p := by dsimp [p]; positivity
  have hbR : (1 : ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hlog := Real.log_pos hbR
  let μ := p * (Real.log 2 / Real.log b)
  have hμ : 0 ≤ μ := mul_nonneg hp (div_nonneg (Real.log_nonneg (by norm_num)) hlog.le)
  refine ⟨K+μ, add_nonneg hK hμ, ?_⟩
  filter_upwards [hcount, eventually_ge_atTop (1 : ℕ)] with X hX hX1
  let x : ℝ := X
  let L := Real.log (x^2+(δ : ℝ)*x)
  let G := Real.log b
  have hx : 1 ≤ x := by
    change (1 : ℝ) ≤ (X : ℝ)
    exact_mod_cast hX1
  have hx0 : 0 ≤ x := zero_le_one.trans hx
  obtain ⟨hrem0, hrem⟩ := log_quadratic_remainder hx
    (show (δ : ℝ) ∈ Set.Icc 0 1 from ⟨Nat.cast_nonneg _, by exact_mod_cast hδ⟩)
  change 0 ≤ L - 2*Real.log x at hrem0
  change L - 2*Real.log x ≤ _ at hrem
  have hdiff : |p*x*(L/G) - 2*p*x*(Real.log x/G)| ≤ μ*x := by
    rw [show p*x*(L/G) - 2*p*x*(Real.log x/G) =
      p*x*((L-2*Real.log x)/G) by ring, abs_of_nonneg (by positivity)]
    calc
      _ ≤ p*x*(Real.log 2/G) := mul_le_mul_of_nonneg_left
        (div_le_div_of_nonneg_right hrem hlog.le) (mul_nonneg hp hx0)
      _ = _ := by dsimp [μ]; ring
  change |(quadraticNumeralCount hb w δ X : ℝ) - p*x*(L/G)| ≤ K*x at hX
  change |(quadraticNumeralCount hb w δ X : ℝ) - 2*p*x*(Real.log x/G)| ≤ (K+μ)*x
  have h := abs_add_le ((quadraticNumeralCount hb w δ X : ℝ) - p*x*(L/G))
    (p*x*(L/G) - 2*p*x*(Real.log x/G))
  rw [sub_add_sub_cancel] at h
  exact h.trans (by rw [add_mul]; exact add_le_add hX hdiff)

end Normality
