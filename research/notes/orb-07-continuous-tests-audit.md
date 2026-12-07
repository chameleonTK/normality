# ORB-07 · Weak convergence through continuous test functions · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-orb-07-continuous-tests.md) · [Thai](../../learning/_posts/th/2026-12-07-orb-07-continuous-tests.md).

## Sources and mathematical review

**Source-checked.** Bugeaud (2012), Theorem 1.2, pp. 1–2/PDF pp. 19–20, for the continuous 1-periodic formulation; consulted RQ-09 and its empirical-measure convention. **Verified here.** Uniform-target interval frequencies and continuous tests are connected by two independent approximation arguments.

Each empirical measure gives weight 1/N to each observation, including repeats. Weak convergence is defined using all fixed continuous real circle tests. The interval-to-test direction uses uniform continuity and finite step approximations at a fixed grid. The converse sandwiches a proper half-open arc with continuous periodic lower/upper ramps, taking δ smaller than the arc and complement scales. The disagreement is confined to two boundary neighborhoods of total length at most 4δ. The whole circle is treated separately by the constant one test. Limits hold for fixed functions or ramps before their approximation is refined.

The indicator transfer is restricted to the uniform measure target and explicitly flags atomic boundary issues for general targets. Exact rational checks verified ramp sandwiches including cuts at zero and one. Numerical trigonometric checks verified both checkpoint counterexamples showing one continuous test is insufficient.

## Editorial review

English begins with continuous height profiles and proves the step-grid direction first. Thai independently starts with scoring observations, explains empirical weights before weak convergence and proves the ramp direction first. Both retain one formulation question, introduce integral notation as a weighted average and include solved distinct checkpoints.

## Verification

Both local builds passed 90 pages and 2,719 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
