# PRO-04 · Variance and Chebyshev’s inequality · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-04-variance-chebyshev.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-04-variance-chebyshev.md).

## Sources and mathematical review

**Source-checked.** Hoeffding (1963), §1, printed p. 13/PDF p. 2, equations (1.1)–(1.5), read visually from the local image scan. Equation (1.5) is Chebyshev's inequality for the centered sample mean. The general finite-second-moment formulation and its elementary proof are **verified here**.

Variance is defined before use. The proof uses nonnegativity of the squared error and compares it with t² times the event indicator. It applies at every positive threshold, including zero variance. For independent digit indicators, explicitly expanding the centered square cancels cross-term expectations and yields Np(1−p). The application holds for fixed base and digit, N≥1 and positive tolerance. Overlapping indicators are excluded from the independent variance calculation.

Enumerated digit-count distributions in bases 2–4 at N=1–6. Checked the exact variance formula and 72 probability/threshold bounds with rational arithmetic. Binary checkpoint yields 1/16 and ternary checkpoint yields 1/18.

## Editorial review

English starts with two coin tosses and their four counts. Thai independently starts with one ternary draw and three scores. Both introduce the squared-error calculation before abstract variance, derive the same inequality and apply it to a count. One central subject per article with solved distinct checkpoints. Each-size probability bounds retain their quantifier scope.

## Verification

Both local builds passed 60 pages and 1,750 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
