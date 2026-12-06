# Proof/source record — FND-10 simple normality in one base

- **Date/status:** 6 December 2026; established definition **source-checked**, periodic examples and finite-evidence controls **verified here**. No new theorem, metric proof or pointwise constant claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-10-simple-normality.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-10-simple-normality.md), independently authored in separate recorded sessions. FND-07 prerequisite complete.
- **Definition:** fix integer base $b\ge2$ and a specified digit stream. For every digit $a\in\{0,\ldots,b-1\}$ require $D_a(N)/N\to1/b$ as positive integer $N\to\infty$. Each limit controls every sufficiently long prefix. For a real number, use its canonical fractional expansion with zero tail at terminating ambiguities. The statement concerns one fixed base and single digits only.

## Primary sources read

1. **Émile Borel (1909), “Les probabilités dénombrables et leurs applications arithmétiques,” §11, printed p. 260 / PDF p. 14**, R04. [Existing complete local scan](../../library/Borel%20%281909%29.pdf) · [DOI](https://doi.org/10.1007/BF03019651). The 25-page file opens; relevant p. 14 was extracted, rendered and visually read on 6 December 2026. It defines decimal frequency and simple normality through the ten limiting shares $1/10$. The nearby probability-one assertion is not proved, imported or applied pointwise in this task. Access for this task came from the already supplied local scan; no fresh publisher download was needed.
2. **Ivan Niven & H. S. Zuckerman (1951), “On the definition of normal numbers,” §1, printed p. 103 / PDF p. 2**, R48. [Existing full local scan](../../library/ON%20THE%20DEFINITION%20OF%20NORMAL%20NUMBERS.pdf) · [DOI](https://doi.org/10.2140/pjm.1951.1.103). The opening defines simple normality in a specified scale $r$ by limiting digit counts $1/r$. Relevant full-text passage read; no later alignment theorem is transferred.

Bugeaud Definition 4.1 and local wiki/RQ-01 conventions were consulted for consistent notation. No new reference, download or unresolved access gap. These are definitions and explicit streams, not an external report of normality of a prescribed constant.

## All-prefix examples

**English positive control:** in binary `0101…`, even cutoff $N=2m$ gives $m$ of each digit; odd cutoff $N=2m+1$ gives $m+1$ zeros and $m$ ones. For both digits, $|D_a(N)/N-1/2|\le1/(2N)$. Thus all required limits hold despite predictability of the sequence.

**Thai positive control:** in ternary `012012…`, write $N=3m+r$, $r=0,1,2$. Counts are respectively $(m,m,m)$, $(m+1,m,m)$ and $(m+1,m+1,m)$. Their differences from $N/3$ have magnitude at most $2/3$. Dividing by $N$ proves simple normality with bound $2/(3N)$ at every cutoff.

**Wrong-frequency controls:** binary `001001…` has limiting one frequency $1/3$ and zero frequency $2/3$, so occurrence of both digits and existence of both limits do not suffice. Ternary `00120012…` has zero proportion exactly $1/2$ at every cutoff $4m$; an arbitrarily large subsequence persistently separated from $1/3$ disproves its convergence to the required share. This negative use of a subsequence is legitimate; no positive limit is inferred from selected cutoffs. The all-zero stream fails in every base $b\ge2$.

**Finite-evidence control:** any observed finite balanced prefix can be followed by zeros forever, giving limiting zero frequency one. Finite counts alone cannot certify the required infinite property.

## Checkpoints and exact controls

- English `0011` repeated: for $N=4m+r$, each digit count is $2m+t$ with $0\le t\le r\le3$. Difference from $N/2$ has magnitude at most three, so relative error tends to zero. `0001` repeated has limiting shares $3/4$ and $1/4$ instead: at an arbitrary cutoff its errors from these shares have magnitude at most $3/4$.
- Thai `001122` repeated: at $N=6m+r$, each digit count is $2m+t$ with $0\le t\le r\le5$. Difference from $N/3$ has magnitude at most five, so all three relative errors tend to zero. Bounds are sufficient, not asserted optimal.
- Exact Fraction controls passed for all positive cutoffs through 20,000 for both worked examples, both checkpoints and the binary wrong-frequency example; 1,000 arbitrary ternary complete-period failure cutoffs also passed.
- Sparse-zero irrational controls would have limiting zero share one under their proved zero-density hypotheses and would fail, but no irrationality or normality theorem is needed here. Champernowne/Stoneham simple-digit claims would require their separate established theorems; no finite data or general metric result is used to certify them here.

## Review and artifacts

- [x] Every digit, existing limits and exact target $1/b$ required; base fixed.
- [x] Positive example bounds cover all prefix lengths and all allowed digits.
- [x] Wrong-frequency/absent-digit/finite-prefix controls distinguish the hypotheses.
- [x] Stream predictability is not excluded by the definition.
- [x] Real-digit convention specified; full-word normality remains the next topic.
- Separate findings: [continuation review](LEARN-foundations-next-review.md), a language-model review aid rather than expert scrutiny or formal verification.

Draft date/math/XML checks and identical bilingual SVG checks passed. The shared `simple-normality` illustration/pose was rasterized and visually inspected at 1280×640. The finite sample does not certify the displayed limiting frequencies; captions point to the proof. Browser/mobile/MathJax visual acceptance remains unverified under the prior isolated-host limitation. Final required root/subpath build, link and lab results are recorded in the [learning log](../../learning/LOGS.md) after the pair passes its gate. No research/Lean proof status changed.
