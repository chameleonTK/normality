# STR-01 · changing finitely many digits preserves normality · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-str-01-finite-digit-changes.md) · [Thai](../../learning/_posts/th/2026-12-07-str-01-finite-digit-changes.md).

## Mathematical and editorial self-audit

Read the local T50/RQ-15.06 count record and T08 edit-window proof. Rendered/read Szüsz–Volkmann (1994), §0.9 printed p. 401, local PDF p. 4; this source states a broader edit relation. Reconstructed only finite substitutions. Each edited coordinate affects at most k starts; union bound kM handles overlaps and initial truncation. Thus the count error is at most kM for every N, and the normalized difference tends to zero at fixed k. Symmetry proves both directions. Canonical-expansion tails are treated explicitly for normal inputs. Binary alternating control remains nonnormal. Exhaustive binary one-edit controls passed for lengths through six and k=1..4; the proof supplies the general bound. Thai uses independent motivation and checkpoint. This is an editorial/mathematical self-audit, with no new Lean build or research-ledger status change.

## Verification

Both local builds passed 120 pages and 3,662 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
