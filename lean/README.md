# Lean formalization scaffold

This directory starts a future Lean formalization of RQ-01. The first file defines overlapping block occurrence counts and limiting-frequency normality for streams over a fixed finite alphabet, plus a sequence-level interval-frequency definition for uniform distribution.

## Current state

- `Normality/Definitions.lean` contains foundational definitions and one elementary verified lemma, not a completed proof of a target normality theorem.
- `lean-toolchain` pins Lean 4.35.0; `lakefile.toml` pins Mathlib v4.35.0.
- `bootstrap-macos.sh` is a project-local bootstrap for Apple Silicon macOS. It downloads the official elan v4.4.0 release, checks its published SHA-256 digest, installs elan under `lean/.elan-home`, resolves Mathlib, fetches Mathlib's cache, and runs `lake build`. It does not edit shell startup files or use Homebrew.
- The bootstrap completed in the user's network-enabled environment. Lean 4.35.0 and Mathlib v4.35.0 are installed locally; the root library and definitions compiled successfully with `lake build` (9,049 jobs).
- The successful build emitted one non-fatal warning that `Normality/Definitions.lean` imports Mathlib without the newer `module` command. This does not prevent compilation; it is recorded for later cleanup.
- Added `occurrenceCount_le_starts`, proving that a word's occurrence count among the first `N` starts is at most `N`. This declaration has compiled successfully; it is a foundational counting lemma, not one of the six target theorems.
- No theorem among Borel, Wall, Weyl, Piatetski–Shapiro, Champernowne, or Copeland–Erdős is claimed formalized.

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
3. Define canonical base-(b) digits of a real and prove the shift/cylinder correspondence used by Wall's theorem.
4. Formalize Weyl's criterion from continuous approximation/Fourier analysis.
5. Formalize the Borel argument via finite cylinders and a probability strong law.
6. Formalize the Piatetski–Shapiro entropy argument, then the concentration and concatenation estimates for Copeland–Erdős and Champernowne.

Keep all theorem assumptions and limit quantifiers explicit. Replace this list with verified Lean declarations only as builds succeed.
