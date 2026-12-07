module

public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Filter.AtTopBot.Tendsto

@[expose] public section

namespace Normality

open Filter

/-- Each run starts after its prescribed threshold and at least twice
as late as the preceding run's start. -/
def schmidtRunStart (T : ℕ → ℕ) : ℕ → ℕ
  | 0 => max 1 (T 0)
  | m+1 => max (2*schmidtRunStart T m) (T (m+1))

theorem schmidtRunStart_pos (T : ℕ → ℕ) (m : ℕ) : 0 < schmidtRunStart T m := by
  induction m with
  | zero => exact (show 0 < 1 by decide).trans_le (le_max_left _ _)
  | succ m ih => exact (Nat.mul_pos (by decide) ih).trans_le (le_max_left _ _)

theorem schmidtRunStart_ge_threshold (T : ℕ → ℕ) (m : ℕ) : T m ≤ schmidtRunStart T m := by
  cases m <;> exact le_max_right _ _

theorem schmidtRunStart_double_le (T : ℕ → ℕ) (m : ℕ) :
    2*schmidtRunStart T m ≤ schmidtRunStart T (m+1) :=
  le_max_left _ _

theorem schmidtRunStart_strictMono (T : ℕ → ℕ) : StrictMono (schmidtRunStart T) := by
  apply strictMono_nat_of_lt_succ
  intro m
  have hp := schmidtRunStart_pos T m
  exact (show schmidtRunStart T m < 2*schmidtRunStart T m by omega).trans_le
    (schmidtRunStart_double_le T m)

/-- A strictly increasing schedule eventually passes any fixed stage. -/
theorem schmidt_exists_next_run_start {L : ℕ → ℕ} (hL : StrictMono L) (n : ℕ) :
    ∃ m : ℕ, n < L (m+1) := ⟨n, (Nat.lt_succ_self n).trans_le (hL.id_le _)⟩

/-- The run containing stage n, with the initial stages before L 0
assigned index zero. -/
noncomputable def schmidtRunIndex (L : ℕ → ℕ) (hL : StrictMono L) (n : ℕ) : ℕ :=
  Nat.find (schmidt_exists_next_run_start hL n)

theorem schmidtRunIndex_lt_next_start {L : ℕ → ℕ} (hL : StrictMono L) (n : ℕ) :
    n < L (schmidtRunIndex L hL n+1) :=
  Nat.find_spec (schmidt_exists_next_run_start hL n)

theorem schmidtRunIndex_start_le {L : ℕ → ℕ} (hL : StrictMono L) {n : ℕ} (hn : L 0 ≤ n) :
    L (schmidtRunIndex L hL n) ≤ n := by
  rcases h : schmidtRunIndex L hL n with _ | m
  · exact hn
  · have hprev : m < Nat.find (schmidt_exists_next_run_start hL n) := by
      change m < schmidtRunIndex L hL n
      rw [h]
      exact Nat.lt_succ_self m
    exact le_of_not_gt (Nat.find_min (schmidt_exists_next_run_start hL n) hprev)

/-- The run is characterized by the half-open interval between its two
consecutive starts. -/
theorem schmidtRunIndex_eq_of_bounds {L : ℕ → ℕ} (hL : StrictMono L) {m n : ℕ}
    (hmn : L m ≤ n) (hnm : n < L (m+1)) : schmidtRunIndex L hL n = m := by
  have h₁ : schmidtRunIndex L hL n ≤ m :=
    Nat.find_min' (schmidt_exists_next_run_start hL n) hnm
  have h₂ : m ≤ schmidtRunIndex L hL n := by
    by_contra! h
    have hn := schmidtRunIndex_lt_next_start hL n
    exact (hn.trans_le ((hL.monotone h).trans hmn)).false
  exact h₁.antisymm h₂

theorem schmidtRunIndex_at_start {L : ℕ → ℕ} (hL : StrictMono L) (m : ℕ) :
    schmidtRunIndex L hL (L m) = m :=
  schmidtRunIndex_eq_of_bounds hL le_rfl (hL (Nat.lt_succ_self m))

theorem tendsto_schmidtRunIndex {L : ℕ → ℕ} (hL : StrictMono L) :
    Tendsto (schmidtRunIndex L hL) atTop atTop := by
  apply tendsto_atTop.mpr
  intro m
  filter_upwards [eventually_ge_atTop (L m)] with n hn
  by_contra! h
  exact ((schmidtRunIndex_lt_next_start hL n).trans_le
    ((hL.monotone h).trans hn)).false

/-- The run schedule returns to label i at stages with two-adic valuation i. -/
def schmidtRecurrentIndex (m : ℕ) : ℕ := padicValNat 2 (m+1)

/-- Every label is visited arbitrarily late in the run schedule. -/
theorem schmidtRecurrentIndex_cofinal (i N : ℕ) :
    ∃ m ≥ N, schmidtRecurrentIndex m = i := by
  let a := 2^i*(2*N+1)
  have ha : 0 < a := by dsimp [a]; positivity
  have hpow : 0 < (2 : ℕ)^i := pow_pos (by decide) _
  have hN : 2*N+1 ≤ a := Nat.le_mul_of_pos_left _ hpow
  have hodd : ¬2 ∣ 2*N+1 := by omega
  refine ⟨a-1, by omega, ?_⟩
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  rw [schmidtRecurrentIndex, Nat.sub_add_cancel ha, show a = 2^i*(2*N+1) from rfl,
    padicValNat.mul hpow.ne' (by omega), padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd hodd, Nat.add_zero]


/-- At every stage after the initial start, its run's threshold has
already been reached. -/
theorem schmidtRunIndex_threshold_le (T : ℕ → ℕ) {n : ℕ} (hn : schmidtRunStart T 0 ≤ n) :
    T (schmidtRunIndex _ (schmidtRunStart_strictMono T) n) ≤ n :=
  (schmidtRunStart_ge_threshold T _).trans
    (schmidtRunIndex_start_le (schmidtRunStart_strictMono T) hn)

/-- The current label is never greater than the run index. -/
theorem schmidtRecurrentIndex_le (m : ℕ) : schmidtRecurrentIndex m ≤ m := by
  have hd : (2 : ℕ)^schmidtRecurrentIndex m ∣ m+1 := pow_padicValNat_dvd
  have hp := Nat.le_of_dvd (Nat.succ_pos m) hd
  have hi : schmidtRecurrentIndex m < (2 : ℕ)^schmidtRecurrentIndex m :=
    Nat.lt_pow_self (by decide)
  omega


/-- For each label there is a subsequence of run indices tending to
infinity on which every run has that label. -/
theorem schmidtRecurrentIndex_subsequence (i : ℕ) :
    ∃ σ : ℕ → ℕ, Tendsto σ atTop atTop ∧ ∀ n, schmidtRecurrentIndex (σ n) = i := by
  choose σ hσ hl using fun N => schmidtRecurrentIndex_cofinal i N
  exact ⟨σ, tendsto_atTop_mono hσ tendsto_id, hl⟩

end Normality
