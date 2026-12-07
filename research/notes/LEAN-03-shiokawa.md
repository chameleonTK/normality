# LEAN-03 · Shiokawa’s counting-envelope example (T34)

**Source:** I. Shiokawa, “A Remark on a Theorem of Copeland–Erdős” (1974),
R39, p. 273 and the construction on pp. 274–275. The printed theorem has
integer base \(b\ge2\), a fixed exponent \(0<\theta<1\), and an inclusive
cutoff \(a_i\le x\). [Local full text](../../library/Shiokawa%20%281974%29.pdf)

## Statement and construction

The [Lean proof](../../lean/Normality/Shiokawa.lean) treats real cutoffs
\(x\), including endpoints. It uses the existing strict-integer count at
\(\lfloor x\rfloor+1\), which counts the same integers as the inclusive
real cutoff when \(x\ge0\). The concatenation is interpreted as a real
with its canonical expansion. The argument also proves the failure of
symbolic normality before applying the digit representation lemma.

Choose \(b^\theta<C<b^2\) and \(\theta<\eta<1\). Set
\(B_j=\lfloor C(b^j)^\theta\rfloor\). For each sufficiently large band
\([b^j,b^{j+1})\), select the first \(B_j-B_{j-1}\) integers. This direct
construction proves the same conclusion as R39, whose proof uses a
count of words biased towards one digit.

The [budget proof](../../lean/Normality/ConcatenationBandCounts.lean)
shows that the budgets are monotone and unbounded. Eventually the entire
current budget is less than \(b^{\lfloor\eta j\rfloor}\), so each band’s
width is strictly less than this quantity. The [enumeration proof](../../lean/Normality/ConcatenationBandEnumeration.lean)
locates the selected band of every term by cumulative width, skipping
empty bands. It proves the exact truncated integer count within the band.

Write \(A(x)\) for the selected count. The previous and current cumulative
counts differ from \(B_{j-1}\) and \(B_j\) by a fixed initial offset.
Before the selected interval ends, \(x\le b^j+C(b^j)^\theta\).
The ratio of the right side to \(b^j\) tends to one, and the previous
cumulative count divided by \((b^j)^\theta\) tends to \(C/b^\theta>1\).
After that interval, the count is the current cumulative count, whose
ratio to \((b^j)^\theta\) tends to \(C>b^\theta\). This gives
\(x^\theta<A(x)\) throughout every sufficiently large band. In both parts
of the band, \(A(x)\le B_j<b^2(b^j)^\theta\le b^2x^\theta\).

Every selected numeral in a band has the form \(b^j+r\) with
\(r<b^{\lfloor\eta j\rfloor}\). It has a leading one followed by at
least \(j-\lfloor\eta j\rfloor\) zeros before the possible suffix. These
zeros occupy at least \((1-\eta)/2\) of every selected numeral. Along
whole-numeral cutoffs the proportion of boundaries tends to zero, since
numeral lengths increase without bound. Fix a length \(k\) for which
\(b^{-k}<(1-\eta)/4\). The all-zero word then occurs too often at such
cutoffs. Normality would force its frequency to converge to \(b^{-k}\)
there as well. Zeros occur arbitrarily far out and the real encoding
therefore has the same canonical digit stream.

## Review and acceptance

A separate AI-assisted scope review checked the inclusive source endpoint,
band indices, the zero-run share, canonical digits and the fixed-word
limit. The pinned focused build passed with 9,063 jobs. The enumeration review also
checked 234 finite endpoint cases across bases 2, 3 and 10. The [integrated root build and public axiom checks](LEAN-03-batch-verification.md)
passed on 7 December 2026.
