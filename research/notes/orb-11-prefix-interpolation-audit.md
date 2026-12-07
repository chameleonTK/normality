# ORB-11 · A finite prefix interpolation lemma · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-11-prefix-interpolation.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-11-prefix-interpolation.md).

## Sources and mathematical review

Read the local long/prefix interpolation proof record and RQ-06 §2; reused **source-checked** fixed-word counting conventions from Bugeaud. The finite unit-increment estimate and its consequences are **verified here**.

For a fixed count A with increments in [0,1] and fixed target p in [0,1], the additional count over Δ positions and the target pΔ both lie in [0,Δ]. Their difference is at most Δ, giving the finite endpoint-plus-relative-gap bound. For positive increasing cutoffs, e_j→0 and (M_{j+1}−M_j)/M_j→0 imply all-prefix convergence. The latter is exactly the successive-cutoff ratio tending to one. This is a sufficient condition, and the text does not declare it necessary for every count.

Exact rational enumeration checked the inequality for cutoffs M=1–14, gaps 1–11, all admissible earlier and added counts, and four target probabilities including endpoints. Both schedule checkpoints were recomputed: cubic cutoffs give 5/j+3/j²+1/j³; j²+j cutoffs give the additional gap term 2/j. The completed EXA-09 control explains why geometric gaps need further information.

## Editorial review

English motivates a short gap and gives a cubic checkpoint. Thai independently compares 10,000→10,050 with doubling and gives quadratic-plus-linear cutoffs. Both state a finite lemma before the asymptotic consequence, keep the target/count fixed and focus on the interpolation question.

## Verification

Both local builds passed 98 pages and 2,975 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
