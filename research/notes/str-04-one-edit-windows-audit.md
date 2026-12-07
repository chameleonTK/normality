# STR-04 · one digit edit affects at most k windows · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-str-04-one-edit-windows.md) · [Thai](../../learning/_posts/th/2026-12-07-str-04-one-edit-windows.md).

## Mathematical and editorial self-audit

Read T41/T42, LEAN-03-edit-windows and the finite injection in EditBounds.lean without rerunning Lean. The exact one-based clipped interval is [max(1,j-k+1),min(N,j)], cardinality max(0,right-left+1), at most k. Affected windows read edits through N+k-1; E(N+k) is a safe larger cutoff. The map from an affected start to its first edit and offset is injective because i=j-r. No finite-total-edits or density assumption is needed. At unaffected starts occurrence indicators agree; triangle inequality gives count difference <= affected starts. Explicitly separated potential window changes from changes to a particular word. Empty-word case has zero error. Exact interval and two-edit injection controls passed for N=1..8, k=1..6, including edits beyond the last start. English/Thai examples and checkpoints differ while lemma scope agrees. Szüsz–Volkmann §0.9 p.401 is cited only as application context; the finite lemma is verified here, not attributed as a numbered source theorem.

## Verification

Both local builds passed 126 pages and 3,836 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
