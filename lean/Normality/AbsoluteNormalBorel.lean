module

public import Normality.FourierLimits

@[expose] public section

namespace Normality

open Filter

open scoped Topology

private noncomputable def normalFourierMean (b : ℕ) (h : ℤ) (N : ℕ) (x : ℝ) : ℂ :=
  (∑ n ∈ Finset.range N, fourier h (b^n • (x : UnitAddCircle))) / (N : ℂ)

private theorem continuous_normalFourierMean (b : ℕ) (h : ℤ) (N : ℕ) :
    Continuous (normalFourierMean b h N) := by
  unfold normalFourierMean
  exact (continuous_finsetSum _ fun n _ => (fourier h).continuous.comp
    ((continuous_nsmul _).comp (AddCircle.continuous_mk' (1 : ℝ)))).div_const _

private theorem tendsto_zero_iff_norm_le_inv_succ (f : ℕ → ℂ) :
    Tendsto f atTop (𝓝 0) ↔ ∀ k : ℕ, ∃ N : ℕ, ∀ M ≥ N,
      ‖f M‖ ≤ ((k : ℝ)+1)⁻¹ := by
  rw [Metric.tendsto_atTop]
  simp only [dist_zero_right]
  constructor
  · intro h k
    obtain ⟨N, hN⟩ := h ((k : ℝ)+1)⁻¹ (by positivity)
    exact ⟨N, fun M hM => (hN M hM).le⟩
  · intro h ε hε
    obtain ⟨k, hk⟩ := exists_nat_gt (ε⁻¹)
    have hinv : ((k : ℝ)+1)⁻¹ < ε := by
      rw [inv_lt_comm₀ (by positivity) hε]
      linarith
    obtain ⟨N, hN⟩ := h k
    exact ⟨N, fun M hM => (hN M hM).trans_lt hinv⟩

private def normalClosedTail (b : ℕ) (h : ℤ) (k N : ℕ) : Set ℝ :=
  ⋂ M : ℕ, if N ≤ M then {x | ‖normalFourierMean b h M x‖ ≤ ((k : ℝ)+1)⁻¹} else Set.univ

private theorem isClosed_normalClosedTail (b : ℕ) (h : ℤ) (k N : ℕ) :
    IsClosed (normalClosedTail b h k N) := by
  apply isClosed_iInter
  intro M
  split
  · exact isClosed_le (continuous_normalFourierMean b h M).norm continuous_const
  · exact isClosed_univ

private theorem mem_normalClosedTail {b : ℕ} {h : ℤ} {k N : ℕ} {x : ℝ} :
    x ∈ normalClosedTail b h k N ↔
      ∀ M ≥ N, ‖normalFourierMean b h M x‖ ≤ ((k : ℝ)+1)⁻¹ := by
  classical
  simp only [normalClosedTail, Set.mem_iInter]
  constructor
  · intro H M hM
    simpa only [ite_eq_left hM, Set.mem_ofPred_eq] using H M
  · intro H M
    by_cases hM : N ≤ M
    · simpa only [ite_eq_left hM, Set.mem_ofPred_eq] using H M hM
    · simp [hM]

/-- The set of reals normal to a fixed base b ≥ 2 is a countable
intersection of countable unions of closed sets, the Π⁰₃ upper bound. -/
theorem normalReal_isPi03 {b : ℕ} (hb : 2 ≤ b) :
    ∃ F : (ℤ × ℕ) → ℕ → Set ℝ, (∀ i N, IsClosed (F i N)) ∧
      {x : ℝ | isNormalReal b x} = ⋂ i, ⋃ N, F i N := by
  classical
  let F (i : ℤ × ℕ) (N : ℕ) :=
    if i.1 = 0 then Set.univ else normalClosedTail b i.1 i.2 N
  refine ⟨F, ?_, ?_⟩
  · intro i N
    unfold F
    split
    · exact isClosed_univ
    · exact isClosed_normalClosedTail b i.1 i.2 N
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_iUnion]
  rw [isNormalReal_iff_isUniformlyDistributedCircle_power hb,
    isUniformlyDistributedCircle_iff_fourier_average]
  constructor
  · intro h i
    by_cases hi : i.1 = 0
    · exact ⟨0, by simp [F, hi]⟩
    · obtain ⟨N, hN⟩ := (tendsto_zero_iff_norm_le_inv_succ _).1 (h i.1 hi) i.2
      exact ⟨N, by simpa only [F, ite_eq_right hi, mem_normalClosedTail, normalFourierMean] using hN⟩
  · intro h hfreq hne
    apply (tendsto_zero_iff_norm_le_inv_succ (fun N => normalFourierMean b hfreq N x)).2
    intro k
    obtain ⟨N, hN⟩ := h (hfreq, k)
    exact ⟨N, by simpa only [F, ite_eq_right hne, mem_normalClosedTail] using hN⟩

/-- Absolutely normal reals form a countable intersection of countable
unions of closed sets. The countable outer index includes the base. -/
theorem absolutelyNormal_isPi03 :
    ∃ F : (ℕ × (ℤ × ℕ)) → ℕ → Set ℝ, (∀ i N, IsClosed (F i N)) ∧
      {x : ℝ | isAbsolutelyNormal x} = ⋂ i, ⋃ N, F i N := by
  classical
  let Fb (b : ℕ) (hb : 2 ≤ b) := (normalReal_isPi03 hb).choose
  let F (i : ℕ × (ℤ × ℕ)) (N : ℕ) :=
    if hb : 2 ≤ i.1 then Fb i.1 hb i.2 N else Set.univ
  refine ⟨F, ?_, ?_⟩
  · intro i N
    unfold F
    split
    · rename_i hb
      exact (normalReal_isPi03 hb).choose_spec.1 i.2 N
    · exact isClosed_univ
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_iUnion, isAbsolutelyNormal]
  constructor
  · intro h i
    by_cases hb : 2 ≤ i.1
    · have hx : x ∈ ⋂ j, ⋃ N, Fb i.1 hb j N := by
        rw [← (normalReal_isPi03 hb).choose_spec.2]
        exact h i.1 hb
      obtain ⟨N, hN⟩ := Set.mem_iUnion.1 (Set.mem_iInter.1 hx i.2)
      exact ⟨N, by simpa only [F, dite_eq_left hb] using hN⟩
    · exact ⟨0, by simp [F, hb]⟩
  · intro h b hb
    have hx : x ∈ ⋂ j, ⋃ N, Fb b hb j N := by
      apply Set.mem_iInter.2
      intro j
      obtain ⟨N, hN⟩ := h (b, j)
      exact Set.mem_iUnion.2 ⟨N, by simpa only [F, dite_eq_left hb] using hN⟩
    rw [← (normalReal_isPi03 hb).choose_spec.2] at hx
    exact hx

end Normality
