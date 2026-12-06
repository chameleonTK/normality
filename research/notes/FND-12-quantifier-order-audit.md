# Proof/source record — FND-12 quantifier order in normality

- **Date/status:** 6 December 2026; established fixed-word formulation **source-checked**, threshold/finite-family arguments and abstract logical controls **verified here**. No new normality theorem.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-12-quantifier-order.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-12-quantifier-order.md), independently authored in separate recorded sessions. Prerequisite FND-11 complete.
- **Scope:** fixed base/stream, then every positive length $k$, every length-$k$ word $w$, every tolerance $\varepsilon>0$, some threshold $N_0\ge1$, and every integer $N\ge N_0$. The error is $e_w(N)=|C_w(N)/N-b^{-k}|$ with all-starts counts. The threshold may depend on earlier choices; it cannot be reselected for each later $N$.

## Sources read

**Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_, Theorem 4.5, printed p. 82 / PDF p. 100**, R02/R34: [local full text](../../library/Bugeaud%20%282012%29.pdf) · [public exact page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100). The statement was read from the existing complete local PDF on 6 December 2026; it places fixed positive block lengths/words before the prefix limit. The quantified unpacking here uses the ordinary definition of a limit, not a new source theorem.

Local context: [RQ-08 §1](RQ-08-simple-normality.md), [RQ-01 conventions](RQ-01-proof-reconstructions.md#conventions), T44 in the [ledger](../THEOREM-LEDGER.md), and the [same-start marginal record](RQ-15-prefix-marginals.md). The latter was consulted to avoid claiming that an arbitrary error-array counterexample automatically applies to structured word counts, or that all uniform absolute-error formulations are false. Its theorem is not imported into the article. No new reference/download, access gap, external platform report or Lean verification claim.

## Threshold derivations

English conditional bound: if $e_w(N)\le K_w/\sqrt N$ for every $N\ge M_w$, choose integer $N_0\ge M_w$ and $N_0>(K_w/\varepsilon)^2$. Every later $N$ then obeys $e_w(N)<\varepsilon$. For $K_w=3,M_w=100,\varepsilon=1/10$, threshold 901 suffices. The bound is explicitly hypothetical until independently proved for the stream.

Thai conditional bound: if $e_w(N)\le A_w/N$ for every $N\ge M_w$, choose integer $N_0\ge M_w$ and $N_0>A_w/\varepsilon$. With $A_w=12,M_w=80,\varepsilon=1/50$, threshold 601 suffices. Again this is an application of an assumed proved bound, not an estimate asserted for every stream.

English checkpoint: $2^3/N=8/N$ is strictly less than $1/100$ for $N\ge801$. The maximum with thresholds 120 and 600 remains 801. Thai checkpoint: $3^2/N=9/N$ is strictly less than $1/100$ for $N\ge901$; combining thresholds 901, 300, 1500 yields 1500. All thresholds are sufficient, with no optimality claim.

## Finite families and abstract diagonal controls

For a finite set of proved word guarantees at one tolerance, take the maximum of their finitely many thresholds. Every later cutoff lies beyond each threshold. For fixed $b,k$, all $b^k$ words form such a finite set; all lengths at most fixed $K$ also give a finite family. Existence of the maximum supplies no quantitative growth rate without further estimates.

English abstract array $u_k(N)=1$ for $N<2^k$, otherwise zero: each fixed row becomes permanently zero, but $u_N(N)=1$ because $N<2^N$ for every positive integer $N$. Thai abstract array $u_k(N)=1$ for $N<k$, otherwise zero: each fixed row becomes zero at $N=k$, but $u_{N+1}(N)=1$ always.

These are **abstract arrays**, not examples constructed from a digit stream's word counts. Word counts have extra structural relations. The articles explicitly do not infer that all stronger uniform absolute-error statements about normality are false. Their narrow conclusion is that general fixed-index limits cannot be turned into arbitrary diagonal limits by substitution alone. Growing-word claims must state their estimate/structural argument and distinguish absolute error from error relative to the shrinking target $b^{-k}$.

## Controls and review

- Exact rational threshold inequalities checked through $N=10000$, finite maxima checked directly, and both abstract arrays checked at fixed-row thresholds and diagonals. A first script typo tested an unrelated inequality for the square-root example; corrected to the exact integer equivalence $N>900$ and reran successfully. Neither post contained that script error.
- Fixed-word controls in rational/periodic, sparse or normal streams all remain subject to the same quantifiers; no distribution theorem for any such stream is claimed. The array does not substitute for an actual digit-stream counterexample.
- [x] Fixed base/stream precede all word/tolerance choices; one threshold handles every later cutoff.
- [x] Conditional hypotheses and constants tracked; finite families synchronized legitimately.
- [x] Diagonal control's exact scope labelled; count structure and absolute/relative scales distinguished.
- [x] Separate languages use independent examples/checkpoints with equivalent central content.
- Separate findings: [continuation review](LEARN-foundations-next-review.md), a review aid rather than expert scrutiny or formal verification.

Draft date/math/XML and identical bilingual SVG checks passed. The shared `quantifier-order` choice diagram and distinct pose were rasterized and visually inspected at 1280×640. Browser/mobile/MathJax visual acceptance remains unverified under the existing isolated-host limitation; this is illustration-only QA. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) when the pair passes its gate. No theorem-ledger or Lean status changes follow.
