# RQ-14 · Irrationality exponent and radix approximations of π

[Bibliography](../../library/REFERENCES.md) · [Diophantine and zeta tasks](RQ-14-parallel-todos.md#dio-and-zet--diophantine-bounds-and-zeta-moments)

**Source.** The uploaded `irrationality-exponent-of-pi.pdf` is the 23-page OpenAI manuscript dated 24 September 2026, catalogued as R81. It is separate from Zeilberger–Zudilin's arXiv revision (R79). Theorem 1.1 of R81 claims that for every fixed $\nu>2$, there is a threshold $Q(\nu)$ such that $|\pi-p/q|\ge q^{-\nu}$ for every integer $p$ and every integer $q\ge Q(\nu)$, including unreduced fractions. It gives no explicit threshold.

**Review scope.** The manuscript uses a nonzero interpolation minor from Theorem 2.1, an arithmetic lower bound from Lemma 3.1, and an upper bound using the row translation and collision estimate in Lemmas 3.2–3.3. Proposition 3.4 gives the contradiction when the parameters chosen in §4 satisfy the comparison inequalities. The uniformity of the interpolation thresholds in the centers is important because the rational approximants are chosen after the other parameters. Section 5 uses spacing of consecutive integer multiples to obtain the Flint–Hills consequence. This source review identifies the proof dependencies and checks the downstream radix calculation. The interpolation and determinant proof has yet to be independently audited or formalized by this project.

## Conditional use in the normality project

Fix an integer base $b\ge2$ and $\varepsilon>0$. Assuming Theorem 1.1, set $q=b^n$ and $\nu=2+\varepsilon$. For a nearest integer $p$ to $b^n\pi$, multiplication by $b^n$ gives

$$
\|b^n\pi\|\ge b^{-(1+\varepsilon)n}
$$

for all sufficiently large $n$. Here $\|\cdot\|$ is distance to the nearest integer. If $L$ zero digits begin immediately after the first $n$ fractional digits, the radix truncation satisfies

$$
0<\pi-\frac{\lfloor b^n\pi\rfloor}{b^n}<b^{-(n+L)}.
$$

Combining the two bounds gives $L<(1+\varepsilon)n$ for all sufficiently large $n$. The same conclusion holds for runs of the digit $b-1$ by using $\lceil b^n\pi\rceil$ and the upper endpoint of the radix cell. This sharpens the prospective run-length bound in DIO-02. The deduction can be formalized conditionally, with the approximation inequality as a Lean hypothesis.

For DIO-03 and HOT, the missing input is a bound on how many orbit values lie near an endpoint over the first $N$ indices. The inequality above is a bound on the distance at each index. Its lower bound decays exponentially in the index. The spacing argument for consecutive integer multipliers in §5 does not provide the required frequency estimate for the sparse multipliers $b^n$.

For ZET-03, the first-moment remainder bound in R41, Theorem 2.1, has summands of order at most $\min(1,b^{(2+\varepsilon)h}/N)$ after inserting this conditional lower bound, with $0<h<\log_b N$ and fixed $b,\varepsilon$. Indeed the original denominator has a factor $\|b^h\pi\|$ and a factor of order $Nb^{-h}+1$. The resulting upper estimate still allows order $\log N$ from the upper part of that range. The needed error is $o(\log N)$. The higher-moment route or an additional estimate on visits near integers is still needed.
