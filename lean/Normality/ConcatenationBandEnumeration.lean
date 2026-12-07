module

public import Normality.NumeralDensity

@[expose] public section

namespace Normality

open Filter
open scoped Classical

/-- The band containing a given selection index. Empty bands are skipped. -/
noncomputable def powerBandTermIndex (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1)) (n : ℕ) : ℕ :=
  Nat.find (hunbounded n)

theorem powerBandTermIndex_spec (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1)) (n : ℕ) :
    let i := powerBandTermIndex width hunbounded n
    concatenationCutoff width i ≤ n ∧ n < concatenationCutoff width (i+1) := by
  change concatenationCutoff width (Nat.find (hunbounded n)) ≤ n ∧
    n < concatenationCutoff width (Nat.find (hunbounded n)+1)
  refine ⟨?_, Nat.find_spec (hunbounded n)⟩
  cases hi : Nat.find (hunbounded n) with
  | zero => simp [concatenationCutoff]
  | succ i => exact le_of_not_gt (Nat.find_min (hunbounded n) (by omega : i < _))

private theorem powerBandCutoff_step (width : ℕ → ℕ) (i : ℕ) :
    concatenationCutoff width (i+1) = concatenationCutoff width i + width i :=
  Finset.sum_range_succ _ _

private theorem powerBandCutoff_mono (width : ℕ → ℕ) :
    Monotone (concatenationCutoff width) := by
  apply monotone_nat_of_le_succ
  intro i
  rw [powerBandCutoff_step]
  exact Nat.le_add_right _ _

/-- A fixed number of bands contains only finitely many indices. -/
theorem powerBandTermIndex_tendsto (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1)) :
    Tendsto (powerBandTermIndex width hunbounded) atTop atTop := by
  apply tendsto_atTop.2
  intro i
  filter_upwards [eventually_ge_atTop (concatenationCutoff width i)] with n hn
  by_contra! hi
  exact ((powerBandTermIndex_spec width hunbounded n).2.trans_le
    (powerBandCutoff_mono width (Nat.succ_le_of_lt hi))).not_ge hn

/-- List the first `width i` integers at each power-band start, in band order. -/
noncomputable def powerBandNumeral (b J : ℕ) (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1)) (n : ℕ) : ℕ :=
  let i := powerBandTermIndex width hunbounded n
  b^(J+i+1) + (n - concatenationCutoff width i)

theorem powerBandNumeral_offset_lt (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1)) (n : ℕ) :
    let i := powerBandTermIndex width hunbounded n
    n - concatenationCutoff width i < width i := by
  dsimp only
  obtain ⟨hlo, hi⟩ := powerBandTermIndex_spec width hunbounded n
  rw [powerBandCutoff_step] at hi
  omega

theorem powerBandNumeral_pos {b : ℕ} (hb : 2 ≤ b) (J : ℕ) (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1)) (n : ℕ) :
    0 < powerBandNumeral b J width hunbounded n := by
  have hb' : 0 < b := by omega
  unfold powerBandNumeral
  positivity

private theorem powerBandNumeral_lt_next {b J : ℕ} (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2)) (n : ℕ) :
    powerBandNumeral b J width hunbounded n < b^(J+powerBandTermIndex width hunbounded n+2) := by
  let i := powerBandTermIndex width hunbounded n
  obtain ⟨hl, hu⟩ := powerBandTermIndex_spec width hunbounded n
  change concatenationCutoff width i ≤ n at hl
  change n < concatenationCutoff width (i+1) at hu
  rw [powerBandCutoff_step] at hu
  change b^(J+i+1) + (n - concatenationCutoff width i) < b^(J+i+2)
  have := hfit i
  omega

theorem powerBandNumeral_strictMono {b : ℕ} (hb : 2 ≤ b) (J : ℕ) (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2)) :
    StrictMono (powerBandNumeral b J width hunbounded) := by
  intro n m hnm
  let i := powerBandTermIndex width hunbounded n
  let j := powerBandTermIndex width hunbounded m
  have hni := (powerBandTermIndex_spec width hunbounded n).1
  have hmj' := (powerBandTermIndex_spec width hunbounded m).2
  change concatenationCutoff width i ≤ n at hni
  change m < concatenationCutoff width (j+1) at hmj'
  have hij : i ≤ j := by
    by_contra! hji
    have hcut : concatenationCutoff width (j+1) ≤ concatenationCutoff width i :=
      powerBandCutoff_mono width (Nat.succ_le_of_lt hji)
    exact (hmj'.trans_le (hcut.trans hni)).not_ge hnm.le
  rcases hij.eq_or_lt with h | h
  · change b^(J+i+1) + (n - concatenationCutoff width i) <
      b^(J+j+1) + (m - concatenationCutoff width j)
    rw [← h]
    omega
  · calc
      powerBandNumeral b J width hunbounded n < b^(J+i+2) :=
        powerBandNumeral_lt_next width hunbounded hfit n
      _ ≤ b^(J+j+1) := Nat.pow_le_pow_right (by omega) (by omega)
      _ ≤ powerBandNumeral b J width hunbounded m := Nat.le_add_right _ _

private theorem powerBandTermIndex_eq_of_mem (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    {i n : ℕ} (hlo : concatenationCutoff width i ≤ n)
    (hhi : n < concatenationCutoff width (i+1)) :
    powerBandTermIndex width hunbounded n = i := by
  apply (Nat.find_eq_iff _).2
  refine ⟨hhi, fun j hj => ?_⟩
  exact not_lt_of_ge ((powerBandCutoff_mono width (Nat.succ_le_of_lt hj)).trans hlo)

/-- A term at the given in-band index is the corresponding integer offset. -/
theorem powerBandNumeral_at (b J : ℕ) (width : ℕ → ℕ)
    (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (i r : ℕ) (hr : r < width i) :
    powerBandNumeral b J width hunbounded (concatenationCutoff width i + r) =
      b^(J+i+1) + r := by
  have hindex := powerBandTermIndex_eq_of_mem width hunbounded
    (Nat.le_add_right (concatenationCutoff width i) r)
    (by rw [powerBandCutoff_step]; exact Nat.add_lt_add_left hr _)
  simp only [powerBandNumeral, hindex, Nat.add_sub_cancel_left]

private theorem powerBandNumeral_lt_start_iff {b J : ℕ} (hb : 2 ≤ b)
    (width : ℕ → ℕ) (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2)) (i n : ℕ) :
    powerBandNumeral b J width hunbounded n < b^(J+i+1) ↔ n < concatenationCutoff width i := by
  let j := powerBandTermIndex width hunbounded n
  obtain ⟨hl, hu⟩ := powerBandTermIndex_spec width hunbounded n
  change concatenationCutoff width j ≤ n at hl
  change n < concatenationCutoff width (j+1) at hu
  constructor
  · intro h
    have hji : j < i := by
      by_contra! hij
      have he : b^(J+i+1) ≤ b^(J+j+1) :=
        Nat.pow_le_pow_right (by omega) (by omega)
      exact (not_lt_of_ge (he.trans (Nat.le_add_right _ _))) h
    exact hu.trans_le (powerBandCutoff_mono width (Nat.succ_le_of_lt hji))
  · intro h
    have hji : j < i := by
      by_contra! hij
      exact not_lt_of_ge ((powerBandCutoff_mono width hij).trans hl) h
    exact (powerBandNumeral_lt_next width hunbounded hfit n).trans_le
      (Nat.pow_le_pow_right (by omega) (by omega))

/-- Count all the selected integers strictly below an integer cutoff in its band.
The count contains all preceding bands and the part of the current band below the cutoff. -/
theorem selectedNumeralCount_powerBandNumeral {b : ℕ} (hb : 2 ≤ b) (J : ℕ)
    (width : ℕ → ℕ) (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2))
    (i X : ℕ) (hlo : b^(J+i+1) ≤ X) (hhi : X ≤ b^(J+i+2)) :
    selectedNumeralCount (powerBandNumeral b J width hunbounded) X =
      concatenationCutoff width i + min (X-b^(J+i+1)) (width i) := by
  let a := powerBandNumeral b J width hunbounded
  let d := concatenationCutoff width i + min (X-b^(J+i+1)) (width i)
  have hstep := powerBandCutoff_step width i
  have hcut (n : ℕ) : a n < X ↔ n < d := by
    by_cases hprev : n < concatenationCutoff width i
    · have hs := (powerBandNumeral_lt_start_iff hb width hunbounded hfit i n).2 hprev
      change a n < _ at hs
      exact iff_of_true (hs.trans_le hlo) (by dsimp [d]; omega)
    by_cases hnext : n < concatenationCutoff width (i+1)
    · let r := n - concatenationCutoff width i
      have he : concatenationCutoff width i + r = n := by dsimp [r]; omega
      have hr : r < width i := by dsimp [r]; omega
      have hvalue := powerBandNumeral_at b J width hunbounded i r hr
      rw [he] at hvalue
      change a n = _ at hvalue
      rw [hvalue]
      dsimp [d]
      omega
    · have hs := not_lt.mp (mt
        (powerBandNumeral_lt_start_iff hb width hunbounded hfit (i+1) n).1 hnext)
      have ht : b^(J+(i+1)+1) = b^(J+i+2) := by congr 1
      rw [ht] at hs
      change _ ≤ a n at hs
      exact iff_of_false (not_lt_of_ge (hhi.trans hs)) (by dsimp [d]; omega)
  have hbound (n : ℕ) : n ≤ a n :=
    (powerBandNumeral_strictMono hb J width hunbounded hfit).id_le n
  have he :
      ((Finset.range X).filter fun n => a n < X) = Finset.range d := by
    ext n
    simp only [Finset.mem_filter, Finset.mem_range, hcut]
    exact ⟨And.right, fun hn => ⟨(hbound n).trans_lt ((hcut n).2 hn), hn⟩⟩
  change (((Finset.range X).filter fun n => a n < X).card) = d
  rw [he, Finset.card_range]

private theorem selectedNumeralCount_powerBandNumeral_nat_bounds {b : ℕ} (hb : 2 ≤ b) (J : ℕ)
    (width : ℕ → ℕ) (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2))
    (i X : ℕ) (hlo : b^(J+i+1) ≤ X) (hhi : X ≤ b^(J+i+2)) :
    let A := selectedNumeralCount (powerBandNumeral b J width hunbounded) X
    A ≤ concatenationCutoff width (i+1) ∧ concatenationCutoff width i ≤ A ∧
      (b^(J+i+1) + width i ≤ X → concatenationCutoff width (i+1) ≤ A) := by
  dsimp only
  rw [selectedNumeralCount_powerBandNumeral hb J width hunbounded hfit i X hlo hhi,
    powerBandCutoff_step]
  omega

/-- A strict real cutoff is represented by its natural ceiling. These bounds
give the two available lower estimates and the upper estimate for the band. -/
theorem selectedNumeralCount_powerBandNumeral_bounds {b : ℕ} (hb : 2 ≤ b) (J : ℕ)
    (width : ℕ → ℕ) (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2))
    (i : ℕ) (x : ℝ) (hlo : (b : ℝ)^(J+i+1) ≤ x) (hhi : x < (b : ℝ)^(J+i+2)) :
    let A := selectedNumeralCount (powerBandNumeral b J width hunbounded) ⌈x⌉₊
    A ≤ concatenationCutoff width (i+1) ∧ concatenationCutoff width i ≤ A ∧
      ((b : ℝ)^(J+i+1) + (width i : ℝ) ≤ x → concatenationCutoff width (i+1) ≤ A) := by
  let X := ⌈x⌉₊
  have hx₁ : b^(J+i+1) ≤ X := by
    exact_mod_cast hlo.trans (Nat.le_ceil x)
  have hx₂ : X ≤ b^(J+i+2) := Nat.ceil_le.2 (by exact_mod_cast hhi.le)
  obtain ⟨hu, hl, hfull⟩ :=
    selectedNumeralCount_powerBandNumeral_nat_bounds hb J width hunbounded hfit i X hx₁ hx₂
  exact ⟨hu, hl, fun h => hfull (by exact_mod_cast h.trans (Nat.le_ceil x))⟩

/-- An inclusive real cutoff counts through its natural floor. -/
theorem selectedNumeralCount_powerBandNumeral_bounds_inclusive {b : ℕ} (hb : 2 ≤ b) (J : ℕ)
    (width : ℕ → ℕ) (hunbounded : ∀ n, ∃ i, n < concatenationCutoff width (i+1))
    (hfit : ∀ i, b^(J+i+1) + width i ≤ b^(J+i+2))
    (i : ℕ) (x : ℝ) (hlo : (b : ℝ)^(J+i+1) ≤ x) (hhi : x < (b : ℝ)^(J+i+2)) :
    let A := selectedNumeralCount (powerBandNumeral b J width hunbounded) (⌊x⌋₊+1)
    A ≤ concatenationCutoff width (i+1) ∧ concatenationCutoff width i ≤ A ∧
      ((b : ℝ)^(J+i+1) + (width i : ℝ) ≤ x → concatenationCutoff width (i+1) ≤ A) := by
  let X := ⌊x⌋₊+1
  have hx : 0 ≤ x := (by positivity : 0 ≤ (b : ℝ)^(J+i+1)).trans hlo
  have hx₁ : b^(J+i+1) ≤ X :=
    (Nat.le_floor (by exact_mod_cast hlo)).trans (Nat.le_succ _)
  have hx₂ : X ≤ b^(J+i+2) :=
    Nat.succ_le_of_lt ((Nat.floor_lt hx).2 (by exact_mod_cast hhi))
  obtain ⟨hu, hl, hfull⟩ :=
    selectedNumeralCount_powerBandNumeral_nat_bounds hb J width hunbounded hfit i X hx₁ hx₂
  exact ⟨hu, hl, fun h => hfull ((Nat.le_floor (by exact_mod_cast h)).trans (Nat.le_succ _))⟩

end Normality
