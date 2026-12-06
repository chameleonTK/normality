# LEAN-03 · Concatenation and exceptional term density

[T36 and source comparison](RQ-02-counting.md) · [Ledger](../THEOREM-LEDGER.md)

Fix a base \(b\ge2\) and a word \(w\) of positive length \(k\), and put \(q=b^{-k}\). For term \(i\), let \(\ell_i\) be its digit length and \(I_i\) the count of occurrences wholly within that term. For any tolerance \(\varepsilon>0\), an atypical term satisfies \(|I_i-q\ell_i|>\varepsilon\ell_i\). Let \(D_N=\sum_{i<N}\ell_i\), and let \(B_N\) be the number of atypical terms with \(i<N\).

The weighted aggregate satisfies
\[
\left|\sum_{i<N} I_i-qD_N\right|
\le \varepsilon D_N+
\sum_{\substack{i<N\\i\text{ atypical}}}\ell_i.
\]
Here \(I_i\) and \(q\ell_i\) both belong to \([0,\ell_i]\). Each complete term has at most \(k-1\) starts whose length-\(k\) window leaves that term. This includes starts immediately before the complete-term cutoff \(D_N\) whose windows continue into a later term. Thus the full count at \(D_N\) exceeds the internal sum by between \(0\) and \((k-1)N\). Once the normalized error terms tend to zero, the prefix interpolation theorem extends the complete-term limits to every cutoff, because \(D_{N+1}/D_N=1+\ell_N/D_N\) eventually. [Weighted count](../../lean/Normality/Concatenation.lean) · [Boundary starts and arbitrary cutoffs](../../lean/Normality/ConcatenationWindows.lean)

For increasing positive \(a_i\), the lengths \(\ell_i\) are positive, nondecreasing, and tend to infinity. The polynomial bound is \(a_i\le(i+1)^C\) for all sufficiently large \(i\). Round the exponent up to a positive integer \(p\). At \(j=\lfloor N/2\rfloor\), strict increase gives \(a_j\ge j+1\). For \(N\ge2\), \(N+1\le (j+1)^2\), so
\[
a_N\le (N+1)^p\le a_j^{2p}<b^{2p\ell_j}.
\]
Consequently \(\ell_N\le 2p\ell_j\) eventually. Since at least half the first \(N\) terms have length at least \(\ell_j\), \(D_N\ge N\ell_j/2\). This gives \(N/D_N\le 2/\ell_j\to0\) and \(\ell_N/D_N\le4p/N\to0\). The exceptional digit mass divided by \(D_N\) is at most \(4pB_N/N\). The hypothesis \(B_N/N\to0\) supplies the remaining error bound. The half-length comparison establishes the needed ratios directly. [Growth proof](../../lean/Normality/ConcatenationGrowth.lean)

The numerical words use the reverse of Mathlib’s least-significant-first digit list. The concatenation chooses the first positive-length term whose end cutoff exceeds the digit position, then indexes that term at the offset from its starting cutoff. The finite-word count agrees with the internal count of this stream term by term. All term indices are zero-based, and the choice of base, word and tolerance precedes the limit in \(N\).

## Self-audit

- Positive numeral lengths give strictly increasing, unbounded cutoffs. Eventual comparisons suffice, so the polynomial bound need not apply to the first terms.
- A term shorter than \(k\) has no internal occurrences. It has at most \(k-1\) digit positions, so the same boundary estimate still applies even if a window crosses several joins.
- The fixed-power example \(a_i=b^i\) has too many atypical terms and fails the polynomial hypothesis. A biased polynomial-growth sequence can fail the exceptional-density hypothesis. The theorem uses a separate estimate for every fixed word and tolerance.
- The theorem formalizes the RQ-02 criterion derived from the Copeland–Erdős and Pollack–Vandehey mechanisms. Applying it to their constructions requires a separate arithmetic estimate of atypical numerals.

## Verification · 6 December 2026

The three targeted modules built in 9,054 jobs. The integrated root build passed 9,097 jobs on Lean 4.35.0 / Mathlib v4.35.0 at revision 56a005855ea17e0b0958f73ec801ae140b0a1679. All thirteen public theorem checks list only propext, Classical.choice, and Quot.sound. [Module build](../checks/T36-modules-build.txt) · [Root build](../checks/T36-root-build.txt) · [Axiom script](../checks/T36-axioms.lean) · [Axiom output](../checks/T36-axioms.txt).

A separate AI reviewer checked short terms, cutoff-crossing windows, the limits and the statement scope. The checked half-length comparison gives the ratios directly. The logarithmic orders in the text reconstruction remain a separate derivation. T36 establishes symbolic normality, and the arithmetic concentration needed for T11/T10 is independent. The review was AI-assisted.
