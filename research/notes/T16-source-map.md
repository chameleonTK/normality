# T16 · Quantitative interval discrepancy

R16 Theorem 1 on p. 2 gives one absolutely normal real \(x\) with
\(D_N((\{b^j x\})_{j\ge0})\le3433b/\sqrt N\) for all sufficiently
large \(N\) in each fixed integer base \(b\ge2\). The cutoff depends
on the base. The discrepancy ranges over all half-open intervals
\([a,d)\subseteq[0,1)\), with \(d=1\) allowed. The theorem also supplies
an exponential-operation algorithm, which is outside the ledger’s
discrepancy statement. [Local source](../../library/Aistleitner%20et%20al%20%282017%29.pdf)

[QuantitativeDiscrepancy.lean](../../lean/Normality/QuantitativeDiscrepancy.lean)
formalizes the signed count error over any contiguous time segment and
the two exact additivity laws, for adjacent time segments and for
adjacent spatial intervals. Counting is half-open in both variables.
For a fixed base, a square-root bound on the count error at every
sufficiently large prefix implies normality through the interval
criterion. This handles the normalization from count error to
discrepancy. The pinned focused build passed with 9,051 jobs.

The underlying lacunary probability estimates, selection of nested
binary intervals, and source’s all-prefix assembly remain open in
Lean. In particular, the constants \(2,2425,1005,1\) in the last
estimate in §4 must be obtained from the discrete construction and
estimates before concluding \(3433b\). T02 gives measure-one
normality and supplies no bound of this order.
