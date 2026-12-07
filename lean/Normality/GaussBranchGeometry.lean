module

public import Normality.GaussMeasurePreserving
public import Mathlib.MeasureTheory.Function.JacobianOneDim

@[expose] public section

namespace Normality

open Set MeasureTheory
open scoped ENNReal

/-- A finite composition of inverse branches, where the natural index
`n` denotes the continued-fraction digit `n+1`. -/
noncomputable def gaussBranch : List ℕ → ℝ → ℝ
  | [], x => x
  | n :: w, x => ((n : ℝ) + 1 + gaussBranch w x)⁻¹

theorem gaussBranch_mem_Icc (w : List ℕ) {x : ℝ} (hx : x ∈ Icc 0 1) :
    gaussBranch w x ∈ Icc 0 1 := by
  induction w with
  | nil => exact hx
  | cons n w ih =>
    have hp : 1 ≤ (n : ℝ) + 1 + gaussBranch w x := by
      linarith [Nat.cast_nonneg (α := ℝ) n, ih.1]
    exact ⟨inv_nonneg.mpr (by linarith), inv_le_one_of_one_le₀ hp⟩

private structure BranchMatrix where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ

private def branchMatrix : List ℕ → BranchMatrix
  | [] => ⟨1, 0, 0, 1⟩
  | n :: w =>
    let M := branchMatrix w
    ⟨M.c, M.d, ((n : ℝ) + 1) * M.c + M.a, ((n : ℝ) + 1) * M.d + M.b⟩

private theorem branchMatrix_nonneg (w : List ℕ) :
    let M := branchMatrix w
    0 ≤ M.a ∧ 0 ≤ M.b ∧ 0 ≤ M.c ∧ 1 ≤ M.d := by
  induction w with
  | nil => norm_num [branchMatrix]
  | cons n w ih =>
    dsimp only [branchMatrix]
    rcases ih with ⟨ha,hb,hc,hd⟩
    refine ⟨hc, zero_le_one.trans hd, add_nonneg (mul_nonneg (by positivity) hc) ha, ?_⟩
    have h : 1 * 1 ≤ ((n : ℝ) + 1) * (branchMatrix w).d :=
      mul_le_mul (by linarith [Nat.cast_nonneg (α := ℝ) n]) hd (by norm_num) (by positivity)
    linarith

private theorem branchMatrix_c_le_d (w : List ℕ) :
    (branchMatrix w).c ≤ (branchMatrix w).d ∧
      (w ≠ [] → (branchMatrix w).a ≤ (branchMatrix w).b) := by
  induction w with
  | nil => simp [branchMatrix]
  | cons n w ih =>
    refine ⟨?_, fun _ => ih.1⟩
    cases w with
    | nil => norm_num [branchMatrix]
    | cons j u =>
      exact add_le_add (mul_le_mul_of_nonneg_left ih.1 (by positivity))
        (ih.2 (List.cons_ne_nil _ _))

private theorem branchMatrix_det (w : List ℕ) :
    let M := branchMatrix w
    |M.a * M.d - M.b * M.c| = 1 := by
  induction w with
  | nil => norm_num [branchMatrix]
  | cons n w ih =>
    dsimp only [branchMatrix]
    rw [show (branchMatrix w).c * (((n : ℝ) + 1) * (branchMatrix w).d + (branchMatrix w).b)
        - (branchMatrix w).d * (((n : ℝ) + 1) * (branchMatrix w).c + (branchMatrix w).a)
        = - ((branchMatrix w).a * (branchMatrix w).d -
             (branchMatrix w).b * (branchMatrix w).c) by ring, abs_neg]
    exact ih

private theorem branchMatrix_apply (w : List ℕ) {x : ℝ} (hx : x ∈ Icc 0 1) :
    let M := branchMatrix w
    gaussBranch w x = (M.a * x + M.b) / (M.c * x + M.d) := by
  induction w with
  | nil => simp [branchMatrix, gaussBranch]
  | cons n w ih =>
    have hM := branchMatrix_nonneg w
    have hpos : 0 < (branchMatrix w).c * x + (branchMatrix w).d :=
      add_pos_of_nonneg_of_pos (mul_nonneg hM.2.2.1 hx.1) (by linarith [hM.2.2.2])
    dsimp only [gaussBranch, branchMatrix]
    rw [ih]
    have he : (n : ℝ) + 1 +
          ((branchMatrix w).a * x + (branchMatrix w).b) /
            ((branchMatrix w).c * x + (branchMatrix w).d) =
        ((((n : ℝ) + 1) * (branchMatrix w).c + (branchMatrix w).a) * x +
            (((n : ℝ) + 1) * (branchMatrix w).d + (branchMatrix w).b)) /
          ((branchMatrix w).c * x + (branchMatrix w).d) := by
      apply (eq_div_iff hpos.ne').2
      rw [add_mul, div_mul_cancel₀ _ hpos.ne']
      ring
    rw [he, inv_div]

private theorem length_le_branchMatrix_d (w : List ℕ) :
    (w.length : ℝ) ≤ (branchMatrix w).d := by
  induction w with
  | nil => norm_num [branchMatrix]
  | cons n w ih =>
    cases w with
    | nil => simp [branchMatrix]
    | cons j u =>
      have hb : 1 ≤ (branchMatrix (j :: u)).b := (branchMatrix_nonneg u).2.2.2
      have hd : 0 ≤ (branchMatrix (j :: u)).d :=
        zero_le_one.trans (branchMatrix_nonneg (j :: u)).2.2.2
      have hmul := mul_le_mul_of_nonneg_right
        (show 1 ≤ (n : ℝ) + 1 by linarith [Nat.cast_nonneg (α := ℝ) n]) hd
      simp only [one_mul] at hmul
      rw [List.length_cons, Nat.cast_add, Nat.cast_one]
      change _ ≤ ((n : ℝ) + 1) * (branchMatrix (j :: u)).d + (branchMatrix (j :: u)).b
      linarith

/-- Inside the unit interval, every iterated inverse branch has uniform
relative distortion. The scale `l` is the inverse square of its
continued-fraction denominator. -/
theorem gaussBranch_geometry (w : List ℕ) :
    ∃ l : ℝ, 0 < l ∧ (0 < w.length → l ≤ 1 / (w.length : ℝ)^2) ∧
      (∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1,
        (l / 4) * |x - y| ≤ |gaussBranch w x - gaussBranch w y| ∧
        |gaussBranch w x - gaussBranch w y| ≤ l * |x - y|) ∧
      (∀ S ⊆ Icc (0 : ℝ) 1, MeasurableSet S →
        ENNReal.ofReal (l / 4) * volume S ≤ volume (gaussBranch w '' S)) := by
  let M := branchMatrix w
  have hm := branchMatrix_nonneg w
  have hd : 0 < M.d := by linarith [hm.2.2.2]
  have hc : 0 ≤ M.c := hm.2.2.1
  have hcd : M.c ≤ M.d := (branchMatrix_c_le_d w).1
  have hp (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      M.d ≤ M.c * t + M.d ∧ M.c * t + M.d ≤ 2 * M.d := by
    refine ⟨le_add_of_nonneg_left (mul_nonneg hc ht.1), ?_⟩
    linarith [(mul_le_of_le_one_right hc ht.2).trans hcd]
  have hdist (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) (y : ℝ) (hy : y ∈ Icc (0 : ℝ) 1) :
      (1 / (M.d * M.d) / 4) * |x - y| ≤ |gaussBranch w x - gaussBranch w y| ∧
      |gaussBranch w x - gaussBranch w y| ≤ (1 / (M.d * M.d)) * |x - y| := by
    have hpx : 0 < M.c * x + M.d := hd.trans_le (hp x hx).1
    have hpy : 0 < M.c * y + M.d := hd.trans_le (hp y hy).1
    have he : gaussBranch w x - gaussBranch w y =
        (M.a * M.d - M.b * M.c) * (x - y) / ((M.c * x + M.d) * (M.c * y + M.d)) := by
      rw [branchMatrix_apply w hx, branchMatrix_apply w hy]
      change (M.a*x+M.b)/(M.c*x+M.d) - (M.a*y+M.b)/(M.c*y+M.d) = _
      rw [div_sub_div _ _ hpx.ne' hpy.ne']
      congr 1
      ring
    rw [he, abs_div, abs_mul, branchMatrix_det w, one_mul, abs_of_pos (mul_pos hpx hpy)]
    have hlow := mul_le_mul (hp x hx).1 (hp y hy).1 hd.le hpx.le
    have hhigh := mul_le_mul (hp x hx).2 (hp y hy).2 hpy.le (by positivity : 0 ≤ 2*M.d)
    constructor
    · have hs : (1 / (M.d * M.d) / 4) * |x-y| =
          |x-y| / ((2*M.d)*(2*M.d)) := by
        field_simp
        ring
      rw [hs]
      exact div_le_div_of_nonneg_left (abs_nonneg _) (mul_pos hpx hpy) hhigh
    · rw [one_div, ← div_eq_inv_mul]
      exact div_le_div_of_nonneg_left (abs_nonneg _) (mul_pos hd hd) hlow

  refine ⟨1 / (M.d * M.d), by positivity, ?_, hdist, ?_⟩
  · intro hn
    rw [← pow_two]
    exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ (by positivity)
      (length_le_branchMatrix_d w) _)
  · intro S hS hmeas
    let f (x : ℝ) := (M.a * x + M.b) / (M.c * x + M.d)
    let d (x : ℝ) := (M.a * M.d - M.b * M.c) / (M.c * x + M.d)^2
    have hf (x : ℝ) (hx : x ∈ S) : HasDerivWithinAt (gaussBranch w) (d x) S x := by
      have hpos : 0 < M.c * x + M.d := hd.trans_le (hp x (hS hx)).1
      have hd1 := (((hasDerivAt_id x).const_mul M.a).add_const M.b).div
        (((hasDerivAt_id x).const_mul M.c).add_const M.d) hpos.ne'
      have hd2 : HasDerivAt f (d x) x := by
        change HasDerivAt (fun t => (M.a*t+M.b)/(M.c*t+M.d)) (d x) x
        have he : M.a * 1 * (M.c * x + M.d) - (M.a * x + M.b) * (M.c * 1) =
          M.a * M.d - M.b * M.c := by ring
        simp only [id_eq, he] at hd1
        convert hd1 using 1
      apply hd2.hasDerivWithinAt.congr
      · intro y hy
        exact branchMatrix_apply w (hS hy)
      · exact branchMatrix_apply w (hS hx)
    have hinj : InjOn (gaussBranch w) S := by
      intro x hx y hy he
      have hh := (hdist x (hS hx) y (hS hy)).1
      rw [he, sub_self, abs_zero] at hh
      have hcoef : 0 < 1 / (M.d * M.d) / 4 := by positivity
      exact sub_eq_zero.1 (abs_eq_zero.1 (le_antisymm
        (nonpos_of_mul_nonpos_right hh hcoef) (abs_nonneg _)))
    have hc' : ∀ᵐ x ∂volume.restrict S, ENNReal.ofReal (1 / (M.d * M.d) / 4) ≤
        ENNReal.ofReal |d x| := by
      filter_upwards [ae_restrict_mem hmeas] with x hx
      apply ENNReal.ofReal_le_ofReal
      dsimp [d]
      have hpos : 0 < M.c * x + M.d := hd.trans_le (hp x (hS hx)).1
      rw [abs_div, abs_of_pos (pow_pos hpos _), branchMatrix_det w]
      have hmono : (M.c * x + M.d)^2 ≤ (2 * M.d)^2 :=
        pow_le_pow_left₀ hpos.le (hp x (hS hx)).2 _
      calc
        _ = 1 / (2 * M.d)^2 := by field_simp; ring
        _ ≤ _ := one_div_le_one_div_of_le (pow_pos hpos _) hmono
    have heq := lintegral_image_eq_lintegral_abs_deriv_mul hmeas hf hinj (fun _ => (1 : ℝ≥0∞))
    simp only [lintegral_const, one_mul, Measure.restrict_apply_univ, mul_one] at heq
    rw [heq]
    have hh := lintegral_mono_ae hc'
    rw [lintegral_const, Measure.restrict_apply_univ] at hh
    exact hh

end Normality
