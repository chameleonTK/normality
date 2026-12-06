# Proof/source record — FND-14 limsup and persistent upper bias

- **Date/status:** 6 December 2026; source use of upper limiting frequency **source-checked**, bounded-sequence definitions/properties and examples **verified here**. No hot-spot criterion or normality theorem invoked.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-14-limsup.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-14-limsup.md), independently authored in separate recorded sessions. Prerequisite FND-07 complete.
- **Scope:** bounded real sequences on positive integers; limsup as the limit of tail suprema. Finite spikes, recurring upper levels, existing full limits and persistent upper bias are distinguished. Abstract sequences are explicitly not asserted to be digit-frequency sequences.

## Source annotation

Read **Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_, Theorem 4.6, printed p. 83 / PDF p. 101**, and Definition 4.1 on printed p. 78, R02/R34: [existing full local PDF](../../library/Bugeaud%20%282012%29.pdf) · [public exact page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=101). The relevant local text was extracted/read on 6 December 2026. The theorem uses upper limiting word frequencies but **does not define limsup via tail suprema in that passage**. Both posts explicitly supply that definition and elementary reasoning themselves. They do not state/apply its hot-spot normality criterion or certify its proof.

Local RQ-08 upper/lower-frequency distinctions and T31 scope were consulted. No new reference/download, inaccessible needed source, external report, Lean import or proof-status change. Definition/properties use completeness of real numbers for the supremum/infimum of nonempty bounded sets, with the meanings explained in the text.

## Bounded-sequence derivation

For bounded $f(N)$, $S(M)=\sup\{f(N):N\ge M\}$ exists and is finite; every tail is nonempty. These suprema are nonincreasing and bounded below. Let $L=\inf_{M\ge1}S(M)$. For every $\varepsilon>0$, some $M_0$ has $S(M_0)<L+\varepsilon$; otherwise $L+\varepsilon$ would be a lower bound larger than the greatest lower bound $L$. All later $S(M)$ lie in $[L,L+\varepsilon)$, proving convergence to $L$.

For every tolerance, sufficiently late $f(N)$ are less than $L+\varepsilon$, since they are bounded by a suitable tail supremum. Every tail contains a value greater than $L-\varepsilon$; otherwise its supremum would be at most $L-\varepsilon<L$. These are the two asserted upper-limit descriptions. Finite initial modifications leave all sufficiently late tails identical, so preserve limsup.

If $f(N)\to p$, eventually all values lie between $p-\varepsilon$ and $p+\varepsilon$; tail suprema are trapped by those bounds, giving limsup $p$. Limsup alone need not imply a full limit, as the repeating abstract examples demonstrate.

For an actual bounded digit proportion, if $f_a(N)\ge p+\delta$ at arbitrarily large cutoffs for one fixed $\delta>0$, every tail supremum is at least $p+\delta$, so its limit is too. This excludes convergence to $p$. Finite spikes cannot supply the arbitrary-large-cutoff hypothesis.

## Examples and controls

- English abstract example: first term one, followed by $2/5,3/5$ alternating. Every tail after the first has supremum $3/5$; both values recur arbitrarily late, so no full limit.
- Thai abstract example: first term one, followed by $1/4,3/4$ alternating. Limsup $3/4$, no full limit. Neither is represented as an actual successive digit-count proportion.
- English genuine digit control: ones in periodic binary `001` satisfy $0\le1/3-\lfloor N/3\rfloor/N<1/N$, so the full limit and limsup equal $1/3$.
- Thai genuine digit control: zeros in alternating binary `01` satisfy error at most $1/(2N)$ from $1/2$, so full limit and limsup equal $1/2$.
- Checkpoints: first term one then repeating $1/5,4/5,1/2$ gives limsup $4/5$, no full limit; first term one then $1/3,2/3$ repeating gives limsup $2/3$, no full limit. Any finite initial modification leaves those results unchanged.
- Exact Fraction controls passed at 20,000 positive cutoffs per digit example, repeating-tail/checkpoint maxima and plot coordinates. General limsup conclusions rest on the infinite periodic rules and tail argument, not finite numerical maxima.
- Plot coordinates use baseline $y=240$ and scale 150 pixels per unit: values $1,2/5,3/5$ have coordinates $90,180,150$, with limsup line $y=150$. Labels/captions distinguish the abstract example from a digit-frequency construction.
- Rational/periodic controls are appropriate here. Sparse-zero, Champernowne and Stoneham streams would require their own actual frequency estimates; no pointwise/asymptotic claim follows from the abstract example or finite evidence.

## Review and artifacts

- [x] Bounded, nonempty tails and real supremum/infimum meanings explicit.
- [x] Tail monotonicity and convergence proved for every sufficiently late tail.
- [x] Finite maxima distinguished from limsup; near-upper values recur arbitrarily late.
- [x] Full limit implies limsup, with reverse failure correctly limited to a single-sequence claim.
- [x] Persistent-bias implication uses a fixed positive gap and arbitrarily large cutoffs.
- [x] Separate languages, checkpoints and source-attribution scope checked.
- Separate findings: [continuation review](LEARN-foundations-next-review.md), a review aid rather than expert scrutiny or formal verification.

Draft date/math/XML and identical bilingual SVG checks passed. The shared `limsup` illustration and distinct pose were rasterized/visually inspected at 1280×640. This is illustration-only QA; browser/mobile/MathJax visual acceptance remains unverified under the prior host limitation. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) when the pair passes its gate. No research theorem or Lean status changed.
