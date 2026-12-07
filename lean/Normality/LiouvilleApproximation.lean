module

public import Mathlib.NumberTheory.Transcendental.Liouville.Basic
public import Mathlib.Topology.Order.Compact

@[expose] public section

namespace Normality

open Filter Set
open scoped Topology

/-- The source's integer-multiple approximation convention agrees with
Mathlib's rational approximation convention, with a shift by one in
the exponent after multiplying by the denominator. -/
theorem liouville_iff_integerMultiple (x : ℝ) :
    Liouville x ↔ Irrational x ∧
      ∀ k : ℕ, ∃ a q : ℤ, 1 < q ∧ |(q : ℝ) * x - (a : ℝ)| < 1 / (q : ℝ) ^ k := by
  have scale {a q : ℤ} (hq : 1 < q) :
      |(q : ℝ) * x - a| = (q : ℝ) * |x - (a : ℝ) / q| := by
    have hq' : (0 : ℝ) < q := Int.cast_pos.mpr (by omega)
    have he : (q : ℝ) * x - (a : ℝ) = q * (x - (a : ℝ) / q) := by
      field_simp
    rw [he, abs_mul, abs_of_pos hq']
  have bound {q : ℤ} (hq : 1 < q) (k : ℕ) :
      (q : ℝ) * (1 / (q : ℝ) ^ (k + 1)) = 1 / (q : ℝ) ^ k := by
    have hq' : (0 : ℝ) < q := Int.cast_pos.mpr (by omega)
    rw [pow_succ]
    field_simp
  constructor
  · intro h
    refine ⟨h.irrational, fun k => ?_⟩
    obtain ⟨a, q, hq, _, hclose⟩ := h (k + 1)
    have hq' : (0 : ℝ) < q := Int.cast_pos.mpr (by omega)
    refine ⟨a, q, hq, ?_⟩
    rw [scale hq, ← bound hq k]
    exact mul_lt_mul_of_pos_left hclose hq'
  · rintro ⟨hirr, h⟩ n
    obtain ⟨a, q, hq, hclose⟩ := h n
    have hq' : (0 : ℝ) < q := Int.cast_pos.mpr (by omega)
    refine ⟨a, q, hq, hirr.ne_rational a q, ?_⟩
    rw [scale hq, ← bound hq n] at hclose
    have hn1 := lt_of_mul_lt_mul_left hclose hq'.le
    have hn : 1 / (q : ℝ) ^ (n + 1) ≤ 1 / (q : ℝ) ^ n := by
      apply one_div_le_one_div_of_le (pow_pos hq' _)
      exact pow_le_pow_right₀ (by exact_mod_cast hq.le) (Nat.le_succ _)
    exact hn1.trans_le hn

/-- Shrinking nested closed intervals have a unique point in common. -/
theorem existsUnique_mem_shrinking_intervals (a b : ℕ → ℝ)
    (h : ∀ n, a n ≤ b n) (hnest : Antitone (fun n => Icc (a n) (b n)))
    (hsmall : Tendsto (fun n => b n - a n) atTop (𝓝 0)) :
    ∃! x : ℝ, ∀ n, x ∈ Icc (a n) (b n) := by
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => Icc (a n) (b n)) (fun n => hnest (Nat.le_succ n))
    (fun n => nonempty_Icc.2 (h n)) (show IsCompact (Icc (a 0) (b 0)) from isCompact_Icc)
    (fun _ => isClosed_Icc)
  have hmem := mem_iInter.1 hx
  refine ⟨x, hmem, fun y hy => ?_⟩
  have hle (n : ℕ) : |y - x| ≤ b n - a n := by
    have hx' := hmem n
    have hy' := hy n
    change a n ≤ x ∧ x ≤ b n at hx'
    change a n ≤ y ∧ y ≤ b n at hy'
    exact abs_le.2 ⟨by linarith [hx'.2, hy'.1], by linarith [hx'.1, hy'.2]⟩
  have hz := ge_of_tendsto hsmall (Eventually.of_forall hle)
  exact sub_eq_zero.1 (abs_eq_zero.1 (le_antisymm hz (abs_nonneg _)))

end Normality
