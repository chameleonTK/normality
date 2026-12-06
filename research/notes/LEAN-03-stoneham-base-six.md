# T14 · Base-six nonnormality of the Stoneham number α₂,₃

- **Statement.** The real \(\displaystyle\alpha_{2,3}=\sum_{i\ge1}3^{-i}2^{-3^i}\) fails simple normality in base 6. It therefore fails base-six normality.
- **Source.** Bailey and Borwein (2012), *Nonnormality of Stoneham constants*, [DOI](https://doi.org/10.1007/s11139-012-9417-3), Corollary 1 and Example 1 on p. 11 of the [full local draft](../../library/Bailey%20and%20Borwein%20-%20Stoneham%20%282012%29.pdf), R12. The digit-run construction follows the local [RQ-01 reconstruction](RQ-01-Stoneham.md). The checked proof uses a rational run length and a two-cutoff single-digit argument.
- **Conventions.** Base 6 is fixed. The series is indexed from zero in Lean, so its term at index \(i\) is the term at \(i+1\) in the displayed series. Digit positions are zero-based.

## Scaled tail and zero run

For \(n\ge0\), set \(j=n+2\), \(M=3^j\) and \(L=3^n\), so \(M=9L\). The series converges by comparison with \(\sum_{i\ge1}3^{-i}\). Multiply its first \(j\) terms by \(6^M\). Each denominator \(3^i2^{3^i}\), \(1\le i\le j\), divides \(6^M\) because \(i\le M\) and \(3^i\le M\). The scaled finite sum is an integer.

Write \(T_j\) for the unscaled tail. Its denominators have \(3^i\ge 3M\) in the exponent of 2. A geometric majorant bounds \(T_j\) by \(2^{-3M}/2\), since the remaining sum of \(3^{-i}\) is at most \(1/2\). Therefore
\[
0\le 6^M T_j \le \frac12(3/4)^M < 6^{-L}.
\]
For the strict bound, use the exact inequality \((3/4)^9<1/6\) and \(L>0\). In particular, the scaled tail is below 1. Adding the scaled finite sum leaves the fractional part equal to \(6^M T_j\). For every \(0\le i<L\), multiplying this fractional part by \(6^{i+1}\) still gives a value below 1, so the canonical digit at \(M+i\) is zero. [Lean module](../../lean/Normality/StonehamBaseSix.lean)

## Two cutoffs and one digit

Let \(C(A)\) count digit zero among the first \(A\) canonical digits and write \(F(A)=C(A)/A\) for \(A>0\). The run gives \(C(10L)-C(9L)=L\), hence
\[
10F(10L)-9F(9L)=1.
\]
Both cutoff sequences tend to infinity. If \(F(A)\to1/6\), the left side tends to \(1/6\), contradicting the exact identity. The count uses a single digit, so there is no window crossing correction. The two subsequences suffice to contradict the full simple-normality limit.

## Scope and controls

The smallest run in the construction has \(j=2\), \(M=9\) and \(L=1\). The end of each count interval is excluded, so the counted positions are exactly \(M,\ldots,M+L-1\). The strict bound excludes an endpoint carry. The argument works with any fixed positive proportion of zero digits over these intervals and would fail if the widths were \(o(M)\). The result is the specific base-six obstruction in T14. T13 concerns normality in the coprime construction base and uses a different argument.

### Self-audit

- The series comparison uses nonnegative summands and a convergent geometric series. The scaled comparison uses an exact rational inequality and applies for every (nge0).
- The zero-run argument uses strict inequalities at the next integer and at the cylinder boundary. The two-cutoff calculation counts each run position once.
- Exact rational checks for (n=0,1,2,3) confirmed integrality of the scaled truncation and a strict bound below the cylinder endpoint.
- A separate AI reviewer was requested but could not run due to the workspace credit limit. This is a self-audit of scope and arithmetic.

## Verification · 6 December 2026

The pinned Lean 4.35.0 toolchain (commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc) and Mathlib v4.35.0 (revision 56a005855ea17e0b0958f73ec801ae140b0a1679) completed the targeted module build in 9,059 jobs and the integrated root build in 9,102 jobs. All five public theorems depend only on propext, Classical.choice and Quot.sound. [Module build](../checks/T14-modules-build.txt) · [Root build](../checks/T14-root-build.txt) · [Axiom script](../checks/T14-axioms.lean) · [Axiom output](../checks/T14-axioms.txt).
