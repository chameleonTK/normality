# R92 source provenance

This directory vendors the transitive Lean source closure of
`DiophantineApproximation.TranscendenceCriterion` from Ralf Stephan's
[Subspace-Theorems](https://github.com/rwst/Subspace-Theorems), revision
`2fc7bea12d398fbc8ea758ecb8516efe8e3ef33d`. The closure contains 47
`ArithmeticHeights` modules and 96 `DiophantineApproximation` modules.
The original module names and copyright headers are retained. See
[LICENSE](LICENSE) for the original Apache 2.0 license.

[Pinned source archive](https://codeload.github.com/rwst/Subspace-Theorems/tar.gz/2fc7bea12d398fbc8ea758ecb8516efe8e3ef33d)
SHA-256 `1072e17a54ba61961ab8cb4519d16a88a34744dadf1fe806e46fedb4c98c266e`.

The Normality Lake configuration builds this source against the
repository's pinned Mathlib. The upstream Lake configuration, comparator,
challenge files, and build scripts are outside this source closure.
The [T23 proof note](../../research/notes/T23-source-map.md) records
the compatibility bridge and verification status.

## Mathlib v4.35.0 adaptations

- `ArithmeticHeights/GramCovolume.lean` explicitly imports
  `Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace`.
- `ArithmeticHeights/SUnitTheorem.lean` explicitly imports
  `Mathlib.LinearAlgebra.Dimension.Torsion.Basic`.
- `ArithmeticHeights/PrekopaLeindler.lean` renames its real-weight
  ENNReal AM–GM lemma and its single use to avoid a declaration-name
  collision with Mathlib's NNReal-weight theorem.

- `DiophantineApproximation/ModuleCovolume.lean` replaces a recursive
  broad simplification with the fractional-ideal coercion of the zero
  ideal and multiplication by zero.

The other 139 Lean files match the pinned archive byte for byte.
