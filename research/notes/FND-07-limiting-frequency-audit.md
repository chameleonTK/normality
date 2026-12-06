# Proof/source record — FND-07 limiting single-digit frequency

- **Date/status:** 6 December 2026; established definition **source-checked**, elementary all-prefix bounds and continuation controls **verified here**. No probability model, new theorem or normality claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-07-limiting-frequency.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-07-limiting-frequency.md), separately authored. Prerequisite FND-05 is complete. English studies alternating zeros; Thai studies ones in periodic `001`.
- **Definition:** fix integer $b\ge2$, an infinite stream, a digit $a$, and a candidate limit $\ell$. Put $D_a(N)=\#\{1\le j\le N:d_j=a\}$ and $f_a(N)=D_a(N)/N$ for integers $N\ge1$. Limiting frequency $\ell$ means: for every $\varepsilon>0$, some positive integer $N_0$ works for **every** integer $N\ge N_0$, giving $|f_a(N)-\ell|<\varepsilon$. No division at $N=0$; the threshold may depend on the fixed data and tolerance, not on each later $N$.

## Sources read

**Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_**, Definition 4.1, printed p. 78 / PDF p. 96, R02/R34: [existing local full PDF](../../library/Bugeaud%20%282012%29.pdf) · [exact public page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). Read the relevant full-text passage on 6 December 2026. It defines a digit's frequency as the count/prefix-length limit when it exists. Local file SHA-256 `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`. The periodic examples and bounds are derived here, not attributed to a printed theorem in that passage.

Also consulted Niven–Zuckerman (1951), §1, printed p. 103 / PDF p. 2, in the existing R48 local scan for historical count/prefix-length context, and the foundations wiki. No normality equivalence is imported. No new reference/download or access gap was needed.

## All-prefix derivations

In binary `010101…`, a prefix of even length $N=2m$ has $m$ zeros, giving $f_0(N)=1/2$. At odd length $N=2m+1$, it has $m+1$ zeros and $f_0(N)=1/2+1/(2N)$. Thus $|f_0(N)-1/2|\le1/(2N)$ at **every** positive cutoff. For any $\varepsilon>0$, choose an integer $N_0>1/(2\varepsilon)$; the strict limit requirement holds for all later $N$. No monotonicity assumption or inference from even cutoffs alone is used.

In binary `001001…`, write any positive $N=3m+r$ with $0\le r\le2$. Exactly $m$ ones occur, since the remaining one or two positions are zeros. Therefore $f_1(N)=1/3-r/(3N)$ and $0\le1/3-f_1(N)\le2/(3N)<1/N$. Choosing integer $N_0>1/\varepsilon$ proves convergence to $1/3$ for all prefixes, not just complete periods.

Any observed length-$M\ge1$ prefix with $C$ copies of the chosen digit can have radically different tails. For the binary examples, append only the chosen digit to give count $C+N-M$ for $N\ge M$, whose ratio tends to one; append only the other digit to give constant count $C$, whose ratio tends to zero. The prefixes are identical. Finite observed proportions cannot by themselves select the limiting frequency of an unspecified continuation.

## Controls and checkpoint audit

- English: $f_0(101)=51/101$, distance $1/202$ from one half. Threshold 51 is sufficient for tolerance $1/100$ since $1/(2N)\le1/102<1/100$. It is not claimed minimal.
- Thai: $f_1(8)=2/8=1/4$, distance $1/12$ from one third. Threshold 101 is sufficient for tolerance $1/100$ since the error is $<1/N\le1/101<1/100$. It is not claimed minimal.
- Exact Fraction checks passed for 10,000 prefixes of **each** example, including the strict stated thresholds, both checkpoint values, continuation identities for all length-1–30 prefixes' possible chosen-digit counts, and plotted coordinates.
- The shared illustration shows only $N=2,3,4,5,6$ of the alternating-zero example. With baseline $y=225$ and 150 pixels per unit frequency, values $1/2,2/3,1/2,3/5,1/2$ give coordinates $150,125,150,135,150$. The half-line is exactly $y=150$. Captions explicitly call the finite points illustrations rather than proof.
- Rational/periodic controls suffice for the elementary bounds. Sparse-zero irrational, Champernowne and Stoneham cases require their own infinite arguments; no finite statistic or irrationality claim settles their digit limits. No assertion of all-word normality is made.

## Review and artifacts

- [x] Fixed data before tolerance; one threshold controls all later positive prefixes.
- [x] All residue classes of prefix lengths included; nonmonotone proportions permitted.
- [x] Count values and strict threshold inequalities checked; no optimal-threshold claim.
- [x] Finite evidence distinguished from an infinite rule and proof.
- [x] Separate languages retain equivalent scope with independent examples/checkpoints.
- Separate findings: [session proof/editorial review](LEARN-20261206-review.md), a review aid rather than expert scrutiny or formal verification.

Draft date/math/XML checks and byte-identical bilingual SVG checks passed. The standalone 1280×640 figure raster was inspected, with full mascot, finite plotted points and half-line visible. Browser/mobile and MathJax visual review remain unverified under this session's isolated-host limitation. Final required root/subpath build, link and lab outcomes are recorded in the [learning log](../../learning/LOGS.md) after the pair passes its gate. No Lean or research-status claim is changed.
