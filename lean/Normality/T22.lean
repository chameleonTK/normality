module

public import Normality.R17EffectivePrimrec
public import Normality.TM2Bridge

@[expose] public section

/-!
# T22: a computable absolutely normal Liouville number

The witness is `effX`, the limit of the effective R17 construction. Its binary prefixes are the
primitive recursive `effPrefix`, and the bridge `TM2Bridge.tm2Computable_of_computable` turns any
computable `ℕ → List Bool` into a `TM2Computable` machine in the repository's encoding.
-/

namespace Normality

/-- **T22.** Some real number is absolutely normal, Liouville, and has computable binary
prefixes (in the sense of `Turing.TM2Computable`, unary input, Boolean output). -/
theorem t22_computable_absolutelyNormal_liouville :
    ∃ x : ℝ, isAbsolutelyNormal x ∧ Liouville x ∧ hasComputableBinaryPrefixes x :=
  t22_of_bridge fun _ hf => TM2Bridge.tm2Computable_of_computable hf

/-- The explicit witness. -/
theorem effX_t22 : isAbsolutelyNormal effX ∧ Liouville effX ∧ hasComputableBinaryPrefixes effX := by
  refine ⟨effX_isAbsolutelyNormal, effX_liouville, ?_⟩
  unfold hasComputableBinaryPrefixes
  exact TM2Bridge.tm2Computable_of_computable computable_binaryNormalityPrefix_effX

end Normality
