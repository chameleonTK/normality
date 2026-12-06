module

public import Normality.Definitions
public import Mathlib.Analysis.Complex.Basic

@[expose] public section

namespace Normality

open Filter
open scoped Topology BigOperators

/-- A nonnegative, nondecreasing count can be interpolated between successive
sampled prefix lengths whose ratio tends to one. -/
theorem tendsto_count_div_of_sampled_prefixes (c : ℕ → ℝ) (hc : Monotone c)
    (h0 : ∀ N, 0 ≤ c N) (p : ℕ → ℕ) (hp : StrictMono p) (L : ℝ)
    (hgap : Tendsto (fun j => (p (j+1) : ℝ) / (p j : ℝ)) atTop (𝓝 1))
    (hlim : Tendsto (fun j => c (p j) / (p j : ℝ)) atTop (𝓝 L)) :
    Tendsto (fun N : ℕ => c N / (N : ℝ)) atTop (𝓝 L) := by
  classical
  have huo (N : ℕ) : ∃ j, N < p j := ⟨N+1, (Nat.lt_succ_self N).trans_le (hp.id_le _)⟩
  let j (N : ℕ) := Nat.find (huo N) - 1
  have hj : Tendsto j atTop atTop := by
    apply tendsto_atTop.2
    intro k
    filter_upwards [eventually_ge_atTop (p k)] with N hN
    have hlt : k < Nat.find (huo N) := by
      by_contra! hle
      exact (not_lt_of_ge ((hp.monotone hle).trans hN)) (Nat.find_spec (huo N))
    dsimp [j]
    omega
  have hbr : ∀ᶠ N in atTop, p (j N) ≤ N ∧ N < p (j N + 1) := by
    filter_upwards [eventually_ge_atTop (p 0)] with N hN
    have hf : 0 < Nat.find (huo N) := by
      by_contra! hn
      have he : Nat.find (huo N) = 0 := by omega
      have hs := Nat.find_spec (huo N)
      rw [he] at hs
      exact (not_lt_of_ge hN) hs
    have hjs : j N + 1 = Nat.find (huo N) := by dsimp [j]; omega
    refine ⟨le_of_not_gt (Nat.find_min (huo N) ?_), ?_⟩
    · dsimp [j]
      omega
    · rw [hjs]
      exact Nat.find_spec (huo N)
  have hpos : ∀ᶠ N in atTop, 0 < p (j N) := by
    filter_upwards [hj.eventually (eventually_ge_atTop 1)] with N hn
    exact zero_lt_one.trans_le (hn.trans (hp.id_le _))
  have hinv : Tendsto (fun j => (p j : ℝ) / (p (j+1) : ℝ)) atTop (𝓝 1) := by
    simpa only [inv_div, inv_one] using hgap.inv₀ one_ne_zero
  have hlo : Tendsto (fun N => c (p (j N)) / (p (j N+1) : ℝ)) atTop (𝓝 L) := by
    have ht : Tendsto (fun N => c (p (j N)) / (p (j N) : ℝ) *
        ((p (j N) : ℝ) / (p (j N+1) : ℝ))) atTop (𝓝 L) := by
      simpa only [Function.comp_def, mul_one] using (hlim.mul hinv).comp hj
    apply ht.congr'
    filter_upwards [hpos] with N hN
    have hp0 : (p (j N) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
    have hp1 : (p (j N+1) : ℝ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (hN.trans (hp (Nat.lt_succ_self (j N)))).ne'
    field_simp
  have hhi : Tendsto (fun N => c (p (j N+1)) / (p (j N) : ℝ)) atTop (𝓝 L) := by
    have ht : Tendsto (fun n => c (p (n+1)) / (p (n+1) : ℝ)) atTop (𝓝 L) :=
      hlim.comp (tendsto_add_atTop_nat 1)
    have ht' : Tendsto (fun N => c (p (j N+1)) / (p (j N+1) : ℝ) *
        ((p (j N+1) : ℝ) / (p (j N) : ℝ))) atTop (𝓝 L) := by
      simpa only [Function.comp_def, mul_one] using (ht.mul hgap).comp hj
    apply ht'.congr'
    filter_upwards [hpos] with N hN
    have hp0 : (p (j N) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
    have hp1 : (p (j N+1) : ℝ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (hN.trans (hp (Nat.lt_succ_self (j N)))).ne'
    field_simp
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo hhi ?_ ?_
  · filter_upwards [hbr, hpos] with N hN hpN
    have h1 : (N : ℝ) ≤ p (j N+1) := by exact_mod_cast hN.2.le
    have hN0 : (0 : ℝ) < N := Nat.cast_pos.mpr (hpN.trans_le hN.1)
    exact (div_le_div_of_nonneg_left (h0 _) hN0 h1).trans
      (div_le_div_of_nonneg_right (hc hN.1) hN0.le)
  · filter_upwards [hbr, hpos] with N hN hpN
    have h1 : (p (j N) : ℝ) ≤ N := by exact_mod_cast hN.1
    have hN0 : (0 : ℝ) < N := Nat.cast_pos.mpr (hpN.trans_le hN.1)
    exact (div_le_div_of_nonneg_right (hc hN.2.le) hN0.le).trans
      (div_le_div_of_nonneg_left (h0 _) (Nat.cast_pos.mpr hpN) h1)

/-- Bounded real means converge at every cutoff if they converge along
increasing sampled cutoffs whose successive ratios tend to one. -/
theorem tendsto_realPrefixMean_of_sampled_prefixes (u : ℕ → ℝ) (M : ℝ)
    (hM : ∀ n, |u n| ≤ M) (p : ℕ → ℕ) (hp : StrictMono p) (L : ℝ)
    (hgap : Tendsto (fun j => (p (j+1) : ℝ) / (p j : ℝ)) atTop (𝓝 1))
    (hlim : Tendsto (fun j => (∑ n ∈ Finset.range (p j), u n) / (p j : ℝ)) atTop (𝓝 L)) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, u n) / (N : ℝ)) atTop (𝓝 L) := by
  let c : ℕ → ℝ := fun N => ∑ n ∈ Finset.range N, (u n + M)
  have hterm (n) : 0 ≤ u n + M := by linarith [(abs_le.mp (hM n)).1]
  have hmono : Monotone c := by
    apply monotone_nat_of_le_succ
    intro N
    dsimp [c]
    rw [Finset.sum_range_succ]
    exact le_add_of_nonneg_right (hterm N)
  have hnonneg (N) : 0 ≤ c N := Finset.sum_nonneg (fun n _ => hterm n)
  have heq (N : ℕ) (hN : 0 < N) :
      c N / (N : ℝ) = (∑ n ∈ Finset.range N, u n) / (N : ℝ) + M := by
    dsimp [c]
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, add_div]
    field_simp
  have hc : Tendsto (fun j => c (p j) / (p j : ℝ)) atTop (𝓝 (L + M)) := by
    apply (hlim.add_const M).congr'
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with j hj
    exact (heq (p j) (hj.trans_le (hp.id_le j))).symm
  have ht := (tendsto_count_div_of_sampled_prefixes c hmono hnonneg p hp _ hgap hc).sub_const M
  have ht' : Tendsto (fun N => c N / (N : ℝ) - M) atTop (𝓝 L) := by
    simpa only [add_sub_cancel_right] using ht
  apply ht'.congr'
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with N hN
  simp only [heq N hN, add_sub_cancel_right]

/-- The same all-prefix interpolation for bounded complex means. -/
theorem tendsto_complexPrefixMean_of_sampled_prefixes (u : ℕ → ℂ) (M : ℝ)
    (hM : ∀ n, ‖u n‖ ≤ M) (p : ℕ → ℕ) (hp : StrictMono p) (L : ℂ)
    (hgap : Tendsto (fun j => (p (j+1) : ℝ) / (p j : ℝ)) atTop (𝓝 1))
    (hlim : Tendsto (fun j => (∑ n ∈ Finset.range (p j), u n) / (p j : ℂ)) atTop (𝓝 L)) :
    Tendsto (fun N : ℕ => (∑ n ∈ Finset.range N, u n) / (N : ℂ)) atTop (𝓝 L) := by
  let f (N : ℕ) : ℂ := (∑ n ∈ Finset.range N, u n) / (N : ℂ)
  have hre (N) : (f N).re = (∑ n ∈ Finset.range N, (u n).re) / (N : ℝ) := by
    simp [f, ← Complex.ofReal_natCast, Complex.div_ofReal_re, Complex.re_sum]
  have him (N) : (f N).im = (∑ n ∈ Finset.range N, (u n).im) / (N : ℝ) := by
    simp [f, ← Complex.ofReal_natCast, Complex.div_ofReal_im, Complex.im_sum]
  have hlimRe : Tendsto (fun N => (f N).re) atTop (𝓝 L.re) := by
    simp only [hre]
    apply tendsto_realPrefixMean_of_sampled_prefixes (fun n => (u n).re) M
      (fun n => (Complex.abs_re_le_norm _).trans (hM n)) p hp L.re hgap
    have ht : Tendsto (fun j => (f (p j)).re) atTop (𝓝 L.re) :=
      (Complex.continuous_re.tendsto L).comp hlim
    simpa only [hre] using ht
  have hlimIm : Tendsto (fun N => (f N).im) atTop (𝓝 L.im) := by
    simp only [him]
    apply tendsto_realPrefixMean_of_sampled_prefixes (fun n => (u n).im) M
      (fun n => (Complex.abs_im_le_norm _).trans (hM n)) p hp L.im hgap
    have ht : Tendsto (fun j => (f (p j)).im) atTop (𝓝 L.im) :=
      (Complex.continuous_im.tendsto L).comp hlim
    simpa only [him] using ht
  have hr := (Complex.continuous_ofReal.tendsto _).comp hlimRe
  have hi := ((Complex.continuous_ofReal.tendsto _).comp hlimIm).mul_const Complex.I
  simpa only [Function.comp_def, Complex.re_add_im] using hr.add hi

end Normality
