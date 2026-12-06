module

public import Normality.OneSided

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The entropy of a probability vector, with zero summands at zero mass. -/
noncomputable def finiteEntropy {ι : Type*} [Fintype ι] (p : ι → ℝ) : ℝ :=
  ∑ i, Real.negMulLog (p i)

private theorem continuous_finiteEntropy {ι : Type*} [Fintype ι] :
    Continuous (finiteEntropy : (ι → ℝ) → ℝ) :=
  continuous_finsetSum _ fun i _ => Real.continuous_negMulLog.comp (continuous_apply i)

private theorem finiteEntropy_uniform {ι : Type*} [Fintype ι] [Nonempty ι] :
    finiteEntropy (fun _ : ι => (Fintype.card ι : ℝ)⁻¹) = Real.log (Fintype.card ι) := by
  have hm : 0 < (Fintype.card ι : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
  simp only [finiteEntropy, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    Real.negMulLog, Real.log_inv]
  field_simp

private theorem eq_uniform_of_finiteEntropy_eq {ι : Type*} [Fintype ι] [Nonempty ι]
    (p : ι → ℝ) (hn : ∀ i, 0 ≤ p i) (hs : ∑ i, p i = 1)
    (h : finiteEntropy p = Real.log (Fintype.card ι)) :
    p = fun _ => (Fintype.card ι : ℝ)⁻¹ := by
  let m := (Fintype.card ι : ℝ)
  have hm : 0 < m := Nat.cast_pos.mpr Fintype.card_pos
  have hw : (∑ _ : ι, m⁻¹) = 1 := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_inv_cancel₀ hm.ne']
  have hp : (∑ i : ι, m⁻¹ • p i) = m⁻¹ := by
    simp only [smul_eq_mul, ← Finset.mul_sum, hs, mul_one]
  have hj := Real.strictConcaveOn_negMulLog.map_sum_eq_iff
    (t := Finset.univ) (w := fun _ : ι => m⁻¹) (p := p)
    (fun _ _ => inv_pos.mpr hm) hw (fun i _ => hn i)
  have heq : Real.negMulLog (∑ i : ι, m⁻¹ • p i) =
      ∑ i : ι, m⁻¹ • Real.negMulLog (p i) := by
    rw [hp]
    simp only [smul_eq_mul, ← Finset.mul_sum]
    change _ = m⁻¹ * finiteEntropy p
    rw [h, ← finiteEntropy_uniform (ι := ι)]
    rw [finiteEntropy, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← mul_assoc,
      inv_mul_cancel₀ hm.ne', one_mul]
  ext i
  simpa only [hp] using hj.1 heq i (Finset.mem_univ i)

private theorem tendsto_uniform_of_finiteEntropy_tendsto {ι : Type*} [Fintype ι] [Nonempty ι]
    (p : ℕ → ι → ℝ) (hn : ∀ N i, 0 ≤ p N i) (hle : ∀ N i, p N i ≤ 1)
    (hs : ∀ᶠ N in atTop, ∑ i, p N i = 1)
    (h : Tendsto (fun N => finiteEntropy (p N)) atTop (𝓝 (Real.log (Fintype.card ι)))) :
    Tendsto p atTop (𝓝 (fun _ => (Fintype.card ι : ℝ)⁻¹)) := by
  let S : Set (ι → ℝ) := {v | ∀ i, v i ∈ Set.Icc 0 1}
  have hS : IsCompact S := isCompact_pi_infinite fun _ => isCompact_Icc
  apply hS.tendsto_nhds_of_unique_mapClusterPt
    (Eventually.of_forall fun N i => ⟨hn N i, hle N i⟩)
  intro q hq hcluster
  obtain ⟨φ, hφq, hφ⟩ := hcluster.exists_seq_tendsto
  have hsumCont : Continuous (fun v : ι → ℝ => ∑ i, v i) :=
    continuous_finsetSum _ fun i _ => continuous_apply i
  have hsq : ∑ i, q i = 1 := by
    have h₁ := (hsumCont.tendsto q).comp hφq
    have h₂ : Tendsto (fun n => ∑ i, p (φ n) i) atTop (𝓝 1) :=
      tendsto_const_nhds.congr' ((hφ.eventually hs).mono fun _ he => he.symm)
    exact tendsto_nhds_unique h₁ h₂
  have heq : finiteEntropy q = Real.log (Fintype.card ι) :=
    tendsto_nhds_unique ((continuous_finiteEntropy.tendsto q).comp hφq) (h.comp hφ)
  exact eq_uniform_of_finiteEntropy_eq q (fun i => (hq i).1) hsq heq

/-- Empirical entropy of length-`k` words with starting indices below `N`. -/
noncomputable def empiricalBlockEntropy {b : ℕ} (x : ℕ → Fin b) (k N : ℕ) : ℝ :=
  finiteEntropy (fun w : Fin k → Fin b => (occurrenceCount x w N : ℝ) / (N : ℝ))

/-- A stream is normal exactly when the empirical block entropy reaches
its maximum in the limit at every fixed positive block length. -/
theorem isNormalStream_iff_tendsto_blockEntropy {b : ℕ} (hb : 2 ≤ b)
    (x : ℕ → Fin b) :
    isNormalStream b x ↔ ∀ k : ℕ, 0 < k →
      Tendsto (empiricalBlockEntropy x k) atTop (𝓝 ((k : ℝ) * Real.log b)) := by
  have hb0 : b ≠ 0 := by omega
  constructor
  · intro h k hk
    let : Nonempty (Fin k → Fin b) := ⟨fun _ => ⟨0, by omega⟩⟩
    have hcard : ((Fintype.card (Fin k → Fin b) : ℕ) : ℝ) = (b : ℝ)^k := by simp
    have he : Real.log (Fintype.card (Fin k → Fin b)) = (k : ℝ) * Real.log b := by
      rw [hcard, Real.log_pow]
    rw [← he, ← finiteEntropy_uniform (ι := Fin k → Fin b)]
    apply (continuous_finiteEntropy.tendsto _).comp
    apply tendsto_pi_nhds.2
    intro w
    simpa only [hcard, one_div] using h.2 k hk w
  · intro h
    refine ⟨hb, fun k hk w => ?_⟩
    let : Nonempty (Fin k → Fin b) := ⟨fun _ => ⟨0, by omega⟩⟩
    let p (N : ℕ) (w : Fin k → Fin b) := (occurrenceCount x w N : ℝ) / (N : ℝ)
    have hcard : ((Fintype.card (Fin k → Fin b) : ℕ) : ℝ) = (b : ℝ)^k := by simp
    have he : Real.log (Fintype.card (Fin k → Fin b)) = (k : ℝ) * Real.log b := by
      rw [hcard, Real.log_pow]
    have hp := tendsto_uniform_of_finiteEntropy_tendsto p (fun _ _ => by dsimp [p]; positivity)
      (fun N i => by
        by_cases hN : N = 0
        · simp [p, hN]
        · exact (div_le_one (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hN))).2
            (by exact_mod_cast occurrenceCount_le_starts x i N))
      ((eventually_gt_atTop (0 : ℕ)).mono (fun _ hN => sum_wordFrequency x k hN))
      (he ▸ h k hk)
    simpa only [hcard, one_div] using tendsto_pi_nhds.1 hp w

end Normality
