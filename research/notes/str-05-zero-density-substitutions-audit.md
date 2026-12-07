# STR-05 · zero-density substitutions preserve normality · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-str-05-zero-density-substitutions.md) · [Thai](../../learning/_posts/th/2026-12-07-str-05-zero-density-substitutions.md).

## Mathematical and editorial self-audit

Read local T08 / LEAN-03-edit-windows, RQ-10 §2 and the primary Szüsz–Volkmann §0.9 printed p.401 (PDF p.4). Scoped proof to aligned substitutions, although source relation is broader. Applied finite bound kE(N+k). Proved E(N+k)/N -> 0 by factorization and explicitly by eventual epsilon/(2k) density bound with N>=k. Limits hold for all sufficiently large N at each fixed k; no subsequence or joint limit. Symmetric disagreement set gives both directions. Normal output rules out noncanonical eventual-zero/maximal tails. English square edits and Thai power-of-two edits have exact all-cutoff upper bounds. Controls checked these counts through L=10000 and shifted factor for k=1..20. Positive-density erasure is outside hypotheses and fails; binary complementation shows density zero is not necessary. Distinguished permitted edit positions from actual changes. Thai caption wording corrected to powers of two; shared figure depicts square positions and says so. No insertion/deletion theorem is inferred and no fresh Lean result is claimed.

## Verification

Both local builds passed 128 pages and 3,896 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
