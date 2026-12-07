# BAS-10 · primitive bases and absolute-normality coverage · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-bas-10-primitive-base-coverage.md) · [Thai](../../learning/_posts/th/2026-12-07-bas-10-primitive-base-coverage.md).

## Mathematical and editorial self-audit

- Consulted local RQ-14 parallel-todos BAS-02/BAS-05 and the base-coverage roadmap; those formal research obligations remain open. The learning ID BAS-10 is separate. Used Schmidt (1960), dependence definition and Theorem 1(A), printed pp. 661–662, already source-checked in this sequence, for normality transfer.
- Constructed the primitive root by dividing positive prime exponents by their gcd. Primitivity follows because a nontrivial perfect power would divide all normalized exponents. Uniqueness follows because gcd(h times a primitive exponent vector) = h.
- For a common-power equality, taking gcds of both exponent vectors gives equal scalar multipliers; normalization forces equal primitive roots. Conversely a shared root gives a common power.
- Deduced absolute normality iff normality in every primitive integer base by selecting an arbitrary fixed b and its fixed power decomposition. No joint limit, no uniform-in-base rate, and no named-constant normality claim.
- Exact controls passed for every base 2..10000 and all article checkpoints: 16/9/6/10/12/36/72/144/216/900. Primitive is not prime; 6 and 12 are different classes despite identical prime supports.
- English develops the base-16 coverage question; Thai begins with whether prime bases suffice and compares 36 with 12. Different checkpoints give roots 12 and 30. Shared SVG has distinct rows for classes 2,3,6,10.
- This is a text-level reconstruction only. No research ledger checkbox or Lean proof status was changed.


## Verification

Both local builds passed 118 pages and 3,602 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
