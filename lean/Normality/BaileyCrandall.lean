module

public import Normality.BaileyCrandallGrowth
public import Normality.BaileyCrandallOrbit
public import Normality.StonehamCancellation

@[expose] public section

namespace Normality

open Filter
open scoped Topology

/-- The exponent-gap criterion with the first positive exponents indexed
by zero. The proof uses strict increase of the denominator exponents. -/
theorem isNormalReal_baileyCrandall {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) (m n : ℕ → ℕ) (hm : StrictMono m) (hn : StrictMono n)
    {γ : ℝ} (hγ : 1/2 < γ)
    (hg : ∀ᶠ j : ℕ in atTop,
      baileyCrandallGapRatio c m n γ j ≤ baileyCrandallGapRatio c m n γ (j+1)) :
    isNormalReal b (baileyCrandallSeries b c m n) := by
  apply isNormalReal_baileyCrandall_of_range_cancellation hb hc m n hm hn
  intro h hh ε hε
  obtain ⟨K, hK, hcanc⟩ := stoneham_range_cancellation_all_lengths hb hc hcop h hh ε hε
  have hntop : Tendsto n atTop atTop := by
    apply tendsto_atTop.2
    intro N
    filter_upwards [eventually_ge_atTop N] with j hj
    exact hj.trans (hn.id_le j)
  have he := (tendsto_baileyCrandall_halfPower_div_gap hc hm hn hγ hg).const_mul K
  simp only [mul_zero] at he
  filter_upwards [hntop.eventually hcanc, he.eventually_lt_const hε,
    eventually_ge_atTop (1 : ℕ)] with j hj herr hj1
  have hpos : 0 < ((m j - m (j-1) : ℕ) : ℝ) :=
    Nat.cast_pos.mpr (Nat.sub_pos_of_lt (hm (by omega)))
  have herror : K * (c : ℝ)^(n j / 2 : ℕ) ≤ ε * ((m j - m (j-1) : ℕ) : ℝ) := by
    rw [← mul_div_assoc] at herr
    exact ((div_lt_iff₀ hpos).1 herr).le
  intro J _
  exact (hj (baileyCrandallNumerator b c m n j)
    (baileyCrandallNumerator_coprime b c m n hn j) J).trans (by rw [mul_add]; gcongr)

/-- The source indexing, with the series starting at index one. -/
theorem isNormalReal_baileyCrandall_from_zero {b c : ℕ} (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcop : b.Coprime c) (m n : ℕ → ℕ) (hm : StrictMono m) (hn : StrictMono n)
    {γ : ℝ} (hγ : 1/2 < γ)
    (hg : ∀ᶠ j : ℕ in atTop,
      baileyCrandallGapRatio c m n γ j ≤ baileyCrandallGapRatio c m n γ (j+1)) :
    isNormalReal b (baileyCrandallSeries b c (fun j => m (j+1)) (fun j => n (j+1))) := by
  apply isNormalReal_baileyCrandall hb hc hcop _ _
    (fun a d h => hm (Nat.succ_lt_succ h)) (fun a d h => hn (Nat.succ_lt_succ h)) hγ
  obtain ⟨k, hk⟩ := eventually_atTop.1 hg
  filter_upwards [eventually_ge_atTop (max k 1)] with j hj
  have hsource := hk (j+1) (by omega)
  have hjpred : j - 1 + 1 = j := by omega
  simpa only [baileyCrandallGapRatio, Nat.succ_eq_add_one, hjpred, Nat.add_sub_cancel] using hsource

end Normality
