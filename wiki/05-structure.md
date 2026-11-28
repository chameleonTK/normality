# 05 · Structural properties

[Home](../README.md) · [Examples](02-examples.md)

**Established.**

## Base dependence

Integer bases r and s are multiplicatively dependent if $r^m=s^n$ for some positive integers m,n. Maxfield's theorem: their normal sets coincide. In particular $\mathcal N_b=\mathcal N_{b^k}$. Binary normality implies hexadecimal normality, not decimal normality.

For multiplicatively independent bases, Schmidt proved existence of numbers normal to one but not the other. Becher–Slaman showed that any set of integer bases closed under multiplicative dependence is realizable as the set of bases in which a real is normal; the constructions can arrange failure of simple normality elsewhere. Do not infer transfer from infinitely many bases to all bases.

## Rational affine transformations

If x is normal in base b, so is ax+c for nonzero rational a and rational c (Wall). This is stronger than finite prefix invariance. A proof for integer multiplication follows immediately from Weyl's criterion by replacing h by ha; rational translation and division require additional arguments. Consult R02 before claiming the full theorem as proved here.

## Sparse modification (derived proof)

Suppose two expansions differ at M(N) positions in the first N digits, with M(N)=o(N). A length-k word count up to N starting positions changes by at most $kM(N+k-1)$. Divide by N; for every fixed k this goes to zero. Thus base-b normality is preserved by zero-density substitutions. Insertions/deletions require a separate indexing argument, not the identical inequality.

## Non-closure

Normal numbers do not form a field: x and 1−x can both be absolutely normal while their sum 1 is not. Indeed every real t can be expressed as the sum of two absolutely normal numbers because the intersection of the measure-one sets $\mathcal N$ and $t-\mathcal N$ has full measure locally. This is an existence argument, not a construction of particular constants.

Sources: [R02, R03, R09, R10](../library/REFERENCES.md).
