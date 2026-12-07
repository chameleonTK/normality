# STR-08 · sparse insertions require a separate theorem · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-str-08-sparse-insertions.md) · [Thai](../../learning/_posts/th/2026-12-07-str-08-sparse-insertions.md).

## Mathematical and editorial self-audit

Read Aistleitner (2011), Theorem 2 and Remark 2 author PDF p.3 and proof pp.5–6. Reconstructed with word counts instead of claiming the source Fourier proof was copied. One valid digit is inserted after each ORIGINAL cut j in a density-zero set; u(i)=i+s(i-1). For every output cutoff N, M retained digits and I inserted digits satisfy N=M+I, I<=s(M), and M->infinity, M/N->1. At most B<=(k-1)s(M+k) original windows cross a cut; matched-start indicators differ by at most B, with I unmatched starts. Count error <=I+B; denominator correction yields frequency error <=(2I+B)/N. Fixed-k shifted density vanishes. k=1, partial prefixes ending after insertions and windows beyond the cutoff included. Uniform block bound K changes I to <=K s(M); no unbounded-length extension inferred. English power-of-two-cut zero-block counterexample and Thai square-cut variant have dominant newest block, so zero frequency approaches one along block endpoints. Exact finite controls passed for 128 binary inputs, four cut sets,k=1..3 and valid prefixes. Self-audit, no new formal verification.

## Verification

Both local builds passed 134 pages and 4,078 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
