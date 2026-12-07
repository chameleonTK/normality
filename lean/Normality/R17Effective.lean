module

public import Normality.R17FourierCounts

@[expose] public section

/-!
# The effective R17 selection rule

Each stage searches a finite list of dyadic candidates `(c', D)` for one passing a decidable
test at the highest available level `q ≤ p + 1`, where `p` is the current level. The test
checks containment, depth growth, a Liouville certificate with exponent `q`, and lower bounds
for digit-interval counts at the left endpoint in every base `b ≤ q + 1`.
-/

namespace Normality

open Finset

/-! ### The decidable test -/

def Tcont (c m c' D : ℕ) : Prop :=
  m + 2 ≤ D ∧ c * 2 ^ (D - m) ≤ c' ∧ c' + 1 ≤ (c + 1) * 2 ^ (D - m)

def Tgrow (q m D : ℕ) : Prop := (q + 6) * (2 * m + 2) ≤ D ∧ (q + 2) ^ 10 ≤ D

def Tliou (q c' D : ℕ) : Prop :=
  ∃ qq ∈ range (2 ^ D + 1), ∃ A ∈ range (qq + 2), 2 ≤ qq ∧
    (((qq * c' : ℕ) : ℤ) - ((A * 2 ^ D : ℕ) : ℤ)).natAbs * qq ^ q < 2 ^ D ∧
    (((qq * (c' + 1) : ℕ) : ℤ) - ((A * 2 ^ D : ℕ) : ℤ)).natAbs * qq ^ q < 2 ^ D

/-- `r / 2^D` lies in the shrunk digit interval `[d/b + η, (d+1)/b - η)`,
`η = 1/(4(q+1)^2)`. -/
def inShrunk (q b d D r : ℕ) : Prop :=
  4 * (q + 1) ^ 2 * d * 2 ^ D + b * 2 ^ D ≤ 4 * (q + 1) ^ 2 * b * r ∧
    4 * (q + 1) ^ 2 * b * r + b * 2 ^ D < 4 * (q + 1) ^ 2 * (d + 1) * 2 ^ D

instance (q b d D r : ℕ) : Decidable (inShrunk q b d D r) := by
  unfold inShrunk; infer_instance

def pieceCnt (q b d c' D s e : ℕ) : ℕ :=
  ((Ico s e).filter fun j => inShrunk q b d D ((b ^ j * c') % 2 ^ D)).card

/-- Start and end of the piece of cube block `n` in the window range `[wstart b m, wstart b D)`. -/
def pS (b m n : ℕ) : ℕ := max (n ^ 3) (wstart b m)
def pE (b D n : ℕ) : ℕ := min ((n + 1) ^ 3) (wstart b D)

def Tcount (q m c' D : ℕ) : Prop :=
  ∀ b ∈ Icc 2 (q + 1), ∀ d ∈ range b, ∀ n ∈ range (D + 2), pS b m n < pE b D n →
    (pE b D n - pS b m n) * (2 * (q + 1) ^ 2 - b) ≤
      2 * b * (q + 1) ^ 2 * pieceCnt q b d c' D (pS b m n) (pE b D n) + 2 * b * blen n

def Test (q c m c' D : ℕ) : Prop :=
  Tcont c m c' D ∧ Tgrow q m D ∧ Tliou q c' D ∧ Tcount q m c' D

instance (q c m c' D : ℕ) : Decidable (Test q c m c' D) := by
  unfold Test Tcont Tgrow Tliou Tcount; infer_instance

/-! ### The bounded search -/

def candList (B : ℕ) : List (ℕ × ℕ) :=
  (List.range (B + 1)).flatMap fun D => (List.range (2 ^ D)).map fun c' => (c', D)

theorem mem_candList {B c' D : ℕ} : (c', D) ∈ candList B ↔ D ≤ B ∧ c' < 2 ^ D := by
  simp only [candList, List.mem_flatMap, List.mem_range, List.mem_map, Prod.mk.injEq]
  constructor
  · rintro ⟨D', hD', c'', hc'', rfl, rfl⟩; exact ⟨by omega, hc''⟩
  · rintro ⟨hD, hc⟩; exact ⟨D, by omega, c', hc, rfl, rfl⟩

def findAt (q c m B : ℕ) : Option (ℕ × ℕ) :=
  (candList B).find? fun z => decide (Test q c m z.1 z.2)

def tryLevels (c m B : ℕ) : ℕ → Option ((ℕ × ℕ) × ℕ)
  | 0 => (findAt 0 c m B).map fun z => (z, 0)
  | q + 1 =>
      match findAt (q + 1) c m B with
      | some z => some (z, q + 1)
      | none => tryLevels c m B q

/-- The search bound for depth. -/
def bnd (p m : ℕ) : ℕ :=
  (p + 7) * (2 * m + 2) + (p + 3) ^ 10 + (3 * m + 2 ^ (m ^ 2) + 2) * (m + 1) + m + 2051

/-- One effective stage on the state `((c, m), p)`. -/
def effStep (st : (ℕ × ℕ) × ℕ) : (ℕ × ℕ) × ℕ :=
  (tryLevels st.1.1 st.1.2 (bnd st.2 st.1.2) (st.2 + 1)).getD
    ((st.1.1 * 2 ^ (12 * st.1.2 + 2048 - st.1.2), 12 * st.1.2 + 2048), 0)

def effState : ℕ → (ℕ × ℕ) × ℕ
  | 0 => ((0, 0), 0)
  | n + 1 => effStep (effState n)

/-! ### Basic search facts -/

theorem findAt_spec {q c m B : ℕ} {z : ℕ × ℕ} (h : findAt q c m B = some z) :
    Test q c m z.1 z.2 ∧ z.2 ≤ B ∧ z.1 < 2 ^ z.2 := by
  unfold findAt at h
  have hmem := List.mem_of_find?_eq_some h
  have hp := List.find?_some h
  simp only [decide_eq_true_eq] at hp
  obtain ⟨hD, hc⟩ := mem_candList.mp (by simpa using hmem)
  exact ⟨hp, hD, hc⟩

theorem findAt_isSome {q c m B c' D : ℕ} (hD : D ≤ B) (hc : c' < 2 ^ D)
    (ht : Test q c m c' D) : (findAt q c m B).isSome := by
  unfold findAt
  rw [List.find?_isSome]
  exact ⟨(c', D), mem_candList.mpr ⟨hD, hc⟩, by simpa using ht⟩

theorem tryLevels_spec {c m B : ℕ} :
    ∀ {q : ℕ} {z : ℕ × ℕ} {q' : ℕ}, tryLevels c m B q = some (z, q') →
      q' ≤ q ∧ Test q' c m z.1 z.2 ∧ z.2 ≤ B ∧ z.1 < 2 ^ z.2
  | 0, z, q', h => by
      simp only [tryLevels, Option.map_eq_some_iff, Prod.mk.injEq] at h
      obtain ⟨z', hz', rfl, rfl⟩ := h
      exact ⟨le_rfl, findAt_spec hz'⟩
  | q + 1, z, q', h => by
      simp only [tryLevels] at h
      split at h
      · rename_i z' hz'
        simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        exact ⟨le_rfl, findAt_spec hz'⟩
      · obtain ⟨h1, h2⟩ := tryLevels_spec h
        exact ⟨by omega, h2⟩

/-- `tryLevels` returns a level at least `q₀` whenever some level-`q₀` candidate is available. -/
theorem tryLevels_ge {c m B : ℕ} :
    ∀ {q q₀ : ℕ}, q₀ ≤ q → (findAt q₀ c m B).isSome →
      ∃ z q', tryLevels c m B q = some (z, q') ∧ q₀ ≤ q'
  | 0, q₀, hq, hs => by
      obtain rfl : q₀ = 0 := by omega
      obtain ⟨z, hz⟩ := Option.isSome_iff_exists.mp hs
      exact ⟨z, 0, by simp [tryLevels, hz], le_rfl⟩
  | q + 1, q₀, hq, hs => by
      simp only [tryLevels]
      split
      · rename_i z hz
        exact ⟨z, q + 1, rfl, hq⟩
      · rename_i hz
        rcases Nat.lt_or_ge q₀ (q + 1) with h | h
        · exact tryLevels_ge (by omega) hs
        · obtain rfl : q₀ = q + 1 := by omega
          rw [hz] at hs; simp at hs

/-! ### Level zero is always available -/

theorem test_zero {c m : ℕ} (hc : c < 2 ^ m) :
    Test 0 c m (c * 2 ^ (12 * m + 2048 - m)) (12 * m + 2048) := by
  set D := 12 * m + 2048 with hD
  set e := D - m with he
  have hDm : D = m + e := by omega
  have he2 : 4 ≤ 2 ^ e := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ e := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h2D : 2 ^ D = 2 ^ m * 2 ^ e := by rw [hDm, pow_add]
  refine ⟨⟨by omega, le_rfl, by nlinarith⟩, show (0 + 6) * (2 * m + 2) ≤ D ∧ (0 + 2) ^ 10 ≤ D by norm_num; omega, ?_, ?_⟩
  · -- Liouville certificate with exponent zero
    set A := (2 * c) / 2 ^ m
    set r := (2 * c) % 2 ^ m
    have hdiv : 2 * c = A * 2 ^ m + r := by rw [Nat.div_add_mod' (2 * c) (2 ^ m)]
    have hr : r < 2 ^ m := Nat.mod_lt _ (by positivity)
    have hA : A < 2 := by
      apply Nat.div_lt_of_lt_mul; nlinarith
    refine ⟨2, mem_range.mpr (by have := Nat.one_lt_two_pow (show D ≠ 0 by omega); omega),
      A, mem_range.mpr (by omega), le_rfl, ?_, ?_⟩
    · have h1 : 2 * (c * 2 ^ e) = A * 2 ^ D + r * 2 ^ e := by rw [h2D]; nlinarith
      have h2 : r * 2 ^ e < 2 ^ D := by rw [h2D]; exact Nat.mul_lt_mul_of_pos_right hr (by positivity)
      simp only [pow_zero, mul_one]
      generalize 2 * (c * 2 ^ e) = X at h1 ⊢
      generalize A * 2 ^ D = Y at h1 ⊢
      omega
    · have h1 : 2 * (c * 2 ^ e + 1) = A * 2 ^ D + (r * 2 ^ e + 2) := by rw [h2D]; nlinarith
      have h2 : r * 2 ^ e + 2 < 2 ^ D := by
        rw [h2D]
        have : (r + 1) * 2 ^ e ≤ 2 ^ m * 2 ^ e := Nat.mul_le_mul_right _ hr
        nlinarith
      simp only [pow_zero, mul_one]
      generalize 2 * (c * 2 ^ e + 1) = X at h1 ⊢
      generalize A * 2 ^ D = Y at h1 ⊢
      omega
  · intro b hb
    simp at hb

/-! ### What the test guarantees -/

theorem two_pow_eq_mul {m D : ℕ} (h : m ≤ D) : (2 : ℝ) ^ D = 2 ^ m * 2 ^ (D - m) := by
  rw [← pow_add]; congr 1; omega

theorem dyI_subset_of_Tcont {c m c' D : ℕ} (h : Tcont c m c' D) : dyI c' D ⊆ dyI c m := by
  obtain ⟨hD, h1, h2⟩ := h
  have hpow := two_pow_eq_mul (show m ≤ D by omega)
  have hm0 : (0 : ℝ) < 2 ^ m := by positivity
  have he0 : (0 : ℝ) < 2 ^ (D - m) := by positivity
  have h1' : (c : ℝ) * 2 ^ (D - m) ≤ c' := by exact_mod_cast h1
  have h2' : (c' : ℝ) + 1 ≤ ((c : ℝ) + 1) * 2 ^ (D - m) := by exact_mod_cast h2
  intro x ⟨hx1, hx2⟩
  constructor
  · refine le_trans ?_ hx1
    rw [hpow, div_le_div_iff₀ hm0 (by positivity)]
    nlinarith
  · refine hx2.trans ?_
    rw [hpow, div_le_div_iff₀ (by positivity) hm0]
    nlinarith

theorem liouville_of_Tliou {q c' D : ℕ} (h : Tliou q c' D) :
    ∃ A qq : ℤ, 1 < qq ∧ ∀ x ∈ dyI c' D, |(qq : ℝ) * x - A| < 1 / (qq : ℝ) ^ q := by
  obtain ⟨qq, -, A, -, hqq, h1, h2⟩ := h
  refine ⟨A, qq, by omega, fun x ⟨hx1, hx2⟩ => ?_⟩
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hq0 : (0 : ℝ) < (qq : ℝ) ^ q := by
    have : (0 : ℝ) < qq := by exact_mod_cast (show 0 < qq by omega)
    positivity
  -- bounds at the endpoints
  have hend : ∀ y : ℕ, ((((qq * y : ℕ) : ℤ) - ((A * 2 ^ D : ℕ) : ℤ)).natAbs * qq ^ q < 2 ^ D) →
      |((qq : ℤ) : ℝ) * ((y : ℝ) / 2 ^ D) - (A : ℤ)| < 1 / (((qq : ℤ) : ℝ)) ^ q := by
    intro y hy
    have hcast : ((((((qq * y : ℕ) : ℤ) - ((A * 2 ^ D : ℕ) : ℤ)).natAbs : ℕ) : ℝ)) =
        |(qq : ℝ) * y - A * 2 ^ D| := by
      rw [Nat.cast_natAbs, Int.cast_abs]; push_cast; ring_nf
    have hy' : |(qq : ℝ) * y - A * 2 ^ D| * (qq : ℝ) ^ q < 2 ^ D := by
      rw [← hcast]; exact_mod_cast hy
    have heq : ((qq : ℤ) : ℝ) * ((y : ℝ) / 2 ^ D) - ((A : ℤ) : ℝ) =
        ((qq : ℝ) * y - A * 2 ^ D) / 2 ^ D := by
      push_cast; field_simp
    rw [heq, abs_div, abs_of_pos h2D, div_lt_div_iff₀ h2D (by push_cast; exact hq0)]
    push_cast
    linarith
  have hl := hend c' h1
  have hr := hend (c' + 1) (by simpa using h2)
  push_cast at hl hr ⊢
  have hqq : (0 : ℝ) ≤ qq := Nat.cast_nonneg _
  rw [abs_lt] at hl hr ⊢
  obtain ⟨hl1, hl2⟩ := hl
  obtain ⟨hr1, hr2⟩ := hr
  constructor
  · have : (qq : ℝ) * ((c' : ℝ) / 2 ^ D) ≤ qq * x := mul_le_mul_of_nonneg_left hx1 hqq
    linarith
  · have : (qq : ℝ) * x ≤ qq * (((c' : ℝ) + 1) / 2 ^ D) := mul_le_mul_of_nonneg_left hx2 hqq
    linarith

/-! ### Digit transfer from the left endpoint -/

theorem fract_natCast_div_two_pow (N D : ℕ) :
    Int.fract ((N : ℝ) / 2 ^ D) = ((N % 2 ^ D : ℕ) : ℝ) / 2 ^ D := by
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  rw [Int.fract_eq_iff]
  refine ⟨by positivity, ?_, ?_⟩
  · rw [div_lt_one h2D]; exact_mod_cast Nat.mod_lt _ (by positivity)
  · refine ⟨((N / 2 ^ D : ℕ) : ℤ), ?_⟩
    have h := Nat.div_add_mod N (2 ^ D)
    have h' : (N : ℝ) = 2 ^ D * ((N / 2 ^ D : ℕ) : ℝ) + ((N % 2 ^ D : ℕ) : ℝ) := by
      exact_mod_cast h.symm
    rw [h', Int.cast_natCast]; field_simp; ring

theorem digit_eq_of_inShrunk {q b d c' D j : ℕ} (hb : 2 ≤ b) {x : ℝ} (hx : x ∈ dyI c' D)
    (hj : (b : ℝ) ^ j * (4 * ((q : ℝ) + 1) ^ 2) ≤ 2 ^ D)
    (hP : inShrunk q b d D ((b ^ j * c') % 2 ^ D)) :
    ⌊(b : ℝ) * radixOrbit b x j⌋₊ = d := by
  obtain ⟨hx1, hx2⟩ := hx
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  set Q : ℝ := ((q : ℝ) + 1) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  set r : ℕ := (b ^ j * c') % 2 ^ D
  set y : ℝ := (r : ℝ) / 2 ^ D with hy
  obtain ⟨hP1, hP2⟩ := hP
  have hP1' : (4 * Q * d * 2 ^ D + b * 2 ^ D : ℝ) ≤ 4 * Q * b * r := by
    rw [hQ]; exact_mod_cast hP1
  have hP2' : (4 * Q * b * r + b * 2 ^ D : ℝ) < 4 * Q * (d + 1) * 2 ^ D := by
    rw [hQ]; exact_mod_cast hP2
  -- `y ∈ [d/b + 1/(4Q), (d+1)/b - 1/(4Q))`
  have hyl : (d : ℝ) / b + 1 / (4 * Q) ≤ y := by
    rw [hy, div_add_div _ _ hb0.ne' (by positivity), div_le_div_iff₀ (by positivity) h2D]
    nlinarith
  have hyu : y + 1 / (4 * Q) < ((d : ℝ) + 1) / b := by
    rw [hy, div_add_div _ _ h2D.ne' (by positivity), div_lt_div_iff₀ (by positivity) hb0]
    nlinarith
  -- the perturbation
  set δ : ℝ := (b : ℝ) ^ j * (x - c' / 2 ^ D) with hδ
  have hδ0 : 0 ≤ δ := mul_nonneg (by positivity) (by linarith)
  have hδ1 : δ ≤ 1 / (4 * Q) := by
    have hxl : x - c' / 2 ^ D ≤ 1 / 2 ^ D := by
      have : ((c' : ℝ) + 1) / 2 ^ D = c' / 2 ^ D + 1 / 2 ^ D := by ring
      linarith
    calc δ ≤ (b : ℝ) ^ j * (1 / 2 ^ D) := mul_le_mul_of_nonneg_left hxl (by positivity)
      _ ≤ 1 / (4 * Q) := by
        rw [mul_one_div, div_le_div_iff₀ h2D (by positivity), one_mul]; linarith
  have hfr : Int.fract ((b : ℝ) ^ j * x) = y + δ := by
    have hsplit : (b : ℝ) ^ j * x = ((b ^ j * c' : ℕ) : ℝ) / 2 ^ D + δ := by
      rw [hδ]; push_cast; ring
    have hdb : (d : ℝ) + 1 ≤ b := by
      have : d + 1 ≤ b := by
        by_contra h; push Not at h
        have : (b : ℝ) ≤ d := by exact_mod_cast (show b ≤ d by omega)
        have : (1 : ℝ) ≤ (d : ℝ) / b := by rw [le_div_iff₀ hb0]; linarith
        have : 0 ≤ 1 / (4 * Q) := by positivity
        have : y < 1 := by rw [hy, div_lt_one h2D]; exact_mod_cast Nat.mod_lt _ (by positivity)
        linarith
      exact_mod_cast this
    have hlt1 : y + δ < 1 := by
      have : ((d : ℝ) + 1) / b ≤ 1 := by rw [div_le_one hb0]; exact hdb
      linarith
    have hy0 : 0 ≤ y := by positivity
    rw [hsplit, ← add_zero (((b ^ j * c' : ℕ) : ℝ) / 2 ^ D + δ)]
    rw [Int.fract_eq_iff]
    refine ⟨by linarith, by linarith, ?_⟩
    have hf := fract_natCast_div_two_pow (b ^ j * c') D
    obtain ⟨z, hz⟩ := (Int.fract_eq_iff.mp hf).2.2
    exact ⟨z, by rw [← hz]; ring⟩
  unfold radixOrbit
  rw [hfr, Nat.floor_eq_iff (by positivity)]
  constructor
  · have : (d : ℝ) / b ≤ y + δ := by linarith
    rw [div_le_iff₀ hb0] at this; linarith
  · have : y + δ < ((d : ℝ) + 1) / b := by linarith
    rw [lt_div_iff₀ hb0] at this; linarith

theorem inShrunk_iff {q b d D r : ℕ} (hb : 0 < b) :
    inShrunk q b d D r ↔ ((r : ℝ) / 2 ^ D) ∈
      Set.Ico ((d : ℝ) / b + 1 / (4 * ((q : ℝ) + 1) ^ 2))
        (((d : ℝ) + 1) / b - 1 / (4 * ((q : ℝ) + 1) ^ 2)) := by
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  have hQ : (0 : ℝ) < 4 * ((q : ℝ) + 1) ^ 2 := by positivity
  unfold inShrunk
  rw [Set.mem_Ico, div_add_div _ _ hb0.ne' hQ.ne', div_sub_div _ _ hb0.ne' hQ.ne',
    div_le_div_iff₀ (by positivity) h2D, div_lt_div_iff₀ h2D (by positivity)]
  constructor
  · rintro ⟨h1, h2⟩
    have h1' : ((4 * (q + 1) ^ 2 * d * 2 ^ D + b * 2 ^ D : ℕ) : ℝ) ≤ ((4 * (q + 1) ^ 2 * b * r : ℕ) : ℝ) := by
      exact_mod_cast h1
    have h2' : ((4 * (q + 1) ^ 2 * b * r + b * 2 ^ D : ℕ) : ℝ) < ((4 * (q + 1) ^ 2 * (d + 1) * 2 ^ D : ℕ) : ℝ) := by
      exact_mod_cast h2
    push_cast at h1' h2'
    constructor <;> nlinarith
  · rintro ⟨h1, h2⟩
    constructor
    · have : ((4 * (q + 1) ^ 2 * d * 2 ^ D + b * 2 ^ D : ℕ) : ℝ) ≤ ((4 * (q + 1) ^ 2 * b * r : ℕ) : ℝ) := by
        push_cast; nlinarith
      exact_mod_cast this
    · have : ((4 * (q + 1) ^ 2 * b * r + b * 2 ^ D : ℕ) : ℝ) < ((4 * (q + 1) ^ 2 * (d + 1) * 2 ^ D : ℕ) : ℝ) := by
        push_cast; nlinarith
      exact_mod_cast this

/-- Digit count of `x` on positions `[s, e)`. -/
noncomputable def dcnt (b : ℕ) (x : ℝ) (d s e : ℕ) : ℕ :=
  ((Ico s e).filter fun j => ⌊(b : ℝ) * radixOrbit b x j⌋₊ = d).card

theorem pieceCnt_le_dcnt {q b d c' D s e : ℕ} (hb : 2 ≤ b) (he : e ≤ wstart b D) (hD : 1 ≤ D)
    {x : ℝ} (hx : x ∈ dyI c' D) :
    pieceCnt q b d c' D s e ≤ dcnt b x d s e + (4 * (q + 1) ^ 2 + 2) := by
  set g := 4 * (q + 1) ^ 2 + 2 with hg
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have hsplit : pieceCnt q b d c' D s e ≤
      ((Ico s (e - g)).filter fun j => inShrunk q b d D ((b ^ j * c') % 2 ^ D)).card + g := by
    unfold pieceCnt
    calc ((Ico s e).filter fun j => inShrunk q b d D ((b ^ j * c') % 2 ^ D)).card
        ≤ ((Ico s (e - g) ∪ Ico (e - g) e).filter
            fun j => inShrunk q b d D ((b ^ j * c') % 2 ^ D)).card := by
          apply card_le_card; apply filter_subset_filter
          intro j hj; simp only [mem_Ico, mem_union] at hj ⊢; omega
      _ ≤ ((Ico s (e - g)).filter fun j => inShrunk q b d D ((b ^ j * c') % 2 ^ D)).card +
          ((Ico (e - g) e).filter fun j => inShrunk q b d D ((b ^ j * c') % 2 ^ D)).card := by
          rw [filter_union]; exact card_union_le _ _
      _ ≤ _ := by
          gcongr
          refine (card_filter_le _ _).trans ?_
          simp only [Nat.card_Ico]; omega
  refine hsplit.trans (Nat.add_le_add_right ?_ _)
  unfold dcnt
  apply card_le_card
  intro j hj
  simp only [mem_filter, mem_Ico] at hj ⊢
  obtain ⟨⟨hj1, hj2⟩, hP⟩ := hj
  refine ⟨⟨hj1, by omega⟩, digit_eq_of_inShrunk hb hx ?_ hP⟩
  -- `b^j · 4Q ≤ 2^D`
  have hpow : (b : ℝ) ^ (j + g + 1) ≤ (b : ℝ) ^ 2 * 2 ^ D :=
    (pow_le_pow_right₀ hb1 (show j + g + 1 ≤ wstart b D by omega)).trans (pow_wstart_le hb hD)
  have hQ : (4 * ((q : ℝ) + 1) ^ 2) ≤ (b : ℝ) ^ (4 * (q + 1) ^ 2) := by
    have h1 : 4 * (q + 1) ^ 2 < 2 ^ (4 * (q + 1) ^ 2) := Nat.lt_two_pow_self
    have h2 : (2 : ℝ) ^ (4 * (q + 1) ^ 2) ≤ (b : ℝ) ^ (4 * (q + 1) ^ 2) :=
      pow_le_pow_left₀ (by norm_num) (by exact_mod_cast hb) _
    have h1' : ((4 * (q + 1) ^ 2 : ℕ) : ℝ) ≤ (2 : ℝ) ^ (4 * (q + 1) ^ 2) := by exact_mod_cast h1.le
    push_cast at h1'
    linarith
  have hsplitpow : (b : ℝ) ^ (j + g + 1) = (b : ℝ) ^ j * (b : ℝ) ^ (4 * (q + 1) ^ 2) * (b : ℝ) ^ 2 * b := by
    rw [hg]; ring
  have hbj : (0 : ℝ) ≤ (b : ℝ) ^ j := by positivity
  have hb2 : (0 : ℝ) < (b : ℝ) ^ 2 := by positivity
  calc (b : ℝ) ^ j * (4 * ((q : ℝ) + 1) ^ 2) ≤ (b : ℝ) ^ j * (b : ℝ) ^ (4 * (q + 1) ^ 2) :=
        mul_le_mul_of_nonneg_left hQ hbj
    _ ≤ (b : ℝ) ^ j * (b : ℝ) ^ (4 * (q + 1) ^ 2) * b := by
        have : 0 ≤ (b : ℝ) ^ j * (b : ℝ) ^ (4 * (q + 1) ^ 2) := by positivity
        nlinarith
    _ ≤ 2 ^ D := by
        have := hsplitpow ▸ hpow
        have h3 : (b : ℝ) ^ j * (b : ℝ) ^ (4 * (q + 1) ^ 2) * b * (b : ℝ) ^ 2 ≤ 2 ^ D * (b : ℝ) ^ 2 := by
          linarith [this]
        exact le_of_mul_le_mul_right h3 hb2

theorem floor_digit_lt {b : ℕ} (hb : 0 < b) (x : ℝ) (j : ℕ) :
    ⌊(b : ℝ) * radixOrbit b x j⌋₊ < b := by
  have h1 := (radixOrbit_mem_Ico b x j).2
  have h0 := (radixOrbit_mem_Ico b x j).1
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  rw [Nat.floor_lt (by positivity)]
  nlinarith

theorem sum_dcnt {b : ℕ} (hb : 0 < b) (x : ℝ) (s e : ℕ) :
    ∑ d ∈ range b, dcnt b x d s e = e - s := by
  unfold dcnt
  rw [← Nat.card_Ico s e]
  exact (card_eq_sum_card_fiberwise fun j _ => mem_range.mpr (floor_digit_lt hb x j)).symm

theorem pE_sub_pS_le_blen (b m D n : ℕ) : pE b D n - pS b m n ≤ blen n := by
  unfold pE pS blen
  have := min_le_left ((n + 1) ^ 3) (wstart b D)
  have := le_max_left (n ^ 3) (wstart b m)
  omega

/-- **Two-sided digit bound on a tested piece.** -/
theorem dcnt_piece_bound {q m c' D b d n : ℕ} (hT : Tcount q m c' D) (hb : 2 ≤ b)
    (hbq : b ≤ q + 1) (hd : d < b) (hn : n < D + 2) (hlt : pS b m n < pE b D n) (hD : 1 ≤ D)
    {x : ℝ} (hx : x ∈ dyI c' D) :
    |(dcnt b x d (pS b m n) (pE b D n) : ℝ) - ((pE b D n - pS b m n : ℕ) : ℝ) / b| ≤
      3 / 2 * (blen n : ℝ) / (q + 1) + (q + 1) * (4 * ((q : ℝ) + 1) ^ 2 + 2) := by
  set s := pS b m n
  set e := pE b D n
  set ℓ : ℕ := e - s with hℓ
  set Q : ℝ := ((q : ℝ) + 1) ^ 2 with hQ
  set g : ℝ := 4 * ((q : ℝ) + 1) ^ 2 + 2 with hgdef
  set E : ℝ := 3 / 2 * (blen n : ℝ) / Q + g with hE
  have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hQ0 : 0 < Q := by positivity
  have he : e ≤ wstart b D := min_le_right _ _
  have hℓB : (ℓ : ℝ) ≤ blen n := by exact_mod_cast pE_sub_pS_le_blen b m D n
  have hblen0 : (0 : ℝ) ≤ blen n := Nat.cast_nonneg _
  -- lower bound for every digit
  have hlow : ∀ d' < b, (ℓ : ℝ) / b - E ≤ dcnt b x d' s e := by
    intro d' hd'
    have hc := hT b (mem_Icc.mpr ⟨hb, hbq⟩) d' (mem_range.mpr hd') n (mem_range.mpr hn) hlt
    have hpc := pieceCnt_le_dcnt (q := q) (d := d') (s := s) hb he hD hx
    have hc' : (ℓ : ℝ) * (2 * Q - b) ≤ 2 * b * Q * (pieceCnt q b d' c' D s e : ℝ) + 2 * b * blen n := by
      have hsub : ((2 * (q + 1) ^ 2 - b : ℕ) : ℝ) = 2 * Q - b := by
        rw [Nat.cast_sub (by nlinarith)]; push_cast; ring
      have h' : ((ℓ * (2 * (q + 1) ^ 2 - b) : ℕ) : ℝ) ≤
          ((2 * b * (q + 1) ^ 2 * pieceCnt q b d' c' D s e + 2 * b * blen n : ℕ) : ℝ) := by
        exact_mod_cast hc
      rw [Nat.cast_mul, hsub] at h'
      push_cast at h'
      simp only [← hQ] at h'
      linarith
    have hpc' : (pieceCnt q b d' c' D s e : ℝ) ≤ dcnt b x d' s e + g := by
      have := (Nat.cast_le (α := ℝ)).mpr hpc
      push_cast at this
      linarith
    -- divide by `2bQ`
    have hpos : 0 < 2 * b * Q := by positivity
    have key : (ℓ : ℝ) / b - (ℓ : ℝ) / (2 * Q) - (blen n : ℝ) / Q ≤ pieceCnt q b d' c' D s e := by
      have : ((ℓ : ℝ) / b - (ℓ : ℝ) / (2 * Q) - (blen n : ℝ) / Q) * (2 * b * Q) =
          (ℓ : ℝ) * (2 * Q - b) - 2 * b * blen n := by
        field_simp
      have h2 : ((ℓ : ℝ) / b - (ℓ : ℝ) / (2 * Q) - (blen n : ℝ) / Q) * (2 * b * Q) ≤
          (pieceCnt q b d' c' D s e : ℝ) * (2 * b * Q) := by rw [this]; linarith
      exact le_of_mul_le_mul_right h2 hpos
    have hhalf : (ℓ : ℝ) / (2 * Q) ≤ (blen n : ℝ) / (2 * Q) :=
      div_le_div_of_nonneg_right hℓB (by positivity)
    have : (ℓ : ℝ) / b - E ≤ (ℓ : ℝ) / b - (ℓ : ℝ) / (2 * Q) - (blen n : ℝ) / Q - g := by
      rw [hE]
      have : 3 / 2 * (blen n : ℝ) / Q = (blen n : ℝ) / (2 * Q) + (blen n : ℝ) / Q := by
        field_simp; ring
      linarith
    linarith
  have hsum : ∑ d' ∈ range b, (dcnt b x d' s e : ℝ) = ℓ := by
    exact_mod_cast sum_dcnt (by omega) x s e
  have hup : (dcnt b x d s e : ℝ) ≤ (ℓ : ℝ) / b + (b - 1) * E := by
    have hrest : ∑ d' ∈ (range b).erase d, ((ℓ : ℝ) / b - E) ≤
        ∑ d' ∈ (range b).erase d, (dcnt b x d' s e : ℝ) :=
      sum_le_sum fun d' hd' => hlow d' (mem_range.mp (mem_of_mem_erase hd'))
    rw [sum_const, card_erase_of_mem (mem_range.mpr hd), card_range, nsmul_eq_mul] at hrest
    have hsplit := add_sum_erase (range b) (fun d' => (dcnt b x d' s e : ℝ)) (mem_range.mpr hd)
    rw [hsum] at hsplit
    have hcast : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by
      rw [Nat.cast_sub (by omega)]; simp
    rw [hcast] at hrest
    have : (b : ℝ) * ((ℓ : ℝ) / b) = ℓ := by field_simp
    nlinarith
  have hE0 : 0 ≤ E := by positivity
  have hbq' : (b : ℝ) - 1 ≤ q := by
    have : (b : ℝ) ≤ q + 1 := by exact_mod_cast hbq
    linarith
  have hfin : ((b : ℝ) - 1) * E ≤ 3 / 2 * (blen n : ℝ) / (q + 1) + (q + 1) * g := by
    have hq0 : (0 : ℝ) ≤ q := Nat.cast_nonneg _
    calc ((b : ℝ) - 1) * E ≤ (q : ℝ) * E := mul_le_mul_of_nonneg_right hbq' hE0
      _ = (q : ℝ) * (3 / 2 * (blen n : ℝ) / Q) + q * g := by rw [hE]; ring
      _ ≤ 3 / 2 * (blen n : ℝ) / (q + 1) + (q + 1) * g := by
          have h1 : (q : ℝ) * (3 / 2 * (blen n : ℝ) / Q) ≤ 3 / 2 * (blen n : ℝ) / (q + 1) := by
            rw [hQ]
            rw [show (q : ℝ) * (3 / 2 * (blen n : ℝ) / ((q : ℝ) + 1) ^ 2) =
              (3 / 2 * (blen n : ℝ) / ((q : ℝ) + 1)) * ((q : ℝ) / ((q : ℝ) + 1)) by
                field_simp]
            have : (q : ℝ) / ((q : ℝ) + 1) ≤ 1 := by
              rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg q : (0 : ℝ) ≤ q)]
            have : 0 ≤ 3 / 2 * (blen n : ℝ) / ((q : ℝ) + 1) := by positivity
            nlinarith
          have h2 : (q : ℝ) * g ≤ (q + 1) * g := by
            have : 0 ≤ g := by positivity
            nlinarith
          linarith
  rw [abs_le]
  constructor
  · have := hlow d hd
    -- crude: lower deviation ≤ E ≤ bound
    have hE' : E ≤ 3 / 2 * (blen n : ℝ) / (q + 1) + (q + 1) * g := by
      rw [hE]
      have h1 : 3 / 2 * (blen n : ℝ) / Q ≤ 3 / 2 * (blen n : ℝ) / (q + 1) := by
        apply div_le_div_of_nonneg_left (by positivity) (by positivity)
        rw [hQ]; nlinarith [(Nat.cast_nonneg q : (0 : ℝ) ≤ q)]
      have h2 : g ≤ (q + 1) * g := by
        have : 0 ≤ g := by positivity
        have : (1 : ℝ) ≤ q + 1 := by linarith [(Nat.cast_nonneg q : (0 : ℝ) ≤ q)]
        nlinarith
      linarith
    linarith
  · linarith

/-! ### From the analytic stage to the test -/

theorem Tcont_of_subset {c m c' D : ℕ} (hD : m + 2 ≤ D) (h : dyI c' D ⊆ dyI c m) :
    Tcont c m c' D := by
  have hpow := two_pow_eq_mul (show m ≤ D by omega)
  have hm0 : (0 : ℝ) < 2 ^ m := by positivity
  have he0 : (0 : ℝ) < 2 ^ (D - m) := by positivity
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hl : (c' : ℝ) / 2 ^ D ∈ dyI c' D :=
    ⟨le_rfl, div_le_div_of_nonneg_right (by linarith) h2D.le⟩
  have hr : ((c' : ℝ) + 1) / 2 ^ D ∈ dyI c' D :=
    ⟨div_le_div_of_nonneg_right (by linarith) h2D.le, le_rfl⟩
  obtain ⟨hl1, -⟩ := h hl
  obtain ⟨-, hr2⟩ := h hr
  rw [hpow, div_le_div_iff₀ hm0 (by positivity)] at hl1
  rw [hpow, div_le_div_iff₀ (by positivity) hm0] at hr2
  refine ⟨hD, ?_, ?_⟩
  · have : (c : ℝ) * 2 ^ (D - m) ≤ c' := by nlinarith
    exact_mod_cast this
  · have : (c' : ℝ) + 1 ≤ ((c : ℝ) + 1) * 2 ^ (D - m) := by nlinarith
    exact_mod_cast this

theorem Tliou_of_cert {q σ c' D : ℕ} (hqσ : q ≤ σ) (hc' : c' + 1 ≤ 2 ^ D) {A q0 : ℤ}
    (hq0 : 1 < q0) (hq0D : q0 ≤ 2 ^ D)
    (hcert : ∀ x ∈ dyI c' D, |(q0 : ℝ) * x - A| < 1 / (q0 : ℝ) ^ σ) : Tliou q c' D := by
  have h2D : (0 : ℝ) < 2 ^ D := by positivity
  have hq0r : (2 : ℝ) ≤ q0 := by exact_mod_cast hq0
  have hl : (c' : ℝ) / 2 ^ D ∈ dyI c' D :=
    ⟨le_rfl, div_le_div_of_nonneg_right (by linarith) h2D.le⟩
  have hr : ((c' : ℝ) + 1) / 2 ^ D ∈ dyI c' D :=
    ⟨div_le_div_of_nonneg_right (by linarith) h2D.le, le_rfl⟩
  have hpowle : 1 / (q0 : ℝ) ^ σ ≤ 1 / (q0 : ℝ) ^ q :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by linarith) hqσ)
  have hcl := (hcert _ hl).trans_le hpowle
  have hcr := (hcert _ hr).trans_le hpowle
  have hl1 : (c' : ℝ) / 2 ^ D < 1 := by
    rw [div_lt_one h2D]; have : ((c' + 1 : ℕ) : ℝ) ≤ 2 ^ D := by exact_mod_cast hc'
    push_cast at this; linarith
  have hl0 : (0 : ℝ) ≤ (c' : ℝ) / 2 ^ D := by positivity
  have hone : 1 / (q0 : ℝ) ^ q ≤ 1 := by
    rw [div_le_one (by positivity)]; exact one_le_pow₀ (by linarith)
  have hA0 : 0 ≤ A := by
    have := (abs_lt.mp (hcl.trans_le hone)).2
    have h1 : (0 : ℝ) ≤ (q0 : ℝ) * ((c' : ℝ) / 2 ^ D) := by positivity
    have : (-1 : ℝ) < A := by linarith
    have : (-1 : ℤ) < A := by exact_mod_cast this
    omega
  have hAq : A ≤ q0 := by
    have := (abs_lt.mp (hcl.trans_le hone)).1
    have h1 : (q0 : ℝ) * ((c' : ℝ) / 2 ^ D) < q0 := by nlinarith
    have : (A : ℝ) < q0 + 1 := by linarith
    have : A < q0 + 1 := by exact_mod_cast this
    omega
  have hq0D' : q0.toNat ≤ 2 ^ D := by rw [Int.toNat_le]; push_cast; exact hq0D
  refine ⟨q0.toNat, mem_range.mpr (by omega), A.toNat, mem_range.mpr (by omega), by omega, ?_, ?_⟩
  all_goals
    have hq0nat : ((q0.toNat : ℕ) : ℝ) = (q0 : ℝ) := by
      have : ((q0.toNat : ℕ) : ℤ) = q0 := Int.toNat_of_nonneg (by omega)
      exact_mod_cast this
    have hAnat : ((A.toNat : ℕ) : ℝ) = (A : ℝ) := by
      have : ((A.toNat : ℕ) : ℤ) = A := Int.toNat_of_nonneg hA0
      exact_mod_cast this
  · -- left endpoint
    have key : ((((q0.toNat * c' : ℕ) : ℤ) - ((A.toNat * 2 ^ D : ℕ) : ℤ)).natAbs : ℝ) *
        ((q0.toNat ^ q : ℕ) : ℝ) < ((2 ^ D : ℕ) : ℝ) := by
      rw [Nat.cast_natAbs, Int.cast_abs]
      push_cast
      rw [hq0nat, hAnat]
      have heq : (q0 : ℝ) * c' - A * 2 ^ D = ((q0 : ℝ) * ((c' : ℝ) / 2 ^ D) - A) * 2 ^ D := by
        field_simp
      rw [heq, abs_mul, abs_of_pos h2D]
      have hpos : (0 : ℝ) < (q0 : ℝ) ^ q := by positivity
      rw [lt_div_iff₀ hpos] at hcl
      nlinarith [abs_nonneg ((q0 : ℝ) * ((c' : ℝ) / 2 ^ D) - A)]
    exact_mod_cast key
  · -- right endpoint
    have key : ((((q0.toNat * (c' + 1) : ℕ) : ℤ) - ((A.toNat * 2 ^ D : ℕ) : ℤ)).natAbs : ℝ) *
        ((q0.toNat ^ q : ℕ) : ℝ) < ((2 ^ D : ℕ) : ℝ) := by
      rw [Nat.cast_natAbs, Int.cast_abs]
      push_cast
      rw [hq0nat, hAnat]
      have heq : (q0 : ℝ) * ((c' : ℝ) + 1) - A * 2 ^ D =
          ((q0 : ℝ) * (((c' : ℝ) + 1) / 2 ^ D) - A) * 2 ^ D := by
        field_simp
      rw [heq, abs_mul, abs_of_pos h2D]
      have hpos : (0 : ℝ) < (q0 : ℝ) ^ q := by positivity
      rw [lt_div_iff₀ hpos] at hcr
      nlinarith [abs_nonneg ((q0 : ℝ) * (((c' : ℝ) + 1) / 2 ^ D) - A)]
    exact_mod_cast key

/-- The shrunk digit interval. -/
noncomputable def shU (q b d : ℕ) : ℝ := (d : ℝ) / b + 1 / (4 * ((q : ℝ) + 1) ^ 2)
noncomputable def shV (q b d : ℕ) : ℝ := ((d : ℝ) + 1) / b - 1 / (4 * ((q : ℝ) + 1) ^ 2)

theorem pieceCnt_eq_count {q b d c' D s e : ℕ} (hb : 0 < b) :
    pieceCnt q b d c' D s e = ((range (e - s)).filter fun j =>
      Int.fract ((b : ℝ) ^ (s + j) * ((c' : ℝ) / 2 ^ D)) ∈ Set.Ico (shU q b d) (shV q b d)).card := by
  unfold pieceCnt
  refine card_nbij' (fun j => j - s) (fun j => s + j) ?_ ?_ ?_ ?_
  · intro j hj
    simp only [coe_filter, mem_Ico, Set.mem_setOf_eq, mem_range] at hj ⊢
    obtain ⟨⟨h1, h2⟩, hP⟩ := hj
    refine ⟨by omega, ?_⟩
    rw [show s + (j - s) = j by omega]
    have hfr : Int.fract ((b : ℝ) ^ j * ((c' : ℝ) / 2 ^ D)) = (((b ^ j * c') % 2 ^ D : ℕ) : ℝ) / 2 ^ D := by
      rw [← fract_natCast_div_two_pow]; push_cast; ring_nf
    rw [hfr]
    exact (inShrunk_iff hb).mp hP
  · intro j hj
    simp only [coe_filter, mem_Ico, Set.mem_setOf_eq, mem_range] at hj ⊢
    obtain ⟨h1, hP⟩ := hj
    refine ⟨by omega, ?_⟩
    have hfr : Int.fract ((b : ℝ) ^ (s + j) * ((c' : ℝ) / 2 ^ D)) =
        (((b ^ (s + j) * c') % 2 ^ D : ℕ) : ℝ) / 2 ^ D := by
      rw [← fract_natCast_div_two_pow]; push_cast; ring_nf
    rw [hfr] at hP
    exact (inShrunk_iff hb).mpr hP
  · intro j hj
    simp only [coe_filter, mem_Ico, Set.mem_setOf_eq] at hj
    simp only; omega
  · intro j _
    simp only; omega

theorem level_constants (q : ℕ) : ∃ K : ℕ, ∃ τ : ℝ, 0 < τ ∧ ∀ b ∈ Icc 2 (q + 1), ∀ d < b,
    ∀ (s ℓ L : ℕ) (x : ℝ), ℓ ≤ L →
      (∀ t : ℕ, 1 ≤ t → t ≤ K →
        ‖∑ j ∈ range ℓ, polynomialPhase ((t : ℝ) * (b : ℝ) ^ (s + j) * x)‖ ≤ τ * L) →
      |(((range ℓ).filter fun j =>
          Int.fract ((b : ℝ) ^ (s + j) * x) ∈ Set.Ico (shU q b d) (shV q b d)).card : ℝ) -
        (shV q b d - shU q b d) * ℓ| ≤ 1 / ((q : ℝ) + 1) ^ 2 * L := by
  set S := (Icc 2 (q + 1) ×ˢ range (q + 1)).filter fun p : ℕ × ℕ => p.2 < p.1
  have h : ∀ p ∈ S, ∃ K : ℕ, ∃ τ : ℝ, 0 < τ ∧ ∀ (s ℓ L : ℕ) (x : ℝ), ℓ ≤ L →
      (∀ t : ℕ, 1 ≤ t → t ≤ K →
        ‖∑ j ∈ range ℓ, polynomialPhase ((t : ℝ) * (p.1 : ℝ) ^ (s + j) * x)‖ ≤ τ * L) →
      |(((range ℓ).filter fun j =>
          Int.fract ((p.1 : ℝ) ^ (s + j) * x) ∈ Set.Ico (shU q p.1 p.2) (shV q p.1 p.2)).card : ℝ) -
        (shV q p.1 p.2 - shU q p.1 p.2) * ℓ| ≤ 1 / ((q : ℝ) + 1) ^ 2 * L := by
    intro p hp
    simp only [S, mem_filter, mem_product, mem_Icc, mem_range] at hp
    obtain ⟨⟨⟨hb2, hbq⟩, -⟩, hdb⟩ := hp
    have hb0 : (0 : ℝ) < p.1 := by exact_mod_cast (show 0 < p.1 by omega)
    have hQ : (0 : ℝ) < 4 * ((q : ℝ) + 1) ^ 2 := by positivity
    have hη : 1 / (4 * ((q : ℝ) + 1) ^ 2) < 1 / (2 * (p.1 : ℝ)) := by
      apply one_div_lt_one_div_of_lt (by positivity)
      have : (p.1 : ℝ) ≤ q + 1 := by exact_mod_cast hbq
      nlinarith
    have hdb' : (p.2 : ℝ) + 1 ≤ p.1 := by exact_mod_cast hdb
    have c1 : 0 ≤ shU q p.1 p.2 := by unfold shU; positivity
    have c2 : shU q p.1 p.2 < shV q p.1 p.2 := by
      unfold shU shV
      have : ((p.2 : ℝ) + 1) / p.1 - (p.2 : ℝ) / p.1 = 1 / p.1 := by field_simp; ring
      have : 1 / (2 * (p.1 : ℝ)) * 2 = 1 / p.1 := by field_simp
      linarith
    have c3 : shV q p.1 p.2 ≤ 1 := by
      unfold shV
      have : ((p.2 : ℝ) + 1) / p.1 ≤ 1 := by rw [div_le_one hb0]; exact hdb'
      have : 0 < 1 / (4 * ((q : ℝ) + 1) ^ 2) := by positivity
      linarith
    have c4 : shV q p.1 p.2 < shU q p.1 p.2 + 1 := by
      unfold shU shV
      have : ((p.2 : ℝ) + 1) / p.1 - (p.2 : ℝ) / p.1 = 1 / p.1 := by field_simp; ring
      have : 1 / (p.1 : ℝ) ≤ 1 := by rw [div_le_one hb0]; linarith
      have : 0 < 1 / (4 * ((q : ℝ) + 1) ^ 2) := by positivity
      linarith
    have c5 : (0 : ℝ) < 1 / ((q : ℝ) + 1) ^ 2 := by positivity
    obtain ⟨K, τ, hτ, hK⟩ := exists_count_of_window_bounds c1 c2 c3 c4 c5
    exact ⟨K, τ, hτ, fun s ℓ L x => hK p.1 s ℓ L x⟩
  choose! Kf τf hτf hKf using h
  refine ⟨∑ p ∈ S, Kf p, 1 / (1 + ∑ p ∈ S, 1 / τf p), ?_, ?_⟩
  · have : 0 ≤ ∑ p ∈ S, 1 / τf p := sum_nonneg fun p hp => (one_div_pos.mpr (hτf p hp)).le
    positivity
  intro b hb d hd s ℓ L x hℓ hW
  have hp : (b, d) ∈ S := by
    simp only [S, mem_filter, mem_product, mem_Icc, mem_range] at hb ⊢
    exact ⟨⟨hb, by omega⟩, hd⟩
  refine hKf (b, d) hp s ℓ L x hℓ fun t ht1 ht2 => ?_
  have hK : Kf (b, d) ≤ ∑ p ∈ S, Kf p := single_le_sum (fun _ _ => Nat.zero_le _) hp
  refine (hW t ht1 (ht2.trans hK)).trans ?_
  have hτ : 1 / (1 + ∑ p ∈ S, 1 / τf p) ≤ τf (b, d) := by
    have hpos := hτf (b, d) hp
    have hsum : 1 / τf (b, d) ≤ ∑ p ∈ S, 1 / τf p :=
      single_le_sum (f := fun p => 1 / τf p) (fun p hp => (one_div_pos.mpr (hτf p hp)).le) hp
    rw [div_le_iff₀ (by have : 0 ≤ ∑ p ∈ S, 1 / τf p := le_trans (by positivity) hsum; positivity)]
    have : 1 ≤ τf (b, d) * (1 / τf (b, d)) + τf (b, d) * 0 := by
      rw [mul_one_div_cancel hpos.ne']; simp
    nlinarith
  exact mul_le_mul_of_nonneg_right hτ (Nat.cast_nonneg L)

set_option maxHeartbeats 1000000 in
/-- **Every level is eventually available.** -/
theorem level_achievable (q : ℕ) : ∃ M : ℕ, ∀ m, M ≤ m → ∀ c, c < 2 ^ m → ∀ p, q ≤ p + 1 →
    ∃ c' D, D ≤ bnd p m ∧ c' < 2 ^ D ∧ Test q c m c' D := by
  classical
  obtain ⟨K, τ, hτ, hKτ⟩ := level_constants q
  set σ : ℕ := q + K + ⌈2 / τ⌉₊ with hσ
  set N : ℕ := ⌈4 * Real.pi * K * ((q : ℝ) + 1) ^ 2 / τ⌉₊ + 1 with hN
  refine ⟨(σ + 1) * (max (Rreq σ) N + 1) ^ 3 + stageM0 (σ + 1) + σ + 1, ?_⟩
  intro m hm c hc p hqp
  have hmR : (σ + 1) * (max (Rreq σ) N + 1) ^ 3 ≤ m := by omega
  have hbud : (σ + 1) * (Rreq σ + 1) ^ 3 ≤ m :=
    le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)) hmR
  have hmN : (σ + 1) * (N + 1) ^ 3 ≤ m :=
    le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)) hmR
  have hM0 : stageM0 (σ + 1) ≤ m := by omega
  have hσm : σ ≤ m := by omega
  set Dmin : ℕ := (q + 6) * (2 * m + 2) + (q + 2) ^ 10 with hDmin
  obtain ⟨D, c'', hD1, hD2, hDup, hsub, ⟨A, q0, hq0, hq0D, hcert⟩, hwin⟩ :=
    exists_stage_interval_strong c m σ Dmin (stageWindows σ m) (stageWindows_admissible σ m)
      (fun D => stage_budget σ m D hbud)
  have hsub' : dyI c'' D ⊆ dyI c m := hsub
  have hcont := Tcont_of_subset hD2 hsub'
  have hc'' : c'' + 1 ≤ 2 ^ D := by
    obtain ⟨-, -, h2⟩ := hcont
    have h3 : (c + 1) * 2 ^ (D - m) ≤ 2 ^ m * 2 ^ (D - m) := Nat.mul_le_mul_right _ hc
    rw [← pow_add, show m + (D - m) = D by omega] at h3
    omega
  refine ⟨c'', D, ?_, by omega, hcont, ⟨by omega, by omega⟩,
    Tliou_of_cert (by omega) hc'' hq0 hq0D hcert, ?_⟩
  · -- depth bound
    have h1 : 2 ^ (m * σ) ≤ 2 ^ (m ^ 2) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)
    have h2 : (m + stageM0 (σ + 1) + 2 ^ (m * σ) + 2) * (σ + 1) ≤
        (3 * m + 2 ^ (m ^ 2) + 2) * (m + 1) :=
      Nat.mul_le_mul (by omega) (by omega)
    have h3 : (q + 6) * (2 * m + 2) ≤ (p + 7) * (2 * m + 2) := Nat.mul_le_mul_right _ (by omega)
    have h4 : (q + 2) ^ 10 ≤ (p + 3) ^ 10 := Nat.pow_le_pow_left (by omega) _
    unfold bnd
    omega
  · -- digit counts
    intro b hb d hd n hn hlt
    have hbr := mem_Icc.mp hb
    have hd' := mem_range.mp hd
    set s := pS b m n
    set e := pE b D n
    set ℓ := e - s with hℓ
    set l : ℝ := (c'' : ℝ) / 2 ^ D with hl
    have h2D : (0 : ℝ) < 2 ^ D := by positivity
    have hlJ : l ∈ dyI c'' D := ⟨le_rfl, div_le_div_of_nonneg_right (by linarith) h2D.le⟩
    have hb0 : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
    have hD1' : 1 ≤ D := by omega
    -- the block is large
    have hnN : N ≤ n := by
      have h1 : m ≤ b * wstart b m := le_mul_wstart hbr.1 m
      have h2 : b * wstart b m ≤ (σ + 1) * wstart b m := Nat.mul_le_mul_right _ (by omega)
      have h3 : (N + 1) ^ 3 ≤ wstart b m :=
        Nat.le_of_mul_le_mul_left (hmN.trans (h1.trans h2)) (by omega)
      have h4 : wstart b m < (n + 1) ^ 3 :=
        (le_max_right _ _).trans_lt (hlt.trans_le (min_le_left _ _))
      have := (Nat.pow_lt_pow_iff_left (by norm_num : 3 ≠ 0)).mp (h3.trans_lt h4)
      omega
    have hblen_n : (n : ℝ) ≤ blen n := by
      have h := blen_ge n
      have h' : n ≤ n * (n + 1) := Nat.le_mul_of_pos_right n (by omega)
      exact_mod_cast (show n ≤ blen n by omega)
    have hNr : 4 * Real.pi * K * ((q : ℝ) + 1) ^ 2 / τ ≤ n := by
      have h1 := Nat.le_ceil (4 * Real.pi * K * ((q : ℝ) + 1) ^ 2 / τ)
      have h2 : ⌈4 * Real.pi * K * ((q : ℝ) + 1) ^ 2 / τ⌉₊ ≤ n := by omega
      have h3 : ((⌈4 * Real.pi * K * ((q : ℝ) + 1) ^ 2 / τ⌉₊ : ℕ) : ℝ) ≤ n := by exact_mod_cast h2
      linarith
    have hσr : 2 / τ ≤ (σ : ℝ) + 1 := by
      have h1 := Nat.le_ceil (2 / τ)
      have h2 : ⌈2 / τ⌉₊ ≤ σ := by omega
      have h3 : ((⌈2 / τ⌉₊ : ℕ) : ℝ) ≤ σ := by exact_mod_cast h2
      linarith
    -- window bounds at the left endpoint
    have hW : ∀ t : ℕ, 1 ≤ t → t ≤ K →
        ‖∑ j ∈ range ℓ, polynomialPhase ((t : ℝ) * (b : ℝ) ^ (s + j) * l)‖ ≤ τ * blen n := by
      intro t ht1 htK
      have hi : ((b, t), n) ∈ stageIdx σ m D := by
        simp only [stageIdx, mem_filter, mem_product, mem_Icc, mem_range]
        exact ⟨⟨⟨⟨hbr.1, by omega⟩, ht1, by omega⟩, mem_range.mp hn⟩, hlt⟩
      have hw := hwin l hlJ _ (Finset.mem_image_of_mem (stageWin σ m D) hi)
      have hpe : (stageWin σ m D ((b, t), n)).p + (stageWin σ m D ((b, t), n)).ℓ = e := by
        change pS b m n + (pE b D n - pS b m n) = pE b D n
        omega
      rw [hpe] at hw
      have hpow : (b : ℝ) ^ e ≤ (b : ℝ) ^ 2 * 2 ^ D :=
        (pow_le_pow_right₀ (by exact_mod_cast (show 1 ≤ b by omega)) (min_le_right _ _)).trans
          (pow_wstart_le hbr.1 hD1')
      have htr : 2 * Real.pi * t * (b : ℝ) ^ e / 2 ^ D ≤ τ / 2 * blen n := by
        rw [div_le_iff₀ h2D]
        have hbq : (b : ℝ) ≤ q + 1 := by exact_mod_cast hbr.2
        have htK' : (t : ℝ) ≤ K := by exact_mod_cast htK
        have hb2 : (b : ℝ) ^ 2 ≤ ((q : ℝ) + 1) ^ 2 := pow_le_pow_left₀ hb0.le hbq 2
        have hKn : 4 * Real.pi * K * ((q : ℝ) + 1) ^ 2 ≤ τ * n := by
          rw [div_le_iff₀ hτ] at hNr; linarith
        have : 2 * Real.pi * t * (b : ℝ) ^ e ≤ 2 * Real.pi * K * (((q : ℝ) + 1) ^ 2 * 2 ^ D) := by
          have : 0 ≤ 2 * Real.pi * t := by positivity
          calc 2 * Real.pi * t * (b : ℝ) ^ e ≤ 2 * Real.pi * t * ((b : ℝ) ^ 2 * 2 ^ D) :=
                mul_le_mul_of_nonneg_left hpow this
            _ ≤ 2 * Real.pi * K * (((q : ℝ) + 1) ^ 2 * 2 ^ D) := by
                gcongr
        have h5 : 2 * Real.pi * K * ((q : ℝ) + 1) ^ 2 ≤ τ / 2 * blen n := by
          have := mul_le_mul_of_nonneg_left hblen_n hτ.le
          linarith
        have h6 := mul_le_mul_of_nonneg_right h5 h2D.le
        calc 2 * Real.pi * t * (b : ℝ) ^ e ≤ 2 * Real.pi * K * (((q : ℝ) + 1) ^ 2 * 2 ^ D) := this
          _ = 2 * Real.pi * K * ((q : ℝ) + 1) ^ 2 * 2 ^ D := by ring
          _ ≤ τ / 2 * blen n * 2 ^ D := h6
      have hfirst : (stageWin σ m D ((b, t), n)).τ ≤ τ / 2 * blen n := by
        simp only [stageWin]
        rw [div_le_iff₀ (by positivity)]
        have : 0 ≤ (blen n : ℝ) := Nat.cast_nonneg _
        have : 2 ≤ τ * ((σ : ℝ) + 1) := by rw [div_le_iff₀ hτ] at hσr; linarith
        nlinarith
      have heqsum : windowSum (stageWin σ m D ((b, t), n)) l =
          ∑ j ∈ range ℓ, polynomialPhase ((t : ℝ) * (b : ℝ) ^ (s + j) * l) := rfl
      rw [← heqsum]
      have : (stageWin σ m D ((b, t), n)).t = t := rfl
      rw [this] at hw
      have : (stageWin σ m D ((b, t), n)).b = b := rfl
      rw [this] at hw
      linarith
    have hcount := hKτ b hb d hd' s ℓ (blen n) l (pE_sub_pS_le_blen b m D n) hW
    rw [← pieceCnt_eq_count (show 0 < b by omega)] at hcount
    -- to the natural-number inequality
    set Q : ℝ := ((q : ℝ) + 1) ^ 2 with hQ
    have hQ0 : 0 < Q := by positivity
    have hvu : shV q b d - shU q b d = 1 / b - 1 / (2 * Q) := by
      unfold shV shU; rw [← hQ]; field_simp; ring
    rw [hvu] at hcount
    have hlow := (abs_le.mp hcount).1
    have key : (ℓ : ℝ) * (2 * Q - b) ≤ 2 * b * Q * (pieceCnt q b d c'' D s e : ℝ) + 2 * b * blen n := by
      have hpos : 0 < 2 * b * Q := by positivity
      have h1 : ((ℓ : ℝ) * (1 / b - 1 / (2 * Q)) - 1 / Q * blen n) * (2 * b * Q) =
          (ℓ : ℝ) * (2 * Q - b) - 2 * b * blen n := by field_simp
      have h2 : ((ℓ : ℝ) * (1 / b - 1 / (2 * Q)) - 1 / Q * blen n) ≤ pieceCnt q b d c'' D s e := by
        linarith
      have := mul_le_mul_of_nonneg_right h2 hpos.le
      linarith
    have hsub2 : ((2 * (q + 1) ^ 2 - b : ℕ) : ℝ) = 2 * Q - b := by
      rw [Nat.cast_sub (by nlinarith [hbr.2])]; push_cast; ring
    have : ((ℓ * (2 * (q + 1) ^ 2 - b) : ℕ) : ℝ) ≤
        ((2 * b * (q + 1) ^ 2 * pieceCnt q b d c'' D s e + 2 * b * blen n : ℕ) : ℝ) := by
      rw [Nat.cast_mul, hsub2]; push_cast; rw [← hQ]; linarith
    exact_mod_cast this

end Normality
