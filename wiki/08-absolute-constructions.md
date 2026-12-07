# 08 · Absolutely normal constructions

[Home](../README.md) · [Wiki guide](README.md) · [Discrepancy](09-fourier.md)

**Established results; construction outline.**

Borel guarantees existence, but does not give an algorithm for a specific absolutely normal point. Sierpiński (1917) gave an explicit specification; Turing's early work and later constructive treatments address effectiveness. A computable real is one for which rational approximations with certified error $2^{-n}$ can be generated algorithmically.

A nested-interval method imposes constraints for successively more bases and words. Each stage must retain an admissible interval, and the construction must enforce all sufficiently large prefix lengths, not merely an isolated good prefix. Its unique limit can then be shown absolutely normal. This is an outline, not a proof that an arbitrary greedy choice works.

| Result | Contribution |
|---|---|
| Becher–Figueira (2002) | Computable absolutely normal construction; historical reference to verify in full |
| Becher–Heiber–Slaman (2013) | Polynomial-time computation; R15, Theorem 4.3 gives separate mathematical-operation and elementary-operation bounds |
| Lutz–Mayordomo (2021) | First $n$ binary digits generated online in total time $n\,\mathrm{polylog}(n)$ in the log-cost RAM model; R26, Theorem 5.5, p. 17 |
| Aistleitner–Becher–Scheerer–Slaman (2017) | One absolutely normal $x$ with full interval discrepancy at most $3433b/\sqrt N$ for every $b\ge2$ and all $N\ge N_0(b)$; R16, Theorem 1 |
| Becher–Yuhjtman (2019) | Simultaneously absolutely normal and continued-fraction normal |

The full R26 author version has been read locally, replacing its earlier reading-lead status. Its running-time model and the R16 discrepancy bound concern different constructions; no single algorithm with both properties is asserted. T15 and T16 retain outstanding formalization steps. [T25](../research/notes/T25-source-map.md) verifies existence of a jointly normal number. The [source audit](../research/notes/RQ-00-literature-audit.md) records the exact statements and access levels; no claim about the current best complexity is made.

Absolutely normal Liouville numbers also exist, including computable examples (T22; R17). Thus absolute normality imposes no finite upper bound on the irrationality exponent. None of these existence/construction results guarantees normality for an independently specified number.

Sources: [R02, R13, R15–R17, R20, R24, R26](../library/REFERENCES.md).
