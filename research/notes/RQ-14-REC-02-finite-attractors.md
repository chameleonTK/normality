# RQ-14 REC-02, REC-04 and REC-05 — Finite attractors and dense radix orbits

**Date and scope.** 3 December 2026. REC-02 reconstructs the rationality implication for an orbit approaching a finite set, and REC-04 applies it conditionally to the BBP recurrence. REC-05 records the word-occurrence consequence of a dense orbit. See Bailey–Crandall (R30), Definition 2.5 and Theorems 2.10 and 3.1, and Lagarias (R56), Theorem 3.3. The relevant statements and proofs were checked in the local PDFs. [Bibliography](../../library/REFERENCES.md)

## Finite-set approach and exact autonomous tails

Fix an integer $b\ge2$ and write $T(y)=by\bmod 1$ on $\mathbb T=\mathbb R/\mathbb Z$ with its circle metric. Suppose there is one finite set $F$ such that for every $\varepsilon>0$, all sufficiently late orbit points have distance less than $\varepsilon$ to some element of $F$. A witness may contain unused points. Under this hypothesis, the autonomous orbit eventually lies exactly in $F$ and its initial point has a rational representative.

Choose $\delta>0$ so that distinct points of $F\cup T(F)$ are at least $\delta$ apart, choosing any positive $\delta$ if there are fewer than two points. Choose
$$
\varepsilon=\min\!\left(\frac{\delta}{b+1},\frac1{2b}\right).
$$
From a sufficiently late index onward, choose $w_n\in F$ at distance less than $\varepsilon$ from $T^n x$. If a circle difference has a real representative of least magnitude $d$ and $bd\le1/2$, multiplication by $b$ takes the circle distance to exactly $bd$. The centered representative is obtained by subtracting the nearest integer, which preserves the circle point. For every chosen index, the successor is within $b\varepsilon$ of $T(w_n)$ and within $\varepsilon$ of $w_{n+1}$. Thus $d(T(w_n),w_{n+1})<(b+1)\varepsilon\le\delta$. Since both points lie in the separated set, $T(w_n)=w_{n+1}$.

Consequently the errors $e_n=d(T^n x,w_n)$ satisfy $e_{n+1}=be_n$ throughout the same tail. For any index with $e_n>0$, some $b^ke_n$ exceeds $\varepsilon$, contradicting the bound on all later errors. Hence all those errors vanish. A point of the finite tail repeats, so a tail point is periodic and has a rational representative by REC-01. If $b^m x\equiv q\pmod1$ for that tail point and $q$ rational, then for any real representative $a$ of $x$ there is an integer $j$ with $b^m a=q+j$. It follows that $a$ is rational. This step uses division in $\mathbb R$ after introducing $j$, so it requires no injectivity of multiplication on the circle.

## Forced orbits and the conditional BBP conclusion

Given a forcing sequence tending to zero, T26 makes the distance between the forced orbit and the autonomous orbit of its encoded point tend to zero. A triangle inequality with two half-tolerances transfers the finite-set approach hypothesis. The exact-tail result then applies to the autonomous orbit. For the BBP recurrence, the encoded point is $\pi\bmod1$. Mathlib's proof of irrationality of $\pi$ excludes a rational representative, so the recurrence cannot approach a finite set.

The conditional theorem receives as a premise the disjunction that the BBP recurrence approaches a finite set or equidistributes. Excluding the first disjunct gives equidistribution of the recurrence. The established vanishing-tail transfer and Wall's circle characterization then give base-16 normality of $\pi$. The premise remains unresolved. The formalized finite-attractor theorem gives the rationality implication under the fixed-set metric hypothesis. It does not include Lagarias's full equivalence with a finite set of subsequential limits.

## Dense orbits and word occurrence

The interval for a word of length $k$ is $[a/b^k,(a+1)/b^k)$ for its word value $a$. Its open interior is nonempty because $b^k>0$. The quotient to the circle is open, so the image of this interior is a nonempty open set hit at some orbit index $n$. Both the chosen interior point and the canonical fractional part of $b^n x$ belong to $[0,1)$, where their common circle class determines a unique real representative. Thus the fractional part lies in the word interval, and the exact interval/word equivalence yields an occurrence at $n$.

## Audit and controls

- In base two, $0$ remains fixed, $1/2$ enters the fixed point after one step, and $1/3$ lies on a two-cycle. The second example checks the need to pull rationality back without assuming injectivity. The third also checks the local restriction on expansion since doubling the circle point represented by $1/3$ leaves its distance to $0$ equal to $1/3$.
- Sparse-zero irrational examples can fail simple normality while avoiding all finite attractors. A general dichotomy for arbitrary vanishing forcings therefore cannot follow from decay alone. Take a sparse irrational encoded point, put its entire series contribution in the first forcing term, and set all subsequent terms to zero.
- Champernowne and a Stoneham number in its normal base have dense orbits from their independently proved frequencies. Conversely, one can enumerate every finite word in increasing length and precede the $j$-th word by $2^{j^2}$ zeros. Every word occurs, so the radix orbit meets every open arc containing the interior of a cylinder. Along the ends of the zero runs the nonzero-digit frequency tends to zero, which rules out normality. The dense-orbit lemma supplies occurrence and gives no limiting frequencies.
- The separate proof-scope review checked the fixed witness, separation of the union with its image, the half-period chart, and the rational preimage argument. The review is independent of Lean's kernel check.

[Finite-attractor and BBP Lean module](../../lean/Normality/FiniteAttractors.lean) · [Dense-orbit Lean theorem](../../lean/Normality/CircleIntervals.lean) · [Root build](../checks/RQ-14-REC-02-root-build.txt) · [Axiom audit](../checks/RQ-14-REC-02-axioms.txt)
