# PRO-12 · Square-subsequence convergence and interpolation · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-12-square-interpolation.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-12-square-interpolation.md).

## Sources and mathematical review

**Source-checked.** Reused Hoeffding's Chebyshev equation (1.5), p. 13/PDF p. 2, Bugeaud Lemma C.1, pp. 234–235/PDF pp. 252–253, and read the schedule/interpolation arguments in RQ-01 §1 and RQ-06 §2.

**Verified here.** The probabilistic step fixes a positive tolerance before summing square-cutoff bounds, then takes a countable 1/m tolerance family. The deterministic transfer assumes 0≤A(N+1)−A(N)≤1 and fixed p in [0,1]. For j²≤N<(j+1)², the additional count and p times the additional length are both in [0,Δ], so the extra centered error has magnitude at most Δ. The resulting frequency bound is e_j+(2j+1)/j². It controls all prefixes and establishes the little-o conclusion.

Exact rational enumeration checked every admissible earlier count and added count through the first 11 square gaps at five probabilities including endpoints. English checkpoint yields (5j+1)/j² and Thai yields (4j+1)/j². The probability application is restricted to independent digit counts unless a separate variance estimate is supplied. This topic elaborates the interpolation mechanism used as a supporting step in PRO-06.

## Editorial review

English begins with positions 100, 114 and 121 and develops the square premise before the deterministic transfer. Thai begins with 100 and 120, proves the transfer before returning to probability. Both introduce the gap scale concretely, use a single central transfer question and give distinct solved rate checkpoints. PRO-13 remains open because FOU-07 is not yet a completed prerequisite. ORB-01 is the next ready row.

## Verification

Both local builds passed 76 pages and 2,267 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
