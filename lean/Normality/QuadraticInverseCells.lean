module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace Normality

private theorem quadratic_sub_eq (δ x y : ℝ) :
    (y^2 + δ*y) - (x^2 + δ*x) = (y-x) * (y+x+δ) := by ring

/-- The nonnegative inverse branch of the quadratic. -/
noncomputable def quadraticInverse (δ y : ℝ) : ℝ :=
  Real.sqrt (y + (δ/2)^2) - δ/2

theorem quadraticInverse_monotone (δ : ℝ) : Monotone (quadraticInverse δ) := by
  intro x y h
  exact sub_le_sub_right (Real.sqrt_le_sqrt (add_le_add_left h _)) _

/-- Every nonnegative output of a quadratic with nonnegative linear
coefficient has a unique nonnegative preimage. -/
theorem quadratic_existsUnique_nonneg_preimage {δ y : ℝ}
    (hδ : 0 ≤ δ) (hy : 0 ≤ y) :
    ∃! x : ℝ, 0 ≤ x ∧ x^2 + δ*x = y := by
  let r := Real.sqrt (y + (δ/2)^2)
  have hr : r^2 = y + (δ/2)^2 := Real.sq_sqrt (by positivity)
  have hδr : δ/2 ≤ r := by
    apply Real.le_sqrt_of_sq_le
    linarith
  refine ⟨quadraticInverse δ y, ⟨sub_nonneg.mpr hδr, ?_⟩, ?_⟩
  · change (r-δ/2)^2 + δ*(r-δ/2) = y
    nlinarith
  intro x ⟨hx, he⟩
  change x = r-δ/2
  have heq : (x - (r-δ/2)) * (x + (r-δ/2) + δ) = 0 := by
    nlinarith
  rcases mul_eq_zero.mp heq with h | h
  · linarith
  · linarith

theorem quadraticInverse_nonneg_and_apply {δ y : ℝ} (hy : 0 ≤ y) :
    0 ≤ quadraticInverse δ y ∧ (quadraticInverse δ y)^2 + δ*quadraticInverse δ y = y := by
  have hr : (Real.sqrt (y+(δ/2)^2))^2 = y+(δ/2)^2 := Real.sq_sqrt (by positivity)
  unfold quadraticInverse
  constructor
  · apply sub_nonneg.mpr
    apply Real.le_sqrt_of_sq_le
    linarith
  · nlinarith

private theorem quadratic_strictMonoOn {δ : ℝ} (hδ : 0 ≤ δ) :
    StrictMonoOn (fun n : ℝ => n^2+δ*n) (Set.Ici 0) := by
  intro a ha b hb hab
  change 0 ≤ a at ha
  have hp : 0 < (b-a)*(b+a+δ) := mul_pos (by linarith) (by linarith only [hδ, ha, hab])
  rw [← quadratic_sub_eq] at hp
  exact sub_pos.mp hp

/-- A half-open output interval pulls back on natural inputs to a
half-open interval of the ceilings of the inverse endpoints. -/
theorem quadratic_mem_Ico_iff_ceil_inverse (δ n : ℕ) {a b : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ((n : ℝ)^2+δ*(n : ℝ)) ∈ Set.Ico a b ↔
      n ∈ Finset.Ico ⌈quadraticInverse δ a⌉₊ ⌈quadraticInverse δ b⌉₊ := by
  obtain ⟨ha₀, ha₁⟩ := quadraticInverse_nonneg_and_apply (δ := δ) ha
  obtain ⟨hb₀, hb₁⟩ := quadraticInverse_nonneg_and_apply (δ := δ) hb
  have hm := quadratic_strictMonoOn (Nat.cast_nonneg (α := ℝ) δ)
  rw [Set.mem_Ico, Finset.mem_Ico, Nat.ceil_le, Nat.lt_ceil]
  simpa only [ha₁, hb₁] using and_congr (hm.le_iff_le ha₀ (Nat.cast_nonneg n))
    (hm.lt_iff_lt (Nat.cast_nonneg n) hb₀)

private theorem quadraticInverseWidth_bounds {δ x u v y : ℝ}
    (hδ : 0 ≤ δ) (hx : 0 < x) (hxu : x ≤ u) (huv : u ≤ v) (hvy : v ≤ y) :
    ((v^2+δ*v)-(u^2+δ*u)) / (2*y+δ) ≤ v-u ∧
      v-u ≤ ((v^2+δ*v)-(u^2+δ*u)) / (2*x+δ) := by
  have hy : 0 < y := hx.trans_le (hxu.trans (huv.trans hvy))
  rw [quadratic_sub_eq, div_le_iff₀ (by linarith : 0 < 2*y+δ),
    le_div_iff₀ (by linarith : 0 < 2*x+δ)]
  exact ⟨mul_le_mul_of_nonneg_left (by linarith) (sub_nonneg.mpr huv),
    mul_le_mul_of_nonneg_left (by linarith) (sub_nonneg.mpr huv)⟩

/-- For complete output cells of common width, the error in total
preimage width telescopes. The selected interval in each cell has
fractional width p. The estimate uses only the quadratic inverse slopes. -/
theorem quadraticInverseCells_abs_sum_le (δ p q : ℝ) (N : ℕ)
    (x u v : ℕ → ℝ) (hδ : 0 ≤ δ) (hp : 0 ≤ p)
    (hx : ∀ i ≤ N, 0 < x i)
    (horder : ∀ i < N, x i ≤ u i ∧ u i ≤ v i ∧ v i ≤ x (i+1))
    (hcell : ∀ i < N,
      (x (i+1))^2+δ*x (i+1) - ((x i)^2+δ*x i) = q)
    (hpart : ∀ i < N, (v i)^2+δ*v i - ((u i)^2+δ*u i) = p*q) :
    |∑ i ∈ Finset.range N, ((v i-u i) - p*(x (i+1)-x i))| ≤
      p*q/(2*x 0+δ) - p*q/(2*x N+δ) := by
  let D (i : ℕ) := p*q/(2*x i+δ)
  have hlocal (i : ℕ) (hi : i < N) :
      |(v i-u i) - p*(x (i+1)-x i)| ≤ D i - D (i+1) := by
    obtain ⟨hxu, huv, hvy⟩ := horder i hi
    have hx0 := hx i hi.le
    obtain ⟨hlo, hhi⟩ := quadraticInverseWidth_bounds hδ hx0 hxu huv hvy
    rw [hpart i hi] at hlo hhi
    have hxy := hxu.trans (huv.trans hvy)
    obtain ⟨hcelllo, hcellhi⟩ :=
      quadraticInverseWidth_bounds hδ hx0 (le_refl (x i)) hxy (le_refl (x (i+1)))
    rw [hcell i hi] at hcelllo hcellhi
    have hc₁ : D (i+1) ≤ p*(x (i+1)-x i) := by
      simpa only [D, mul_div_assoc] using mul_le_mul_of_nonneg_left hcelllo hp
    have hc₂ : p*(x (i+1)-x i) ≤ D i := by
      simpa only [D, mul_div_assoc] using mul_le_mul_of_nonneg_left hcellhi hp
    change D (i+1) ≤ v i-u i at hlo
    change v i-u i ≤ D i at hhi
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  calc
    _ ≤ ∑ i ∈ Finset.range N, |(v i-u i) - p*(x (i+1)-x i)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ Finset.range N, (D i - D (i+1)) :=
      Finset.sum_le_sum (fun i hi => hlocal i (Finset.mem_range.mp hi))
    _ = D 0 - D N := by
      have ht (n : ℕ) : (∑ i ∈ Finset.range n, (D i - D (i+1))) = D 0 - D n := by
        induction n with
        | zero => simp
        | succ j ih =>
          rw [Finset.sum_range_succ, ih]
          ring
      exact ht N

/-- Counting natural inputs in a half-open interval differs from its
real length by at most one, including the case of integral endpoints. -/
theorem natInterval_count_abs_sub_length_le {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v) :
    |((Finset.Ico ⌈u⌉₊ ⌈v⌉₊).card : ℝ) - (v-u)| ≤ 1 := by
  rw [Nat.card_Ico, Nat.cast_sub (Nat.ceil_mono huv)]
  have hv := hu.trans huv
  exact abs_le.mpr ⟨by linarith [Nat.le_ceil v, Nat.ceil_lt_add_one hu],
    by linarith [Nat.ceil_lt_add_one hv, Nat.le_ceil u]⟩

/-- Rounding the selected preimage intervals to natural inputs costs
at most one unit per complete output cell. -/
theorem quadraticInverseCells_count_abs_sum_le (δ p q : ℝ) (N : ℕ)
    (x u v : ℕ → ℝ) (hδ : 0 ≤ δ) (hp : 0 ≤ p)
    (hx : ∀ i ≤ N, 0 < x i)
    (horder : ∀ i < N, x i ≤ u i ∧ u i ≤ v i ∧ v i ≤ x (i+1))
    (hcell : ∀ i < N,
      (x (i+1))^2+δ*x (i+1) - ((x i)^2+δ*x i) = q)
    (hpart : ∀ i < N, (v i)^2+δ*v i - ((u i)^2+δ*u i) = p*q) :
    |∑ i ∈ Finset.range N,
      (((Finset.Ico ⌈u i⌉₊ ⌈v i⌉₊).card : ℝ) - p*(x (i+1)-x i))| ≤
      N + (p*q/(2*x 0+δ) - p*q/(2*x N+δ)) := by
  let f (i : ℕ) : ℝ := ((Finset.Ico ⌈u i⌉₊ ⌈v i⌉₊).card : ℝ) - (v i-u i)
  let g (i : ℕ) : ℝ := (v i-u i) - p*(x (i+1)-x i)
  rw [show (∑ i ∈ Finset.range N,
    (((Finset.Ico ⌈u i⌉₊ ⌈v i⌉₊).card : ℝ) - p*(x (i+1)-x i))) =
      (∑ i ∈ Finset.range N, f i) + ∑ i ∈ Finset.range N, g i by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    simp only [f, g, sub_add_sub_cancel]]
  have hf : |∑ i ∈ Finset.range N, f i| ≤ N := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans
      ((Finset.sum_le_sum (g := fun _ => (1 : ℝ)) (fun i hi => ?_)).trans_eq (by simp))
    have hi' := Finset.mem_range.mp hi
    obtain ⟨hxu, huv, _⟩ := horder i hi'
    exact natInterval_count_abs_sub_length_le ((hx i hi'.le).le.trans hxu) huv
  exact (abs_add_le _ _).trans (add_le_add hf
    (quadraticInverseCells_abs_sum_le δ p q N x u v hδ hp hx horder hcell hpart))

/-- A clipped output cell of width at most q contributes at most its
inverse-width bound plus one unit for integer rounding. -/
theorem quadraticInverseClippedCell_count_abs_le {δ p q x u v y : ℝ}
    (hδ : 0 ≤ δ) (hp : p ∈ Set.Icc 0 1)
    (hx : 0 < x) (hxu : x ≤ u) (huv : u ≤ v) (hvy : v ≤ y)
    (hq : y^2+δ*y-(x^2+δ*x) ≤ q) :
    |((Finset.Ico ⌈u⌉₊ ⌈v⌉₊).card : ℝ) - p*(y-x)| ≤ q/(2*x+δ)+1 := by
  have hxy := hxu.trans (huv.trans hvy)
  have hyx : y-x ≤ q/(2*x+δ) :=
    (quadraticInverseWidth_bounds hδ hx (le_refl x) hxy (le_refl y)).2.trans
      (div_le_div_of_nonneg_right hq (by linarith))
  have hp₀ : 0 ≤ p*(y-x) := mul_nonneg hp.1 (sub_nonneg.mpr hxy)
  have hp₁ : p*(y-x) ≤ y-x := mul_le_of_le_one_left (sub_nonneg.mpr hxy) hp.2
  have hround := natInterval_count_abs_sub_length_le (hx.le.trans hxu) huv
  have hgap : |(v-u)-p*(y-x)| ≤ q/(2*x+δ) := abs_le.mpr
    ⟨by linarith, by linarith⟩
  rw [← sub_add_sub_cancel (((Finset.Ico ⌈u⌉₊ ⌈v⌉₊).card : ℝ)) (v-u), add_comm]
  exact (abs_add_le _ _).trans (add_le_add hgap hround)

/-- Within an output cell, the residue condition is exactly a shifted
half-open interval. The upper test endpoint may equal the modulus. -/
theorem div_and_mod_mem_Ico_iff_mem_shifted {q n j L U : ℕ}
    (hq : 0 < q) (hU : U ≤ q) :
    n/q = j ∧ n%q ∈ Finset.Ico L U ↔
      n ∈ Finset.Ico (j*q+L) (j*q+U) := by
  rw [Finset.mem_Ico, Finset.mem_Ico]
  constructor
  · rintro ⟨hd, hL, hU'⟩
    have hn := Nat.div_add_mod n q
    rw [hd, Nat.mul_comm q j] at hn
    omega
  · rintro ⟨hL, hU'⟩
    have hlow : j ≤ n/q := (Nat.le_div_iff_mul_le hq).mpr (by omega)
    have hhigh : n/q < j+1 := (Nat.div_lt_iff_lt_mul hq).mpr (by
      rw [Nat.add_mul, Nat.one_mul]
      omega)
    have hd : n/q = j := by omega
    have hn := Nat.div_add_mod n q
    rw [hd, Nat.mul_comm q j] at hn
    exact ⟨hd, by omega⟩

/-- Both the input cutoff and the output-cell residue test can be
expressed by two clipped inverse endpoints. -/
theorem quadratic_cell_filter_eq_inverse (δ A B : ℕ) {q L U : ℕ}
    (hq : 0 < q) (hU : U ≤ q) (j : ℕ) :
    ((Finset.Ico A B).filter (fun n =>
      (n^2+δ*n)/q = j ∧ (n^2+δ*n)%q ∈ Finset.Ico L U)) =
    Finset.Ico
      ⌈quadraticInverse δ (max ((A : ℝ)^2+δ*(A : ℝ)) ((j : ℝ)*q+L))⌉₊
      ⌈quadraticInverse δ (min ((B : ℝ)^2+δ*(B : ℝ)) ((j : ℝ)*q+U))⌉₊ := by
  ext n
  rw [Finset.mem_filter, div_and_mod_mem_Ico_iff_mem_shifted hq hU,
    ← quadratic_mem_Ico_iff_ceil_inverse δ n (by positivity)
      (le_min (by positivity) (by positivity))]
  have hnA : A ≤ n ↔ (A : ℝ)^2+δ*(A : ℝ) ≤ (n : ℝ)^2+δ*(n : ℝ) := by
    exact_mod_cast ((quadratic_strictMonoOn (Nat.cast_nonneg (α := ℝ) δ)).le_iff_le
      (Nat.cast_nonneg A) (Nat.cast_nonneg n)).symm
  have hnB : n < B ↔ (n : ℝ)^2+δ*(n : ℝ) < (B : ℝ)^2+δ*(B : ℝ) := by
    exact_mod_cast ((quadratic_strictMonoOn (Nat.cast_nonneg (α := ℝ) δ)).lt_iff_lt
      (Nat.cast_nonneg n) (Nat.cast_nonneg B)).symm
  simp only [Finset.mem_Ico, Set.mem_Ico, max_le_iff, lt_min_iff, hnA, hnB]
  have hl : j*q+L ≤ n^2+δ*n ↔ (j : ℝ)*q+L ≤ (n : ℝ)^2+δ*(n : ℝ) := by norm_cast
  have hu : n^2+δ*n < j*q+U ↔ (n : ℝ)^2+δ*(n : ℝ) < (j : ℝ)*q+U := by norm_cast
  rw [hl, hu]
  tauto

/-- Exact partition of the residue count by output cells. All touching
cells are retained, including the first and last partial cells. -/
theorem quadratic_residue_count_eq_sum_inverse_cells (δ A B : ℕ)
    {q L U : ℕ} (hq : 0 < q) (hU : U ≤ q) :
    ((Finset.Ico A B).filter (fun n => (n^2+δ*n)%q ∈ Finset.Ico L U)).card =
      ∑ j ∈ Finset.Icc ((A^2+δ*A)/q) ((B^2+δ*B-1)/q),
        (Finset.Ico
          ⌈quadraticInverse δ (max ((A : ℝ)^2+δ*(A : ℝ)) ((j : ℝ)*q+L))⌉₊
          ⌈quadraticInverse δ (min ((B : ℝ)^2+δ*(B : ℝ)) ((j : ℝ)*q+U))⌉₊).card := by
  classical
  let P (n : ℕ) := n^2+δ*n
  let S := (Finset.Ico A B).filter (fun n => P n % q ∈ Finset.Ico L U)
  let J := Finset.Icc (P A/q) ((P B-1)/q)
  have hm : (S : Set ℕ).MapsTo (fun n => P n/q) (J : Set ℕ) := by
    intro n hn
    have hI := Finset.mem_Ico.mp (Finset.mem_filter.mp (Finset.mem_coe.mp hn)).1
    have hP₁ : P A ≤ P n := Nat.add_le_add (Nat.pow_le_pow_left hI.1 2)
      (Nat.mul_le_mul_left δ hI.1)
    have hP₂ : P n < P B := Nat.add_lt_add_of_lt_of_le
      ((pow_lt_pow_left₀ hI.2 (Nat.zero_le n) (by decide : 2 ≠ 0)))
      (Nat.mul_le_mul_left δ hI.2.le)
    exact Finset.mem_coe.mpr (Finset.mem_Icc.mpr ⟨Nat.div_le_div_right hP₁,
      Nat.div_le_div_right (by omega)⟩)
  change S.card = ∑ j ∈ J, _
  rw [Finset.card_eq_sum_card_fiberwise hm]
  apply Finset.sum_congr rfl
  intro j _
  rw [← quadratic_cell_filter_eq_inverse δ A B hq hU j]
  apply congrArg Finset.card
  ext n
  simp only [S, P, Finset.mem_filter]
  tauto

/-- The complete cells of the output grid obey the rounded inverse
estimate with a telescoping endpoint bound. -/
theorem quadratic_grid_complete_cells_le
    (δ j₀ N : ℕ) {q L U : ℕ} (hq : 0 < q) (hj : 0 < j₀) (hLU : L ≤ U) (hU : U ≤ q) :
    |(∑ i ∈ Finset.range N,
      ((Finset.Ico
        ⌈quadraticInverse δ (((j₀+i : ℕ) : ℝ)*q+L)⌉₊
        ⌈quadraticInverse δ (((j₀+i : ℕ) : ℝ)*q+U)⌉₊).card : ℝ)) -
        (((U-L : ℕ) : ℝ)/q) *
          (quadraticInverse δ (((j₀+N : ℕ) : ℝ)*q)-quadraticInverse δ ((j₀ : ℝ)*q))| ≤
      N + ((U-L : ℕ) : ℝ)/(2*quadraticInverse δ ((j₀ : ℝ)*q)+δ) := by
  let x (i : ℕ) := quadraticInverse δ (((j₀+i : ℕ) : ℝ)*q)
  let u (i : ℕ) := quadraticInverse δ (((j₀+i : ℕ) : ℝ)*q+L)
  let v (i : ℕ) := quadraticInverse δ (((j₀+i : ℕ) : ℝ)*q+U)
  let p : ℝ := ((U-L : ℕ) : ℝ)/q
  have hδ : (0 : ℝ) ≤ δ := by positivity
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hp : 0 ≤ p := by dsimp [p]; positivity
  have hx (i : ℕ) : 0 < x i := by
    have hy : (0 : ℝ) < ((j₀+i : ℕ) : ℝ)*q := by positivity
    obtain ⟨h₁, h₂⟩ := quadraticInverse_nonneg_and_apply (δ := (δ : ℝ)) hy.le
    have hne : x i ≠ 0 := by
      intro he
      change (x i)^2 + (δ : ℝ)*x i = _ at h₂
      rw [he, mul_zero, zero_pow (by decide : 2 ≠ 0), zero_add] at h₂
      exact hy.ne' h₂.symm
    exact lt_of_le_of_ne h₁ hne.symm
  have ho (i : ℕ) : x i ≤ u i ∧ u i ≤ v i ∧ v i ≤ x (i+1) := by
    refine ⟨quadraticInverse_monotone _ (le_add_of_nonneg_right (by positivity : (0 : ℝ) ≤ L)),
      quadraticInverse_monotone _ ?_,
      quadraticInverse_monotone _ ?_⟩
    · exact add_le_add_right (show (L : ℝ) ≤ U by exact_mod_cast hLU) _
    · push_cast
      nlinarith [show (U : ℝ) ≤ q by exact_mod_cast hU]
  have hcell (i : ℕ) : (x (i+1))^2+δ*x (i+1) - ((x i)^2+δ*x i) = q := by
    have hh (m : ℕ) : (x m)^2+δ*x m = ((j₀+m : ℕ) : ℝ)*q :=
      (quadraticInverse_nonneg_and_apply (by positivity)).2
    rw [hh, hh]
    push_cast
    ring
  have hwidth : p*q = ((U-L : ℕ) : ℝ) := by
    dsimp [p]
    exact div_mul_cancel₀ _ hqR.ne'
  have hpart (i : ℕ) : (v i)^2+δ*v i - ((u i)^2+δ*u i) = p*q := by
    rw [hwidth]
    simp only [u, v]
    rw [(quadraticInverse_nonneg_and_apply (by positivity : 0 ≤ ((j₀+i : ℕ) : ℝ)*q+U)).2,
      (quadraticInverse_nonneg_and_apply (by positivity : 0 ≤ ((j₀+i : ℕ) : ℝ)*q+L)).2,
      Nat.cast_sub hLU]
    ring
  have h := quadraticInverseCells_count_abs_sum_le δ p q N x u v hδ hp
    (fun i _ => hx i) (fun i _ => ho i) (fun i _ => hcell i) (fun i _ => hpart i)
  have ht (n : ℕ) : (∑ i ∈ Finset.range n, (x (i+1)-x i)) = x n-x 0 := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih]; ring
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ht, hwidth] at h
  have hn : 0 ≤ ((U-L : ℕ) : ℝ)/(2*x N+δ) :=
    div_nonneg (by positivity) (add_nonneg (mul_nonneg (by norm_num) (hx N).le) hδ)
  have hb := h.trans (show _ ≤ (N : ℝ) + ((U-L : ℕ) : ℝ)/(2*x 0+δ) by linarith)
  simpa only [x, u, v, p, Nat.add_zero] using hb

/-- An arbitrary intersection of a target interval with one clipped
output cell obeys the endpoint error bound, including an empty intersection. -/
theorem quadratic_grid_clipped_cell_le (δ : ℕ) {a b l r p q : ℝ}
    (ha : 0 < a) (hab : a ≤ b)
    (hp : p ∈ Set.Icc 0 1) (hq : b-a ≤ q) :
    |((Finset.Ico ⌈quadraticInverse δ (max a l)⌉₊
      ⌈quadraticInverse δ (min b r)⌉₊).card : ℝ) -
        p*(quadraticInverse δ b-quadraticInverse δ a)| ≤
      q/(2*quadraticInverse δ a + δ)+1 := by
  let y₀ := min b (max a l)
  let y₁ := max y₀ (min b r)
  have h₀ : a ≤ y₀ := le_min hab (le_max_left _ _)
  have h₁ : y₀ ≤ y₁ := le_max_left _ _
  have h₂ : y₁ ≤ b := max_le (min_le_left _ _) (min_le_left _ _)
  have hEq : Finset.Ico ⌈quadraticInverse δ (max a l)⌉₊ ⌈quadraticInverse δ (min b r)⌉₊ =
      Finset.Ico ⌈quadraticInverse δ y₀⌉₊ ⌈quadraticInverse δ y₁⌉₊ := by
    by_cases he : max a l ≤ min b r
    · have he' : max a l ≤ b := he.trans (min_le_left _ _)
      simp [y₀, y₁, min_eq_right he', max_eq_right he]
    · have hle := le_of_not_ge he
      have hceil := Nat.ceil_mono (quadraticInverse_monotone (δ : ℝ) hle)
      have hy : min b r ≤ y₀ := le_min (min_le_left _ _) hle
      rw [show y₁ = y₀ from max_eq_left hy, Finset.Ico_eq_empty_of_le hceil]
      simp
  rw [hEq]
  have hx : 0 < quadraticInverse δ a := by
    obtain ⟨h₀, h₁⟩ := quadraticInverse_nonneg_and_apply (δ := (δ : ℝ)) ha.le
    by_contra! hn
    rw [show quadraticInverse δ a = 0 from le_antisymm hn h₀] at h₁
    simp at h₁
    linarith
  apply quadraticInverseClippedCell_count_abs_le (Nat.cast_nonneg δ) hp hx
    (quadraticInverse_monotone _ h₀) (quadraticInverse_monotone _ h₁)
    (quadraticInverse_monotone _ h₂)
  rw [(quadraticInverse_nonneg_and_apply (ha.le.trans hab)).2,
    (quadraticInverse_nonneg_and_apply ha.le).2]
  exact hq

/-- The exact inverse-cell sum has error bounded by the number of
complete cells plus the endpoint contributions. -/
theorem quadratic_grid_sum_le (δ F J : ℕ) {q L U : ℕ} {a b : ℝ}
    (hq : 0 < q) (hLU : L ≤ U) (hU : U ≤ q)
    (ha : 0 < a) (hab : a ≤ b) (hF : F ≤ J)
    (ha₀ : (F : ℝ)*q ≤ a) (ha₁ : a ≤ ((F+1 : ℕ) : ℝ)*q)
    (hb₀ : (J : ℝ)*q ≤ b) (hb₁ : b ≤ ((J+1 : ℕ) : ℝ)*q) :
    |(∑ j ∈ Finset.Icc F J, ((Finset.Ico
      ⌈quadraticInverse δ (max a ((j : ℝ)*q+L))⌉₊
      ⌈quadraticInverse δ (min b ((j : ℝ)*q+U))⌉₊).card : ℝ)) -
        (((U-L : ℕ) : ℝ)/q)*(quadraticInverse δ b-quadraticInverse δ a)| ≤
      (J : ℝ) + 2 + 3*((q : ℝ)/(2*quadraticInverse δ a+δ)) := by
  classical
  let Q (x : ℝ) := quadraticInverse δ x
  let D := (q : ℝ)/(2*Q a+δ)
  let p : ℝ := ((U-L : ℕ) : ℝ)/q
  let f (j : ℕ) : ℝ := ((Finset.Ico
      ⌈Q (max a ((j : ℝ)*q+L))⌉₊ ⌈Q (min b ((j : ℝ)*q+U))⌉₊).card : ℝ)
  have q0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hp : p ∈ Set.Icc 0 1 := ⟨by dsimp [p]; positivity, (div_le_one q0).mpr (by
    exact_mod_cast (Nat.sub_le U L).trans hU)⟩
  have hQa : 0 < Q a := by
    obtain ⟨h₀, h₁⟩ := quadraticInverse_nonneg_and_apply (δ := (δ : ℝ)) ha.le
    by_contra! hn
    rw [show quadraticInverse δ a = 0 from le_antisymm hn h₀] at h₁
    simp at h₁
    linarith
  have hden : 0 < 2*Q a+δ := by positivity
  have hD : 0 ≤ D := div_nonneg q0.le hden.le
  have hdenle (z : ℝ) (hz : a ≤ z) : (q : ℝ)/(2*Q z+δ) ≤ D := by
    have hQ := quadraticInverse_monotone (δ : ℝ) hz
    exact div_le_div_of_nonneg_left q0.le hden (by linarith)
  change |(∑ j ∈ Finset.Icc F J, f j) - p*(Q b-Q a)| ≤ (J : ℝ)+2+3*D
  rcases eq_or_lt_of_le hF with rfl | hlt
  · simp only [Finset.Icc_self, Finset.sum_singleton]
    have hw : b-a ≤ q := by
      push_cast at hb₁
      linarith
    have h := quadratic_grid_clipped_cell_le δ ha hab hp hw (l := (F : ℝ)*q+L)
      (r := (F : ℝ)*q+U)
    exact h.trans (by change D+1 ≤ _; linarith [Nat.cast_nonneg (α := ℝ) F])
  let c := (((F+1 : ℕ) : ℝ)*q)
  let d := (J : ℝ)*q
  let N := J-(F+1)
  have hcd : c ≤ d := mul_le_mul_of_nonneg_right (by exact_mod_cast hlt) q0.le
  have hac : a ≤ c := ha₁
  have hdb : d ≤ b := hb₀
  have hwF : c-a ≤ q := by dsimp [c]; push_cast; linarith
  have hwJ : b-d ≤ q := by dsimp [d]; push_cast at hb₁; linarith
  have hFerror : |f F-p*(Q c-Q a)| ≤ D+1 := by
    have hcU : (F : ℝ)*q+U ≤ c := by
      dsimp [c]; push_cast; linarith [show (U : ℝ) ≤ q by exact_mod_cast hU]
    have hcB := hcU.trans (hcd.trans hdb)
    simpa only [f, Q, min_eq_right hcU, min_eq_right hcB, D] using
      quadratic_grid_clipped_cell_le δ ha hac hp hwF (l := (F : ℝ)*q+L) (r := (F : ℝ)*q+U)
  have hJerror : |f J-p*(Q b-Q d)| ≤ D+1 := by
    have hdL : d ≤ (J : ℝ)*q+L := le_add_of_nonneg_right (by positivity)
    have haL := hac.trans (hcd.trans hdL)
    have hz := quadratic_grid_clipped_cell_le δ (ha.trans_le (hac.trans hcd)) hdb hp hwJ
      (l := (J : ℝ)*q+L) (r := (J : ℝ)*q+U)
    have hz' : |f J-p*(Q b-Q d)| ≤ (q : ℝ)/(2*Q d+δ)+1 := by
      simpa only [f, Q, max_eq_right hdL, max_eq_right haL] using hz
    exact hz'.trans (by linarith [hdenle d (hac.trans hcd)])
  have hidx : F+1+N = J := Nat.add_sub_of_le hlt
  have hInner (i : ℕ) (hi : i ∈ Finset.range N) :
      f (F+1+i) = ((Finset.Ico
        ⌈Q ((((F+1+i : ℕ) : ℝ)*q)+L)⌉₊
        ⌈Q ((((F+1+i : ℕ) : ℝ)*q)+U)⌉₊).card : ℝ) := by
    have hp₁ : c ≤ ((F+1+i : ℕ) : ℝ)*q :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.le_add_right (F+1) i) q0.le
    have hp₂ : ((F+1+i : ℕ) : ℝ)*q+U ≤ d := by
      have hJ : F+1+i+1 ≤ J := by have := Finset.mem_range.mp hi; omega
      have ht := mul_le_mul_of_nonneg_right
        (show ((F+1+i+1 : ℕ) : ℝ) ≤ J by exact_mod_cast hJ) q0.le
      push_cast at ht ⊢
      nlinarith [show (U : ℝ) ≤ q by exact_mod_cast hU]
    have hdL : a ≤ ((F+1+i : ℕ) : ℝ)*q+L :=
      hac.trans (hp₁.trans (le_add_of_nonneg_right (by positivity)))
    simp only [f, max_eq_right hdL, min_eq_right (hp₂.trans hdb)]
  have hInnerError : |(∑ i ∈ Finset.range N, f (F+1+i))-p*(Q d-Q c)| ≤ (N : ℝ)+D := by
    have h₁ := quadratic_grid_complete_cells_le δ (F+1) N hq (by omega) hLU hU
    rw [hidx] at h₁
    have h₂ : ((U-L : ℕ) : ℝ)/(2*Q c+δ) ≤ D := by
      have hz : 0 < 2*Q c+δ := hden.trans_le (by
        have := quadraticInverse_monotone (δ : ℝ) hac
        linarith)
      exact (div_le_div_of_nonneg_right
        (show ((U-L : ℕ) : ℝ) ≤ q by exact_mod_cast (Nat.sub_le U L).trans hU) hz.le).trans
          (hdenle c hac)
    rw [Finset.sum_congr rfl hInner]
    exact h₁.trans (by change (N : ℝ)+_ ≤ _; linarith)
  have hset : Finset.Icc F J = insert F (insert J (Finset.Ico (F+1) J)) := by
    ext i
    simp only [Finset.mem_Icc, Finset.mem_insert, Finset.mem_Ico]
    omega
  rw [hset, Finset.sum_insert (by simp [show F ≠ J by omega]),
    Finset.sum_insert (by simp), Finset.sum_Ico_eq_sum_range]
  have hN : (N : ℝ) ≤ J := by exact_mod_cast Nat.sub_le J (F+1)
  obtain ⟨h₁, h₂⟩ := abs_le.mp hFerror
  obtain ⟨h₃, h₄⟩ := abs_le.mp hJerror
  obtain ⟨h₅, h₆⟩ := abs_le.mp hInnerError
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The inverse cell argument controls the discrepancy on any positive
natural input interval, including a cutoff falling inside a cell. -/
theorem quadraticResidueInterval_inverseBound (δ A B : ℕ) {q L U : ℕ}
    (hA : 0 < A) (hAB : A < B) (hq : 0 < q) (hLU : L ≤ U) (hU : U ≤ q) :
    |(((Finset.Ico A B).filter (fun n => (n^2+δ*n)%q ∈ Finset.Ico L U)).card : ℝ) -
      (((U-L : ℕ) : ℝ)/q)*((B : ℝ)-A)| ≤
      ((B : ℝ)^2+δ*(B : ℝ))/q + 2 + 3*((q : ℝ)/(2*(A : ℝ)+δ)) := by
  let P (n : ℕ) := n^2+δ*n
  let F := P A / q
  let J := (P B-1) / q
  let a : ℝ := P A
  let b : ℝ := P B
  have hPa : 0 < P A := by dsimp [P]; positivity
  have hP : P A < P B := Nat.add_lt_add_of_lt_of_le
    (pow_lt_pow_left₀ hAB (Nat.zero_le A) (by decide : 2 ≠ 0))
    (Nat.mul_le_mul_left δ hAB.le)
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have ha₀n : F*q ≤ P A := Nat.div_mul_le_self _ _
  have ha₁n : P A < (F+1)*q := (Nat.div_lt_iff_lt_mul hq).mp (Nat.lt_succ_self F)
  have hb₀n : J*q ≤ P B-1 := Nat.div_mul_le_self _ _
  have hb₁n : P B-1 < (J+1)*q := (Nat.div_lt_iff_lt_mul hq).mp (Nat.lt_succ_self J)
  have hF : F ≤ J := Nat.div_le_div_right (by omega)
  have h := quadratic_grid_sum_le δ F J hq hLU hU (a := a) (b := b)
    (by dsimp only [a]; exact_mod_cast hPa) (by dsimp only [a, b]; exact_mod_cast hP.le) hF
    (by dsimp only [a]; exact_mod_cast ha₀n) (by dsimp only [a]; exact_mod_cast ha₁n.le)
    (by dsimp only [b]; exact_mod_cast hb₀n.trans (Nat.sub_le _ _))
    (by dsimp only [b]; exact_mod_cast (show P B ≤ (J+1)*q by omega))
  have hInv (n : ℕ) : quadraticInverse δ (P n : ℝ) = (n : ℝ) := by
    obtain ⟨hz, he⟩ := quadraticInverse_nonneg_and_apply (δ := (δ : ℝ))
      (Nat.cast_nonneg (α := ℝ) (P n))
    apply (quadratic_strictMonoOn (Nat.cast_nonneg (α := ℝ) δ)).injOn
      hz (Nat.cast_nonneg n)
    dsimp only
    rw [he]
    simp [P]
  dsimp [a, b] at h
  rw [hInv A, hInv B] at h
  rw [quadratic_residue_count_eq_sum_inverse_cells δ A B hq hU, Nat.cast_sum]
  have hj : (J : ℝ) ≤ (P B : ℝ)/q := (le_div_iff₀ hqR).2 (by
    exact_mod_cast hb₀n.trans (Nat.sub_le _ _))
  have hPB : (P B : ℝ) = (B : ℝ)^2+δ*(B : ℝ) := by simp [P]
  rw [hPB] at hj
  have h' := h.trans (add_le_add_left (add_le_add_left hj 2) _)
  simpa only [P, F, J, Nat.cast_add, Nat.cast_mul, Nat.cast_pow] using h'

end Normality
