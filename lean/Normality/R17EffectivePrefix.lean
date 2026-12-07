module

public import Normality.R17EffectiveLimit
public import Normality.RadixIntervalRefinement

@[expose] public section

/-!
# The binary prefixes of the effective R17 number

`binaryNormalityPrefix effX n` is given by an explicit executable function of `n`:
truncate the numerator of the `n`-th dyadic interval to depth `n` and read its bits.
-/

namespace Normality

/-- Executable prefix function. -/
def effPrefix (n : ℕ) : List Bool :=
  List.ofFn fun i : Fin n => decide ((ec n / 2 ^ (em n - n)) / 2 ^ (n - 1 - i.val) % 2 = 1)

theorem effX_mem_Ico01 : effX ∈ Set.Ico (0 : ℝ) 1 := by
  obtain ⟨h0, h1⟩ := effX_mem_Icc01
  refine ⟨h0, lt_of_le_of_ne h1 ?_⟩
  intro h
  have hirr := irrational_of_isAbsolutelyNormal effX_isAbsolutelyNormal
  rw [h] at hirr
  exact hirr ⟨1, by simp⟩

theorem effX_mem_trunc (n : ℕ) :
    effX ∈ Set.Icc (((ec n / 2 ^ (em n - n) : ℕ) : ℝ) / 2 ^ n)
      ((((ec n / 2 ^ (em n - n) : ℕ) : ℝ) + 1) / 2 ^ n) := by
  obtain ⟨h1, h2⟩ := effX_mem n
  have hn : n ≤ em n := (Nat.le_mul_of_pos_left n (by norm_num)).trans (em_ge n)
  set e := em n - n
  set k := ec n / 2 ^ e
  have hpow : (2 : ℝ) ^ em n = 2 ^ n * 2 ^ e := by rw [← pow_add]; congr 1; omega
  have hk1 : k * 2 ^ e ≤ ec n := Nat.div_mul_le_self _ _
  have hk2 : ec n < (k + 1) * 2 ^ e := by
    have := Nat.lt_succ_iff.mpr (le_refl (ec n / 2 ^ e))
    exact (Nat.div_lt_iff_lt_mul (by positivity)).mp (Nat.lt_succ_self _)
  have hk1' : (k : ℝ) * 2 ^ e ≤ ec n := by exact_mod_cast hk1
  have hk2' : (ec n : ℝ) + 1 ≤ ((k : ℝ) + 1) * 2 ^ e := by
    have : ec n + 1 ≤ (k + 1) * 2 ^ e := hk2
    exact_mod_cast this
  have hn0 : (0 : ℝ) < 2 ^ n := by positivity
  have he0 : (0 : ℝ) < 2 ^ e := by positivity
  constructor
  · refine le_trans ?_ h1
    rw [hpow, div_le_div_iff₀ hn0 (by positivity)]
    nlinarith
  · refine h2.trans ?_
    rw [hpow, div_le_div_iff₀ (by positivity) hn0]
    nlinarith

/-- **The binary prefixes of `effX` are computed by `effPrefix`.** -/
theorem binaryNormalityPrefix_effX (n : ℕ) : binaryNormalityPrefix effX n = effPrefix n := by
  rw [binaryNormalityPrefix_eq_of_mem_Icc_of_irrational
    (irrational_of_isAbsolutelyNormal effX_isAbsolutelyNormal) effX_mem_Ico01 (effX_mem_trunc n)]
  rfl

end Normality

namespace Normality

/-- **T22 modulo the computability interface.** The constructed witness is absolutely normal and
Liouville, and its binary prefixes are `effPrefix`. Two statements remain: that `effPrefix` is
`Computable` in Mathlib's sense, and the bridge from `Computable` to the repository's
`TM2Computable` interface (unary input, Boolean output). -/
theorem t22_of_computable_bridge
    (hbridge : ∀ f : ℕ → List Bool, Computable f →
      Nonempty (Turing.TM2Computable (fun n : ℕ => List.replicate n true)
        (id : List Bool → List Bool) f))
    (hcomp : Computable effPrefix) :
    ∃ x : ℝ, isAbsolutelyNormal x ∧ Liouville x ∧ hasComputableBinaryPrefixes x := by
  refine ⟨effX, effX_isAbsolutelyNormal, effX_liouville, ?_⟩
  have h : binaryNormalityPrefix effX = effPrefix := funext binaryNormalityPrefix_effX
  unfold hasComputableBinaryPrefixes
  rw [h]
  exact hbridge _ hcomp

end Normality
