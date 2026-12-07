# 05 · Structural properties

[Home](../README.md) · [Wiki guide](README.md) · [Examples](02-examples.md)

**Established.**

## Base dependence

Integer bases r and s are multiplicatively dependent if $r^m=s^n$ for some positive integers m,n. Maxfield's theorem: their normal sets coincide. In particular $\mathcal N_b=\mathcal N_{b^k}$. Binary normality implies hexadecimal normality, not decimal normality.

For multiplicatively independent bases, Schmidt proved existence of numbers normal to one but not the other. Becher–Slaman showed that any set of integer bases closed under multiplicative dependence is realizable as the set of bases in which a real is normal; the constructions can arrange failure of simple normality elsewhere. Do not infer transfer from infinitely many bases to all bases.

Long's theorem concerns powers within one dependence class: simple normality in an unbounded set of powers of $b$ is equivalent to $b$-normality. Every finite prescribed set admits a rational periodic counterexample. Both conclusions are Lean-verified as T35. They do not transfer normality between independent bases. [Proof and controls](../research/notes/LEAN-03-long-and-prefix-interpolation.md)

## Rational affine transformations

If x is normal in base b, so is ax+c for nonzero rational a and rational c (Wall). This is stronger than finite prefix invariance. A proof for integer multiplication follows immediately from Weyl's criterion by replacing h by ha; rational translation and division require additional arguments.

Lean verifies base-power equivalence (T05) and the rational-affine equivalence (T07), including negative multipliers and rational denominators. [Formal proofs](../research/notes/LEAN-03-normality-core.md#t05-and-t07--changes-of-base-and-rational-affine-maps)

## Sparse modification (derived proof)

Suppose two expansions differ at M(N) positions in the first N digits, with M(N)=o(N). A length-k word count up to N starting positions changes by at most $kM(N+k-1)$. Divide by N; for every fixed k this goes to zero. Thus base-b normality is preserved by zero-density substitutions. Insertions/deletions require a separate indexing argument, not the identical inequality.

The symbolic-stream proof is machine-checked in Lean with the safe cutoff $N+k$. See [LEAN-03](../research/notes/LEAN-03-edit-windows.md) for the fixed-word limit and the exact scope.

Finite substitution, deletion and prepending preserve symbolic normality. Deleting a prefix of length $d$ changes the count of a fixed word over the same number of starts by at most $d$. [T50 proof](../research/notes/LEAN-prefix-and-radix.md#rq-1506--substitution-deletion-and-prepending)

## Non-closure

Normal numbers do not form a field: x and 1−x can both be absolutely normal while their sum 1 is not. Indeed every real t can be expressed as the sum of two absolutely normal numbers because the intersection of the measure-one sets $\mathcal N$ and $t-\mathcal N$ has full measure locally. This is an existence argument, not a construction of particular constants.

Sources: [R02, R03, R09, R10, R48–R51, R68–R69](../library/REFERENCES.md). [T06](../research/notes/T06-source-map.md#7-december-2026--full-spectrum-theorem-verified) verifies that every union of common-power classes is realized as the exact set of normal bases of a real.
