# LEAN-03 · Copeland–Erdős and Champernowne (T11, T10)

[Ledger](../THEOREM-LEDGER.md) · [Local classical reconstruction](RQ-01-proof-reconstructions.md#6-copeland-e%C5%93rds-theorem) · [T36](LEAN-03-concatenation.md)

Fix an integer base \(b\ge2\), a word \(w\) of length \(k>0\), and a tolerance \(\varepsilon>0\). Copeland and Erdős (1946), pp. 857–860 (R07), give the increasing-sequence density criterion and the power-saving exceptional count. Their treatment of general block length is an outline. The local proof uses Hoeffding's bound for independent bounded variables (R38, Theorem 2) and T36. Pollack–Vandehey (R25, Theorem 1.1 and Proposition 2.1, pp. 162–163) give the related concatenation and exceptional-preimage framework. The local library contains the primary scans. For Champernowne we use the consecutive-integer specialization, which agrees with the decimal construction of R06, Theorem III.

## Finite concentration

Put \(p=b^{-k}\). Under a uniform sample of all \(m\)-digit words, each complete sliding window has expected hit \(p\). For a single residue class of starting positions modulo \(k\), the selected coordinates are distinct across the windows. The corresponding word projections have a product law, so their hit indicators are independent. Hoeffding in Mathlib gives a two-sided estimate with denominator \(s/2\) for \(s\) indicators in that class. If the total discrepancy is at least \(\varepsilon m\), some class has discrepancy at least \(\varepsilon m/k\). Empty classes contribute zero. The union bound and \(s\le m\) give
\[
\#\left\{v:\left|I_w(v)-p(m+1-k)\right|\ge\varepsilon m\right\}
 \le 2k\,b^m\exp(-2\varepsilon^2m/k^2)
 \quad(m\ge k).
\]
The expectation uses \(m+1-k\), the number of starts wholly inside the word. No independence is used between residue classes. [Finite probability and count](../../lean/Normality/NumeralConcentration.lean)

## Ordinary numerals and selected indices

At fixed length the ordinary numerals inject into the words of that length. The map reverses Mathlib's least-significant-first digits and recovers the integer via the digit-list inverse. Counting words with leading zeroes can therefore only increase the bound. The reference count for T36 is \(pm\). Its difference from \(p(m+1-k)\) is at most \(k\); for all sufficiently large \(m\), an \(\varepsilon\)-atypical numeral for T36 is at least \(\varepsilon/2\)-atypical in the finite estimate.

The formal proof bounds each digit-length contribution by \(K r^m\), with \(r=b^\alpha>1\) and \(0<\alpha<1\). It chooses \(c=\min(2(\varepsilon/2)^2/k^2,\log(b)/2)>0\), so \(\alpha=1-c/\log b\) and \(r=b\exp(-c)\). The constant \(K\) absorbs short lengths. Summing the geometric bound to \(D=\ell_b(X)\) and using \(b^{D+1}\le b^2X\) gives a bound of the form \(C X^\alpha\) for exceptional integers strictly below \(X\).

At \(X=a_N\) the strictly increasing positive sequence has exactly \(N\) selected integers below \(X\), with indices starting at zero. The counting hypothesis implies \(a_N\le N^p\) eventually for every \(p>1\). Choosing \(1<p<1/\alpha\) bounds the selected exceptional fraction by \(C N^{p\alpha-1}\), which tends to zero. Taking \(p=2\) separately supplies the polynomial upper bound for T36. This step fixes the word and tolerance before choosing the exponents. The inclusive integer cutoff version follows by using an exponent \(t\) strictly between \(\theta\) and one and comparing \(X^\theta\) to \((X-1)^t\) eventually. [Selection reduction](../../lean/Normality/NumeralDensity.lean) · [Numeral count and theorem](../../lean/Normality/ClassicalConcatenation.lean)

## The real and the specialization

T36 supplies overlapping frequencies at every prefix. The real is the value of the digit stream under Mathlib's positional expansion. A normal stream has a zero in every suffix, so each suffix value is strictly below one. Scaling one place gives the leading digit plus the next suffix. This identifies the radix orbit with successive suffix values and proves that the canonical digits are exactly the concatenated digits. [Real bridge](../../lean/Normality/NormalStreamReal.lean)

For the sequence \(a_i=i+1\), the strict count below \(X\) is \(X-1\) for \(X\ge1\), and \(X^\theta/(X-1)\) has the needed eventual bound for \(0<\theta<1\). This proves normality in the construction base, including decimal Champernowne. Cross-base normality and a formal prime-counting corollary are outside these statements.

## Proof-scope review

A separate AI reviewer checked the disjoint-window independence, concentration center and constants, short lengths, cutoffs, growth exponents, and canonical-digit argument. A fixed power lower bound on the selected count would not support the choice of exponent for every tolerance. The all-powers hypothesis supplies that choice. RQ-15.03 remains the separate, source-dependent task of reproducing the Prove2Me proof. The proofs here are independent of that repository.

## Verification · 6 December 2026

The four targeted modules passed the 9,059-job module build. The integrated build passed 9,101 jobs on Lean 4.35.0 and Mathlib v4.35.0 at commit 56a005855ea17e0b0958f73ec801ae140b0a1679. All 11 public theorem checks list only propext, Classical.choice, and Quot.sound. A finite enumeration checked the concentration bound in 69 binary and ternary cases. [Module build](../checks/T11-T10-modules-build.txt) · [Root build](../checks/T11-T10-root-build.txt) · [Axiom script](../checks/T11-T10-axioms.lean) · [Axiom output](../checks/T11-T10-axioms.txt).
