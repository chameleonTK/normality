module

public import Normality.Definitions

@[expose] public section

namespace Normality

open Filter

/-- The set of distinct overlapping words of length `k` seen anywhere
in a stream over a finite alphabet. -/
noncomputable def factorWords {b : ℕ} (s : ℕ → Fin b) (k : ℕ) :
    Finset (Fin k → Fin b) :=
  open Classical in
  Finset.univ.filter fun w => ∃ i : ℕ, w = fun j => s (i + j.val)

/-- The number of distinct words of length `k` in a stream. -/
noncomputable def factorComplexity {b : ℕ} (s : ℕ → Fin b) (k : ℕ) : ℕ :=
  (factorWords s k).card

private theorem exists_repeat_of_factorComplexity_le {b k M : ℕ}
    (s : ℕ → Fin b) (hs : factorComplexity s k ≤ M) :
    ∃ a d : ℕ, 0 < d ∧ a + d ≤ M ∧
      ∀ t < k, s (a + t) = s (a + d + t) := by
  classical
  let f (i : ℕ) (j : Fin k) := s (i + j.val)
  have hcard : (factorWords s k).card < (Finset.range (M + 1)).card := by
    simpa [factorComplexity] using (Nat.lt_succ_of_le hs)
  have hmaps : ∀ i ∈ Finset.range (M + 1), f i ∈ factorWords s k := by
    intro i _
    simp only [factorWords, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨i, rfl⟩
  obtain ⟨i, hi, j, hj, hne, heq⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to hcard hmaps
  wlog hij : i < j generalizing i j
  · exact this j hj i hi hne.symm heq.symm (by omega)
  have hj' := Finset.mem_range.1 hj
  have he : i + (j - i) = j := by omega
  refine ⟨i, j - i, by omega, by omega, fun t ht => ?_⟩
  rw [he]
  exact congrFun heq ⟨t, ht⟩

/-- A low factor count produces a long repeated segment near the beginning
of the stream. The shift is bounded above by the factor-count bound and
below by a fixed positive fraction of the original word length. -/
theorem exists_long_repeat_of_factorComplexity_le {b k κ : ℕ}
    (s : ℕ → Fin b) (hκ : 1 ≤ κ)
    (hs : factorComplexity s k ≤ κ * k) :
    ∃ a p : ℕ, 0 < p ∧ a ≤ κ * k ∧ p ≤ κ * k ∧ k ≤ 4 * p ∧
      ∀ t < k / 2, s (a + t) = s (a + p + t) := by
  obtain ⟨a, d, hd, hbound, hrepeat⟩ := exists_repeat_of_factorComplexity_le s hs
  by_cases hlarge : k ≤ 4 * d
  · exact ⟨a, d, hd, by omega, by omega, hlarge, fun t ht => hrepeat t (by omega)⟩
  let m := (k / 2) / d
  let p := m * d
  have hm : 0 < m := Nat.div_pos (by omega) hd
  have hp : 0 < p := Nat.mul_pos hm hd
  have hple : p ≤ k / 2 := Nat.div_mul_le_self _ _
  have hpclose : k / 2 < p + d := by
    have h := Nat.mod_add_div (k / 2) d
    rw [Nat.mul_comm d] at h
    have h' := Nat.mod_lt (k / 2) hd
    dsimp [p, m]
    omega
  have hpBound : p ≤ κ * k := by
    have hle : k ≤ κ * k := by
      simpa only [one_mul] using Nat.mul_le_mul_right k hκ
    omega
  refine ⟨a, p, hp, by omega, hpBound, by omega, fun t ht => ?_⟩
  have hsteps (r : ℕ) : t + r * d ≤ k → s (a + t) = s (a + r * d + t) := by
    induction r with
    | zero => simp
    | succ r ihr =>
      rw [Nat.succ_mul]
      intro h
      refine (ihr (by omega)).trans ?_
      have hh := hrepeat (r * d + t) (by omega)
      convert hh using 1 <;> congr 1 <;> omega
  exact hsteps m (by change t + p ≤ k; omega)

/-- A cofinal set of low-complexity lengths supplies bounded preperiods
and unbounded repeated blocks. With `q = 3 * κ`, the repetition extends
through a fraction at least `1 / q` of a second copy. The comparison
`q * t < p` implements the ceiling used for a fractional copy. -/
theorem exists_unbounded_repetitions_of_frequently_factorComplexity_le {b κ : ℕ}
    (s : ℕ → Fin b) (hκ : 1 ≤ κ)
    (hs : ∃ᶠ k : ℕ in Filter.atTop, factorComplexity s k ≤ κ * k) :
    ∀ L : ℕ, ∃ a p : ℕ, 0 < p ∧ L ≤ p ∧ a ≤ (4 * κ) * p ∧
      ∀ t : ℕ, 3 * κ * t < p → s (a + t) = s (a + p + t) := by
  intro L
  obtain ⟨k, hk, hL⟩ := (hs.and_eventually (eventually_ge_atTop (4 * L + 2))).exists
  obtain ⟨a, p, hp, ha, hpκ, hpk, hrep⟩ :=
    exists_long_repeat_of_factorComplexity_le s hκ hk
  have hka : κ * k ≤ (4 * κ) * p := by
    calc
      κ * k ≤ κ * (4 * p) := Nat.mul_le_mul_left _ hpk
      _ = (4 * κ) * p := by ac_rfl
  refine ⟨a, p, hp, by omega, ha.trans hka, fun t ht => hrep t ?_⟩
  by_contra! h
  have hhalf : k ≤ 3 * t := by omega
  have hlarge : κ * k ≤ (3 * κ) * t := calc
    κ * k ≤ κ * (3 * t) := Nat.mul_le_mul_left _ hhalf
    _ = (3 * κ) * t := by ac_rfl
  exact (not_lt_of_ge (hpκ.trans hlarge)) ht

end Normality
