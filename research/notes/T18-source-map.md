# T18 — finite-state compression and dimension

[Theorem ledger](../THEOREM-LEDGER.md) · [Local bibliography](../../library/REFERENCES.md)

6 December 2026. This port map records the proof route accepted in the [7 December integrated batch](LEAN-03-batch-verification.md). The local [finite-record draft](../../lean/Normality/FiniteStateCompressionDraft.lean) covers the state-reachability and counting step.

## Exact statements and models

| Source | Statement and conventions | Matching pinned R90 declarations |
| --- | --- | --- |
| R14, Becher and Heiber, *Normal numbers and finite automata* (2013), §§2.1–3 | For each fixed pair of finite alphabets (A,B) of size at least two, an input stream is normal iff every lossless deterministic sequential transducer has liminf normalized output rate at least (1). The machine reads one input symbol per step and emits a finite word. Losslessness is injectivity of input word ↦ (output word, final state) from the designated start state. The denominator is (n\log_{|B|}|A|). Normality in the proof uses aligned blocks. | `Agafonov.Becher.A2Compression` defines `SequentialTable`, `FiniteLossless`, `informationUnit`, and `streamRate`. Specialize to one output tape. `Agafonov.Becher.A2Plain` proves `finiteRecordCharacterizationStatement_holds` and both component directions. `A2Statements.alignedNormalityStatement` specifies the passage to aligned blocks. |
| R21, Dai, Lathrop, Lutz and Mayordomo, *Finite-state dimension* (2004), §7, Theorem 7.2, p. 27 | Binary input and output, finite words decoded from output and final state, and liminf output bits per input bit. The infimum over information-lossless compressors equals finite-state dimension of the singleton binary sequence. | `Agafonov.FSD.StatementsDLLM` defines `Compressor`, `Compressor.IL`, `Compressor.ratio`, `fsCompressionRatio`, and `paperDim`. In `Agafonov.FSD.CompressionCharacterization`, `compressionCharacterization_holds` proves the equality. |
| R46, Bourke, Hitchcock and Vinodchandran, *Entropy rates and finite-state dimension* (2005), Theorems 5.10 and 6.1, author draft pp. 14–15 | Binary finite-state dimension equals the lower aligned block entropy rate, and is one iff the stream is normal. The normality convention in (6.1) is sliding. | `Agafonov.FSD.BHVEntropyDimension.dimensionBlockEntropy_holds` and `Agafonov.FSD.BHVApplications.normalDimension_holds`. `BHVLogLossTransport.logLossDimension_holds` identifies the BHV dimension with `paperDim`. |

The three local PDFs were read. R90 is the local archive at revision `9b72ace84798af53333c64df723887e5659356ca`, with SHA-256 `76a85159af94544932c019fcdf238d32d6e11e9262b0a6374b8153e94dd872c1`. No source access was blocked. The archive retains Apache-2.0 and pins Lean `v4.31.0-rc2` and Mathlib `96fd0fff3b8837985ae21dd02e712cb5df72ec05`. T19 already vendors a source subset at that revision. The three R90 proofs above are outside that subset. Counting direct and transitive `Agafonov.*` imports from each entry point independently gives 67 new files for `A2Plain`, 18 for `CompressionCharacterization`, and 70 for `BHVApplications`. These counts overlap across entry points. The compatibility and build results for the selected pair appear below.

For an R90 import, the existing local theorem `isNormalStream_iff_agafonov_isNormal` identifies sliding block frequencies with `Agafonov.IsNormal` over `Fin a`. The R14 finite-word model can use this bridge directly. The separate R90 model `Agafonov.Becher.Transducer`, with `OneToOne` on accepted infinite inputs, has different hypotheses. Its standalone normality result needs `plainRatioCompatibilityStatement_holds` to transfer to the R14 finite-record infimum. For the R21–R46 step, the bridge also needs `Bool ≃ Fin 2` pointwise, with `encodeBit` as the forward map, and the archived `logLossDimension_holds` equality. The local T17 result concerns convergence to maximum entropy for each fixed sliding block size. R46 Theorem 5.10 uses lower entropy rates of aligned blocks, so T17 by itself does not supply the dimension identification.

## Proof route for a local reconstruction

Fix the alphabets and a lossless machine. If (u) reaches state (p), two continuations with equal records from (p) give equal records from the initial state after prepending (u). Hence the continuations coincide. For a fixed reachable start and output length (ell), each possible record lies in (B^\ell\times Q), so at most (|B|^\ell|Q|) distinct input blocks of length (k) yield that length. This is the local draft's `FiniteStateCompressor.card_fixed_output_length_le`, the binary count used in R21 Lemma 7.6 with finite output alphabet generalized.

For R14’s lower rate, take the union over reachable states and all lengths at most (L=\lfloor(1-\varepsilon)k\log_{|B|}|A|\rfloor). The geometric sum bounds the number of blocks that can emit at most (L) symbols by (|Q|^2|B|^{L+1}). Its ratio to (|A|^k) is at most (|Q|^2|B||A|^{-\varepsilon k}). First choose (k) large for this fixed machine and (0<\varepsilon<1), then let the number of aligned blocks grow. A normal stream meets these block frequencies uniformly over the finite block alphabet. The proportion of large-output blocks approaches the fraction in that alphabet, so their output length alone gives normalized liminf at least ((1-\varepsilon)^2) with a suitable (k). An incomplete final block changes the input length by less than (k) and contributes nonnegative output length. The full-prefix lower bound follows, and then (\varepsilon\downarrow0).

For the converse, take a fixed size (k>0) whose aligned empirical block law fails to converge to uniform. Compactness of the finite probability simplex gives a cofinal subsequence with a nonuniform limit (p). Its entropy in base (|B|) is strictly below (k\log_{|B|}|A|). To handle zero masses, use the positive law (q=(1-\tau)p+\tau U) for small (0<\tau<1), with (U) uniform. Its cross entropy against (p) is at most (H(p)-\log_{|B|}(1-\tau)), preserving a positive gap for small (\tau). This supplies finite code lengths even on words with symbols of zero limiting mass. For batches of (m) consecutive aligned blocks, use the ceiling of the sum of their (-\log_{|B|}q)-costs as a length prescription. These lengths satisfy Kraft's inequality because products of the probabilities sum to one. A prefix code with these lengths realizes a total finite-state compressor buffering fewer than (mk) input symbols. The final state records the incomplete batch, so the output plus final state decodes every finite input. Summing costs over emitted batches incurs at most (1/m) output symbols of rounding overhead per aligned block, without requiring convergence of empirical frequencies at size (mk). Take (m) large enough for the entropy gap, fix the machine, and use the chosen cofinal subsequence to bound its liminf strictly below one. Either direction respects a fixed input alphabet and the order of limits.

## Scope checks and outstanding obligations

- A one-state copy machine on equal alphabets has rate exactly one, including on a constant stream. The incompressibility quantifier is over every lossless machine. A bounded final-state record cannot store an arbitrary finite input forever.
- A constant stream is compressible via a batch code reserving a short word for its repeated batch, while the final state buffers the incomplete batch. A simply normal periodic stream can have uniform letters while a longer aligned block law has a deficit, so the converse must choose a block size before applying the coding argument.
- The reachable-state hypothesis permits arbitrary transition behavior at unreachable states. No injectivity on individual outputs is assumed. The proof also needs bounded-emission control if it transfers exact rates from aligned prefix lengths, rather than just the inequalities above.
- The initial local counting draft stops before both rate bounds and the binary dimension equivalence. The pinned-source route below covers these obligations. The accepted port has an AI-assisted scope review.

## Lean 4.35.0 compatibility probe · 6 December 2026

A scratch-only build used the project's pinned Lean and cached Mathlib
artifacts. The union of `A2Plain` and `CompressionCharacterization`
requires 86 additional source files beyond T19's existing vendor tree:
81 Agafonov modules and five archived DoobSelection modules. The
existing 23 Agafonov source overlaps match byte-for-byte. The DoobSelection
dependency enters through `Agafonov.BernoulliFiniteLaw`.

- `Agafonov/Holzer/LogSpaceDefinitions.lean`: keep the derived
  `DecidableEq` for `Move` and supply an explicit `Fintype Move`
  with elements `{Move.left, Move.stay, Move.right}` and completeness
  `by cases x <;> simp`. This repairs the dependent rewrite in the
  generated instance.
- `doob-selection/DoobSelection/Measure.lean`: in
  `measurable_prefixVector`, replace the obsolete
  `measurable_pi_lambda` application with
  `exact Measurable.of_eval (fun i => measurable_pi_apply (i : ℕ))`.
- `FSD/CompressionRecords.lean` and `FSD/AccountCapital.lean`:
  both compiled in scratch with
  `-Dbackward.isDefEq.respectTransparency.types=false`, resolving
  the five dependent rewrites. Audit any localized options alongside
  the port if these modules are imported.
- The full-alphabet probe passed 56 of 72 new modules before errors in
  `Becher/A2Unary.lean` lines 127 and 169 (equation unfolding and a
  dependent rewrite through the unary state type). A future migration
  can try the exposed equation definition and an explicit state type.

An isolated `A2Unary` check with the same transparency option emitted
warnings only. The full root still needs to be rebuilt. The binary probe
passed 14 of 18 new modules before the following errors:

- `FSD/AccountSimulation.lean` line 162 leaves a `List.foldl` on the
  empty list, and lines 172, 175 and 205 have dependent rewrite failures.
  Try `List.foldl_nil` in the nil case and the localized option.
- `FSD/CompressorGambler.lean` line 319 applies
  `Finset.prod_le_prod` to real values. Try `Finset.prod_le_prod₀`,
  which accepts the nonnegativity premise already addressed by the proof.

The follow-up below records the successful repairs and root checks.

For the binary bridge, convert letters and finite output lists through
the `Bool ≃ Fin 2` equivalence. Compare initial/final states and the
single output tape to preserve injectivity of finite records. At alphabet
sizes two, the R14 normalization unit is one. The binary prefix ratios
are bounded by the emitting machine's finite maximum transition-output
length. Use this bound to transfer their liminf from extended nonnegative
reals to reals. The R21 compression ratio is at most one, and a strictly
smaller infimum gives an information-lossless compressor of rate below
one. This avoids a separate exact identity between the two infima.
No new vendor modules have been added by this probe.

## Scratch source roots compiled · 7 December 2026

Both upstream entry points compiled with the pinned Lean 4.35.0 frontend
and the project's cached Mathlib. The full-alphabet route compiled 72
of 72 fresh modules with the DoobSelection API repair and the backward
transparency option on `A2Unary`. The binary route compiled 18 of 18
using the explicit `Move` instance, the `Finset.prod_le_prod₀` change,
and the backward transparency option on the affected record, account
and compressor modules. The `List.foldl_nil` step was already present
in the archived source. These checks used a scratch module tree.

The source closure proves the two imported endpoint statements. The
local compatibility proofs separately check that normality uses the
same overlapping frequencies, the finite-record losslessness tests
coincide, and the two normalizations give the same binary rate.

## Local compatibility proofs

[FiniteStateCompression.lean](../../lean/Normality/FiniteStateCompression.lean)
identifies local finite-state compressors with one-output source tables.
The two models compare the same emitted word and final state on every
finite input from the designated start state. The proof checks exact
records, the lossless predicate and the normalized prefix rates. It
concludes the general fixed-alphabet incompressibility equivalence.

[FiniteStateDimension.lean](../../lean/Normality/FiniteStateDimension.lean)
matches source tables with the binary compressor model through the
\(\mathrm{Bool}\simeq\mathrm{Fin}\,2\) alphabet equivalence. Variable-length
output words retain their lengths. The finite upper bound on per-step
emission justifies moving the conversion to real numbers through the
liminf, and the normality statement refers to dimension of a singleton
sequence. A strict compression ratio below one yields a specific
compressor, so passage to the infimum needs no minimizer.

The two local proof files compile with the pinned scratch objects and
with the vendored repository sources. The focused build passed 9,160
jobs. [Build excerpt](../checks/T18-focused-build.txt)
A separate AI-assisted review checked the finite-word model, both
prefix conventions including the empty prefix, and the dimension
endpoint. The import preflight checked the axioms of the two upstream
endpoint theorems and found only `propext`, `Classical.choice` and
`Quot.sound`. The [combined root build and axiom audit](LEAN-03-batch-verification.md) also passed.
