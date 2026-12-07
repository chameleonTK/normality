module

public import Normality.LongCriterion
public import Mathlib.Computability.TuringMachine.Computable

@[expose] public section

namespace Normality

/-- Canonical binary prefix of length `n`, with each digit represented
by one Boolean symbol. -/
noncomputable def binaryNormalityPrefix (x : ℝ) (n : ℕ) : List Bool :=
  List.ofFn (fun i : Fin n => decide ((radixDigits 2 x i.val).val = 1))

@[simp] theorem binaryNormalityPrefix_length (x : ℝ) (n : ℕ) :
    (binaryNormalityPrefix x n).length = n := by simp [binaryNormalityPrefix]

/-- The first `n` digits are output in polynomial time in `n`.
A unary request has length exactly `n`. The output is the list of
binary digits itself, with no extra encoding expansion. -/
def hasPolyTimeBinaryPrefixes (x : ℝ) : Prop :=
  Nonempty (Turing.TM2ComputableInPolyTime
    (fun n : ℕ => List.replicate n true)
    (id : List Bool → List Bool)
    (binaryNormalityPrefix x))

/-- Computability of the binary prefix function without a time bound. -/
def hasComputableBinaryPrefixes (x : ℝ) : Prop :=
  Nonempty (Turing.TM2Computable
    (fun n : ℕ => List.replicate n true)
    (id : List Bool → List Bool)
    (binaryNormalityPrefix x))

theorem hasComputableBinaryPrefixes_of_polyTime {x : ℝ}
    (h : hasPolyTimeBinaryPrefixes x) : hasComputableBinaryPrefixes x :=
  h.map fun machine => machine.toTM2ComputableInTime.toTM2Computable

/-- The one-digit tests in every integer base suffice for absolute
normality, since they include all positive powers of each fixed base. -/
theorem isAbsolutelyNormal_iff_simplyNormal_in_all_bases (x : ℝ) :
    isAbsolutelyNormal x ↔ ∀ b : ℕ, 2 ≤ b → isSimplyNormalReal b x := by
  constructor
  · intro h b hb
    simpa only [pow_one] using IsNormalReal.simplyNormal_basePow (h b hb) Nat.one_pos
  · intro h b hb
    apply isNormalReal_of_cofinal_simplyNormal_basePowers hb x Set.univ
    · intro a
      exact ⟨a, Set.mem_univ a, le_rfl⟩
    · intro m _ hm
      exact h (b ^ m) (one_lt_pow₀ (show 1 < b by omega) hm.ne')

end Normality
