# 08 · Absolutely normal constructions

[Home](../README.md) · [Discrepancy](09-fourier.md)

**Established results; construction outline.**

Borel guarantees existence, but does not give an algorithm for a specific absolutely normal point. Sierpiński (1917) gave an explicit specification; Turing's early work and later constructive treatments address effectiveness. A computable real is one for which rational approximations with certified error $2^{-n}$ can be generated algorithmically.

A nested-interval method imposes constraints for successively more bases and words. Each stage must retain an admissible interval, and the construction must enforce all sufficiently large prefix lengths, not merely an isolated good prefix. Its unique limit can then be shown absolutely normal. This is an outline, not a proof that an arbitrary greedy choice works.

| Result | Contribution |
|---|---|
| Becher–Figueira (2002) | Computable absolutely normal construction; historical reference to verify in full |
| Becher–Heiber–Slaman (2013) | First N binary digits computable in polynomial time, just above quadratic |
| Aistleitner–Becher–Scheerer–Slaman (2017) | Absolutely normal x with discrepancy $O_b(N^{-1/2})$ in every integer base |
| Becher–Yuhjtman (2019) | Simultaneously absolutely normal and continued-fraction normal |

A later paper, *Computing absolutely normal numbers in nearly linear time*, should be read before making claims about current best complexity; see R26. None of these existence/construction results guarantees normality for an independently specified number.

Sources: [R02, R13, R16, R20, R24, R26](../library/REFERENCES.md).
