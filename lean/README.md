# Lean formalization

The project defines overlapping block occurrence counts and limiting-frequency normality for streams over a fixed finite alphabet, plus a sequence-level interval-frequency definition for uniform distribution.

## Current state

- `Normality/Definitions.lean` contains foundational definitions and three verified finite-count lemmas. `Normality/PrefixStability.lean` adds a finite-prefix theorem. `Normality/EditBounds.lean` proves the two finite edit-window bounds.
- `lean-toolchain` pins Lean 4.35.0; `lakefile.toml` pins Mathlib v4.35.0.
- `bootstrap-macos.sh` is a project-local bootstrap for Apple Silicon macOS. It downloads the official elan v4.4.0 release, checks its published SHA-256 digest, installs elan under `lean/.elan-home`, resolves Mathlib, fetches Mathlib's cache, and runs `lake build`. It does not edit shell startup files or use Homebrew.
- The bootstrap completed in the user's network-enabled environment. Lean 4.35.0 and Mathlib v4.35.0 are installed locally; the root library and definitions compiled successfully with `lake build` (9,049 jobs).
- The definitions module now uses Mathlib's `module` syntax; the former non-fatal warning is cleared.
- `Normality/EditDensity.lean` proves that zero-density coordinate substitutions preserve every fixed-word limiting frequency and symbolic normality (T08). The full build passed on 2 December 2026 (9,052 jobs).
- `Normality/OrbitMeasures.lean` proves invariance of weak subsequential orbit-measure limits, including the fixed-base circle map (T20). The [proof record](../research/notes/LEAN-03-orbit-measures.md) gives the exact convergence hypotheses.
- [`Normality/Radix.lean`](Normality/Radix.lean) defines canonical real digits and both normality predicates. It verifies the orbit shift, weighted prefix value and half-open radix interval (T43). The full root build passed on 2 December 2026 (9,054 jobs).
- [`Normality/RadixWords.lean`](Normality/RadixWords.lean) identifies each word with a radix interval and transfers finite occurrence counts and limiting frequencies (T44).
- [`Normality/PerturbedOrbit.lean`](Normality/PerturbedOrbit.lean) verifies the exact tail identity and circle equidistribution transfer for decaying forcing (T26).
- [`Normality/Wall.lean`](Normality/Wall.lean) proves Wall's equivalence (T03), and [`Normality/RationalOrbits.lean`](Normality/RationalOrbits.lean) proves rational nonnormality (T01).
- [`Normality/BBP.lean`](Normality/BBP.lean) and [`Normality/BBPOrbit.lean`](Normality/BBPOrbit.lean) verify the BBP identity and its circle recurrence transfer (T45).
- [`Normality/FourierLimits.lean`](Normality/FourierLimits.lean) proves Weyl's criterion for circle tests and real interval frequencies (T04). [`Normality/BBPFourier.lean`](Normality/BBPFourier.lean) gives the exact signed-residue criterion for base-16 normality of π (T48).
- [`Normality/PrefixMarginals.lean`](Normality/PrefixMarginals.lean) proves that frequencies at an unbounded set of word lengths determine all fixed-word frequencies (T49).
- Tool inspection found Lean 4.35.0, Lake 5.0.0-src, and Mathlib v4.35.0 locally. A name scan found general topological entropy and conditional-probability modules but no direct Weyl-criterion or strong-law module matching these target formulations; no theorem formalization was started from a library theorem.
- Borel (T02), base-power equivalence (T05), rational-affine invariance (T07), Piatetski–Shapiro (T09/T31) and empirical block entropy (T17) pass the root build. [Proofs and verification](../research/notes/LEAN-03-normality-core.md).
- T13 verifies normality of the Stoneham series in the construction base for every coprime pair. [Proof and verification](../research/notes/LEAN-03-stoneham-normality.md).
- T14 verifies that the Stoneham number α₂,₃ fails simple normality in base 6. [Proof and verification](../research/notes/LEAN-03-stoneham-base-six.md).
- T36 verifies the all-prefix numeral concatenation criterion. T11 and T10 verify Copeland–Erdős and Champernowne using an independent fixed-word concentration estimate. [T36](../research/notes/LEAN-03-concatenation.md) · [T11/T10](../research/notes/LEAN-03-classical-concatenation.md).
- [`Normality/Compatibility.lean`](Normality/Compatibility.lean) proves exact equivalence with the [unmodified pinned upstream definition](Normality/External/NormalNumber.lean) (T46), including empty words and the explicit b ≥ 2 guard. This is a local source compatibility check, not a full upstream CI reproduction.
- [`Normality/OneSided.lean`](Normality/OneSided.lean) proves the finite word partition and eventual lower-frequency criterion (T47). It supplies no estimate for π.
- RQ-15 root verification passed on 2 December 2026 (9,064 jobs); [all twelve axiom outputs](../research/checks/RQ-15-axioms.txt) use only the standard foundational axioms. [Build output](../research/checks/RQ-15-root-build.txt) · [reusable check script](../research/checks/RQ-15-axioms.lean) · [separate review](../research/notes/RQ-15-review.md).
- T50–T52 verify finite-prefix invariance, the truncation bound from zero runs, and the long-period discrepancy example. Bellard’s coefficient pairing, rectangular boundary estimates and the Fourier lag identity are also checked. [Proof and checks](../research/notes/LEAN-prefix-and-radix.md).
- T53 verifies [finite weighted differencing with exact radix lags](../research/notes/RQ-14-FOU-05-weighted-differencing.md). T54 verifies [joint invariance of a given weak rectangular limit](../research/notes/RQ-14-RIG-02-rectangle-limits.md).
- T55–T57 verify the [finite-attractor exclusion, conditional BBP transfer, and dense-orbit word occurrence](../research/notes/RQ-14-REC-02-finite-attractors.md).
- T58–T60 verify the [finite endpoint bound, BBP error certificate, and radix approximants](../research/notes/RQ-14-HOT-01-endpoint-visits.md).
- The 7 December integrated build passed 9,239 jobs and accepted T18, T19, T34 and T38. The combined audit checked 126 public theorems. [Verification](../research/notes/LEAN-03-batch-verification.md).
- T25 verifies the Gauss map is ergodic and proves joint absolute and continued-fraction normality. [T25 proof and checks](../research/notes/T25-source-map.md).
- The [coverage audit](../research/notes/LEAN-COVERAGE.md) maps Lean declarations to the theorem ledger and records the boundary of each proof.

### Run the local setup

To install or refresh the local toolchain and build, run from the repository root:

```sh
bash lean/bootstrap-macos.sh
```

The script targets Apple Silicon macOS and requires `curl`, `tar`, `shasum`, and network access to GitHub. It may download the Lean toolchain and Mathlib sources/cache, which can require several gigabytes of free disk space. After setup, use the project-local executables to rebuild with:

```sh
export ELAN_HOME="$PWD/lean/.elan-home"
export PATH="$ELAN_HOME/bin:$PATH"
cd lean
lake build
```

Paste the full bootstrap output back into the research session if it fails; retain the exact error and do not mark any formalization complete until `lake build` succeeds.

## Suggested formalization order

1. Establish a reproducible Lean/Mathlib project and compile the definitions.
2. Prove elementary finite-count lemmas, including the difference between complete-window and all-starts counts.
3. Build on the verified word/interval correspondence and Wall's theorem toward Weyl's criterion and the interval/Haar bridge. Continue the BBP residue and finite-attractor arguments using the verified BBP identity and circle-orbit transfer. See the [π roadmap](../research/notes/RQ-14-pi-normality-roadmap.md).
4. Use Long’s verified aligned base-power criterion and the all-prefix interpolation proof where applicable. [Proof and audit](../research/notes/LEAN-03-long-and-prefix-interpolation.md).
5. Use the verified concatenation and concentration estimates for T36, Copeland–Erdős and Champernowne. For the next research task, see [CONTINUE.md](../CONTINUE.md).

Keep all theorem assumptions and limit quantifiers explicit. Replace this list with verified Lean declarations only as builds succeed.
