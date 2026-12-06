module

public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

@[expose] public section

namespace Normality

open ComplexConjugate

private def shiftedPrefix (z : ℕ → ℂ) (N j k : ℕ) : ℂ :=
  if j ≤ k ∧ k - j < N then z (k - j) else 0

private theorem sum_shiftedPrefix (z : ℕ → ℂ) (N j M : ℕ) (h : j + N ≤ M) :
    (∑ k ∈ Finset.range M, shiftedPrefix z N j k) = ∑ n ∈ Finset.range N, z n := by
  classical
  unfold shiftedPrefix
  rw [← Finset.sum_filter]
  apply Finset.sum_bij (fun k _ => k - j)
  · intro k hk
    exact Finset.mem_range.mpr (Finset.mem_filter.mp hk).2.2
  · intro a ha b hb hab
    have ha' := (Finset.mem_filter.mp ha).2.1
    have hb' := (Finset.mem_filter.mp hb).2.1
    omega
  · intro n hn
    have hn' := Finset.mem_range.mp hn
    refine ⟨n + j, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), ?_⟩, by omega⟩
    exact ⟨by omega, by omega⟩
  · intros
    rfl

/-- The unnormalized correlation at lag `r`, over the actual overlap of a prefix. -/
noncomputable def prefixCorrelation (z : ℕ → ℂ) (N r : ℕ) : ℂ :=
  ∑ n ∈ Finset.range (N - r), z (n + r) * conj (z n)

private theorem shiftedPrefix_mul_conj (z : ℕ → ℂ) (N i j k : ℕ) (hij : i ≤ j) :
    shiftedPrefix z N i k * conj (shiftedPrefix z N j k) =
      shiftedPrefix (fun n => z (n + (j - i)) * conj (z n)) (N - (j - i)) j k := by
  unfold shiftedPrefix
  have hiff : (i ≤ k ∧ k - i < N) ∧ (j ≤ k ∧ k - j < N) ↔
      j ≤ k ∧ k - j < N - (j - i) := by omega
  by_cases h : j ≤ k ∧ k - j < N - (j - i)
  · obtain ⟨hi, hj⟩ := hiff.mpr h
    rw [ite_eq_left hi, ite_eq_left hj, ite_eq_left h]
    simp only
    rw [show k - j + (j - i) = k - i by omega]
  · rw [ite_eq_right h]
    rcases not_and_or.mp (mt hiff.mp h) with hi | hj
    · rw [ite_eq_right hi, zero_mul]
    · rw [ite_eq_right hj, map_zero, mul_zero]

private theorem sum_shiftedPrefix_mul_conj_re (z : ℕ → ℂ) (N i j M : ℕ)
    (hi : i + N ≤ M) (hj : j + N ≤ M) :
    (∑ k ∈ Finset.range M, (shiftedPrefix z N i k * conj (shiftedPrefix z N j k)).re) =
      (prefixCorrelation z N (max (j - i) (i - j))).re := by
  have forward (a b : ℕ) (hab : a ≤ b) (hb : b + N ≤ M) :
      (∑ k ∈ Finset.range M, (shiftedPrefix z N a k * conj (shiftedPrefix z N b k)).re) =
        (prefixCorrelation z N (b - a)).re := by
    simp_rw [shiftedPrefix_mul_conj _ _ _ _ _ hab]
    calc
      _ = (∑ k ∈ Finset.range M,
          shiftedPrefix (fun n => z (n + (b - a)) * conj (z n)) (N - (b - a)) b k).re :=
        (map_sum Complex.reAddGroupHom _ _).symm
      _ = _ := congrArg Complex.re (sum_shiftedPrefix _ _ _ _ (by omega))
  rcases le_total i j with hij | hji
  · rw [show max (j - i) (i - j) = j - i by omega]
    exact forward i j hij hj
  · rw [show max (j - i) (i - j) = i - j by omega, ← forward j i hji hi]
    apply Finset.sum_congr rfl
    intro k _
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im]
    ring

private theorem sum_symmetric_lags (g : ℕ → ℝ) (H : ℕ) :
    (∑ i ∈ Finset.range H, ∑ j ∈ Finset.range H, g (max (j - i) (i - j))) =
      (H : ℝ) * g 0 + 2 * ∑ r ∈ Finset.range (H - 1), (H - (r + 1) : ℕ) * g (r + 1) := by
  induction H with
  | zero => simp
  | succ H ih =>
    rw [Finset.sum_range_succ]
    conv_lhs =>
      pattern ∑ i ∈ Finset.range H, _
      rw [show (∑ i ∈ Finset.range H, ∑ j ∈ Finset.range (H + 1),
          g (max (j - i) (i - j))) =
          (∑ i ∈ Finset.range H, ∑ j ∈ Finset.range H,
            g (max (j - i) (i - j))) + ∑ i ∈ Finset.range H, g (H - i) by
        rw [← Finset.sum_add_distrib]
        apply Finset.sum_congr rfl
        intro i hi
        rw [Finset.sum_range_succ, show max (H - i) (i - H) = H - i by
          have := Finset.mem_range.mp hi
          omega]]
    rw [ih, Finset.sum_range_succ]
    have hrow : (∑ j ∈ Finset.range H, g (max (j - H) (H - j))) =
        ∑ j ∈ Finset.range H, g (H - j) := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [show max (j - H) (H - j) = H - j by
        have := Finset.mem_range.mp hj
        omega]
    rw [hrow]
    have hreverse : (∑ i ∈ Finset.range H, g (H - i)) =
        ∑ r ∈ Finset.range H, g (r + 1) := by
      rw [← Finset.sum_range_reflect (fun r => g (r + 1)) H]
      apply Finset.sum_congr rfl
      intro i hi
      rw [show H - i = H - 1 - i + 1 by have := Finset.mem_range.mp hi; omega]
    rw [hreverse]
    have hweights : (∑ r ∈ Finset.range (H.succ - 1), (H.succ - (r + 1) : ℕ) * g (r + 1)) =
        (∑ r ∈ Finset.range (H - 1), (H - (r + 1) : ℕ) * g (r + 1)) +
          ∑ r ∈ Finset.range H, g (r + 1) := by
      have hzero : (∑ r ∈ Finset.range H, (H - (r + 1) : ℕ) * g (r + 1)) =
          ∑ r ∈ Finset.range (H - 1), (H - (r + 1) : ℕ) * g (r + 1) := by
        cases H with
        | zero => simp
        | succ L => rw [Finset.sum_range_succ]; simp
      rw [← hzero, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro r hr
      have hle : r + 1 ≤ H := Nat.succ_le_of_lt (Finset.mem_range.mp hr)
      rw [show H.succ - (r + 1) = (H - (r + 1)) + 1 by omega, Nat.cast_add, Nat.cast_one]
      ring
    rw [hweights, Nat.sub_self, max_self, Nat.cast_succ]
    ring

private theorem sq_norm_sum_le (f : ℕ → ℂ) (M : ℕ) :
    ‖∑ k ∈ Finset.range M, f k‖ ^ 2 ≤ (M : ℝ) * ∑ k ∈ Finset.range M, ‖f k‖ ^ 2 := by
  calc
    _ ≤ (∑ k ∈ Finset.range M, ‖f k‖) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2
    _ ≤ _ := by simpa using sq_sum_le_card_mul_sum_sq (s := Finset.range M) (f := fun k => ‖f k‖)

private theorem sq_norm_sum_shiftedPrefix (z : ℕ → ℂ) (N H M : ℕ)
    (hM : M = N + H - 1) :
    (∑ k ∈ Finset.range M, ‖∑ j ∈ Finset.range H, shiftedPrefix z N j k‖ ^ 2) =
      (H : ℝ) * (prefixCorrelation z N 0).re +
        2 * ∑ r ∈ Finset.range (H - 1), (H - (r + 1) : ℕ) * (prefixCorrelation z N (r + 1)).re := by
  have hsquare (k : ℕ) :
      ‖∑ j ∈ Finset.range H, shiftedPrefix z N j k‖ ^ 2 =
        ∑ i ∈ Finset.range H, ∑ j ∈ Finset.range H,
          (shiftedPrefix z N i k * conj (shiftedPrefix z N j k)).re := by
    let S : ℂ := ∑ j ∈ Finset.range H, shiftedPrefix z N j k
    calc
      _ = (S * conj S).re := by rw [Complex.mul_conj, Complex.ofReal_re, Complex.sq_norm]
      _ = _ := by
        unfold S
        simp only [map_sum, Finset.sum_mul, Finset.mul_sum]
        change Complex.reAddGroupHom _ = ∑ i ∈ Finset.range H, ∑ j ∈ Finset.range H,
          Complex.reAddGroupHom _
        simp only [map_sum]
        rw [Finset.sum_comm]
  simp_rw [hsquare]
  rw [Finset.sum_comm]
  trans ∑ i ∈ Finset.range H, ∑ j ∈ Finset.range H,
      (prefixCorrelation z N (max (j - i) (i - j))).re
  · apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j hj
    exact sum_shiftedPrefix_mul_conj_re z N i j M (by have := Finset.mem_range.mp hi; omega)
      (by have := Finset.mem_range.mp hj; omega)
  · exact sum_symmetric_lags (fun r => (prefixCorrelation z N r).re) H

/-- Weighted finite van der Corput inequality. Lags with empty overlap contribute
zero, so the positive width `H` is allowed to exceed `N`. -/
theorem vanDerCorput (z : ℕ → ℂ) (N H : ℕ) (hH : 0 < H) :
    ‖∑ n ∈ Finset.range N, z n‖ ^ 2 ≤ ((N + H - 1 : ℕ) : ℝ) / H *
      ((∑ n ∈ Finset.range N, ‖z n‖ ^ 2) +
        2 * ∑ r ∈ Finset.range (H - 1),
          (1 - ((r + 1 : ℕ) : ℝ) / H) * ‖prefixCorrelation z N (r + 1)‖) := by
  let M := N + H - 1
  let w : ℕ → ℂ := fun k => ∑ j ∈ Finset.range H, shiftedPrefix z N j k
  have hsum : (∑ k ∈ Finset.range M, w k) = (H : ℂ) * ∑ n ∈ Finset.range N, z n := by
    unfold w
    rw [Finset.sum_comm]
    calc
      _ = ∑ _ ∈ Finset.range H, ∑ n ∈ Finset.range N, z n := by
        apply Finset.sum_congr rfl
        intro j hj
        exact sum_shiftedPrefix z N j M (by have := Finset.mem_range.mp hj; dsimp [M]; omega)
      _ = _ := by simp [nsmul_eq_mul]
  have hdiag : (prefixCorrelation z N 0).re = ∑ n ∈ Finset.range N, ‖z n‖ ^ 2 := by
    unfold prefixCorrelation
    simp only [Nat.sub_zero, Nat.add_zero, Complex.mul_conj]
    change Complex.reAddGroupHom (∑ n ∈ Finset.range N, (Complex.normSq (z n) : ℂ)) = _
    simp only [map_sum, Complex.reAddGroupHom, AddMonoidHom.coe_mk,
      ZeroHom.coe_mk, Complex.ofReal_re, Complex.normSq_eq_norm_sq]
  have hcs := sq_norm_sum_le w M
  rw [hsum, Complex.norm_mul, Complex.norm_natCast, mul_pow] at hcs
  change _ ≤ (M : ℝ) * ∑ k ∈ Finset.range M,
    ‖∑ j ∈ Finset.range H, shiftedPrefix z N j k‖ ^ 2 at hcs
  rw [sq_norm_sum_shiftedPrefix z N H M rfl, hdiag] at hcs
  have hHR : (0 : ℝ) < H := Nat.cast_pos.mpr hH
  have hupper : (∑ r ∈ Finset.range (H - 1), (H - (r + 1) : ℕ) *
        (prefixCorrelation z N (r + 1)).re) ≤
      (H : ℝ) * ∑ r ∈ Finset.range (H - 1),
        (1 - ((r + 1 : ℕ) : ℝ) / H) * ‖prefixCorrelation z N (r + 1)‖ := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro r hr
    have hle : r + 1 ≤ H := by have := Finset.mem_range.mp hr; omega
    calc
      _ ≤ (H - (r + 1) : ℕ) * ‖prefixCorrelation z N (r + 1)‖ :=
        mul_le_mul_of_nonneg_left (Complex.re_le_norm _) (by positivity)
      _ = _ := by
        rw [Nat.cast_sub hle]
        field_simp
  have hbound := hcs.trans (mul_le_mul_of_nonneg_left
    (add_le_add_right (mul_le_mul_of_nonneg_left hupper (by norm_num : (0 : ℝ) ≤ 2)) _)
    (Nat.cast_nonneg M))
  apply (le_of_mul_le_mul_left ?_ (show 0 < (H : ℝ) ^ 2 by positivity))
  convert hbound using 1
  dsimp [M]
  field_simp

end Normality
