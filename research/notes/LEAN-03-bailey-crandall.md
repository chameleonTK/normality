# LEAN-03 · Bailey–Crandall exponent-gap criterion (T38)

**Status (7 December 2026):** the full theorem passed the pinned
[integrated build and declaration-level axiom audit](LEAN-03-batch-verification.md).

**Source:** Bailey and Crandall (2002), R11, Definition 4.1 p. 533 and
Theorem 4.8 pp. 535–536. Consulted [the local full text](../../library/Bailey%20and%20Crandall%20%282002%29.pdf).
The exact source statement and earlier derivation are in the
[RQ-04 reconstruction](RQ-04-series-criterion.md).

Fix coprime bases $b,c\ge2$. For strictly increasing nonnegative exponent
sequences $m,n$, write $d_j=m_j-m_{j-1}$. The theorem assumes eventual
nondecrease of $d_j c^{-\gamma n_j}$ for a fixed $\gamma>1/2$. Its
positive-index wrapper uses $\sum_{j\ge1}(b^{m_j}c^{n_j})^{-1}$.
Strict increase of $n$ suffices in the Lean argument. The source also
assumes its increments are nondecreasing.

1. [Modular cancellation](../../lean/Normality/StonehamCancellation.lean)
   fixes a nonzero frequency $h$ and positive $\varepsilon$. For all
   sufficiently large $s$, every $A$ coprime to $c$, and every
   length $J$, the incomplete progression modulo $c^s$ contributes at
   most $\varepsilon J+Kc^{\lfloor s/2\rfloor}$. Fixed-stride rows with
   a residue near zero cost at most $\varepsilon J$ in total. The
   remaining rows are controlled by the geometric sum bound.
2. [Exponent growth](../../lean/Normality/BaileyCrandallGrowth.lean) gives
   an eventual positive lower bound for the monotone gap ratio. It
   implies $c^{\lfloor n_j/2\rfloor}/d_j\to0$, so the second term of the
   modular bound is eventually at most $\varepsilon d_j$.
3. [Orbit transfer](../../lean/Normality/BaileyCrandallOrbit.lean) uses the
   past numerator modulo $c^{n_j}$, which is 1 modulo $c$, and bounds
   the omitted tail uniformly on range $[m_j,m_{j+1})$. For arbitrary
   prefix $N$, complete ranges and the final partial range contribute
   at most $B+2\varepsilon N$; the charges for preceding gaps telescope.
   The omitted tail has vanishing mean. Weyl’s criterion now applies.
4. [Assembly](../../lean/Normality/BaileyCrandall.lean) proves
   `isNormalReal_baileyCrandall` and
   `isNormalReal_baileyCrandall_from_zero`. The latter shifts both
   exponent sequences to match the source sum.

A separate AI-assisted proof review checked the fixed-frequency order,
strictly increasing exponents, both cutoff endpoints and index shift, and
the telescoping bound with arbitrarily varying gaps. It found no scope
issue. Expert validation has not been obtained. The statement is confined
to the construction base and this series family. The source’s quantitative
discrepancy estimate and $\pi$-specific cancellation are separate gates.
