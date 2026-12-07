# BAS-03 · Normality in a base and its powers · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-bas-03-power-base-normality.md) · [Thai](../../learning/_posts/th/2026-12-07-bas-03-power-base-normality.md).

## Source and proof review

**Source-checked.** Schmidt (1960), Theorem 1(A) and its proof, pp. 661–662, for fixed/common-power equivalence. Maxfield (1953), p. 190, was checked directly. Its Corollary 2 gives descent from a power base and Theorem 3 is the all-powers simple-normality criterion. The previous R10 bibliography wording incorrectly identified Theorem 3 as the fixed-power equivalence; corrected that locator in REFERENCES.md and both article source entries.

**Verified here.** Forward transfer expands a grouped word of length ℓ into length L=mℓ, splits its m-spaced starts into ℓ phases modulo L, uses BAS-02 in each fixed phase and recombines their weights. Reverse transfer starts from the b^m orbit, computes the preimage of [u,v) under integer multiplication q as q disjoint half-open intervals of total length v−u, then recombines the m full-orbit residue classes. Every parameter is fixed before its limit, and the m=1 case is included.

Exact rational tests checked interval-preimage membership for q=1–11 and several target intervals, plus grouped-word phase counts for m,ℓ=1–7 and cutoffs 1–49. Binary/eight and ternary/nine checkpoints were recomputed.

## Editorial review

English begins with binary/eight and teaches forward transfer first. Thai independently begins with ternary/nine and teaches reverse transfer first. Both retain the aligned-start issue, introduce preimage pieces before recombination and focus on this one equivalence. No claim of a new formal build is made.

## Verification

Both local builds passed 104 pages and 3,171 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
