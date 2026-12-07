# BAS-09 · which simple-normality power sets are possible · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-bas-09-simple-power-sets.md) · [Thai](../../learning/_posts/th/2026-12-07-bas-09-simple-power-sets.md).

## Mathematical and editorial self-audit

- Read the local published Becher–Bugeaud–Slaman (2016) PDF, Theorem 1, printed pp. 126–127. The theorem prescribes sets simultaneously for all primitive integer bases at least two. Each set is divisor-closed; any infinite set is all positive integers. Empty and finite divisor-closed sets are allowed.
- Reconstructed necessity: expand a base-a^q digit into q slots, sum the a^(q-1) extensions and interpolate fewer than q trailing digits. Exact slot-count controls passed for a = 2..5 and q = 1..4. Infinite implies unbounded, then BAS-07 and BAS-03 give all powers.
- Deep simultaneous sufficiency is explicitly source-checked, not reconstructed. Omitted the stronger dimension conclusion except as a labelled source result. No effectiveness or named-constant claim.
- Controls: {1,2,3} admissible; {1,6} misses divisors 2,3; {1,2,4,8,...} violates finite-or-all; lcm closure is not necessary. Thai uses a different base-three/nine prescription and divisor checkpoint.
- Clarified existence versus uniqueness in Thai. Corrected initial math delimiters after the generated-math gate failed; subsequent root/subpath builds passed. Both languages remain independent prose, with shared theorem scope and illustration.


## Verification

Both local builds passed 116 pages and 3,542 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
