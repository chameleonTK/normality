# Proof record — FND-15 a failure witness for normality

- **Date/status:** 6 December 2026; source normality condition **source-checked**, logical negation and periodic witnesses **verified here**. No new theorem/novelty claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-15-disproving-normality.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-15-disproving-normality.md), independently authored in separate recorded passes. FND-12/FND-14 prerequisites complete.
- **Precise statement:** fix integer base $b\ge2$ and stream. It is not normal exactly when some fixed positive length $k$, legal word $w$, and fixed $\varepsilon>0$ satisfy: for every positive integer $M$, some integer $N\ge M$ has $|C_w(N)/N-b^{-k}|\ge\varepsilon$. Counts use all first-$N$ starts, including lookahead.

## Sources and ownership

Read **Bugeaud (2012), Theorem 4.5, printed p. 82 / PDF p. 100**, R02/R34: [existing full local PDF](../../library/Bugeaud%20%282012%29.pdf) · [public exact page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=100). It supplies the positive normality condition. The negation and witness proof are elementary derivations here, not a separately attributed theorem in the source. Relevant full text read on 6 December 2026; no new download/access gap.

Consulted [RQ-14 EMP-03](RQ-14-parallel-todos.md), [RQ-11 finite diagnostics](RQ-11-experiments.md), the [failed-approach registry](../FAILED-APPROACHES.md), and the completed FND-12/FND-14 records. EMP-03 remains the authoritative open formalization obligation; this editorial proof does not mark it complete, claim a Lean build or alter theorem-ledger status. No external proof report or metric theorem is used.

## Proof reconstruction

Normality has form $\forall k,w\ \forall\varepsilon>0\ \exists N_0\ \forall N\ge N_0:\ e_w(N)<\varepsilon$. Negating swaps the quantifiers and the strict inequality, giving the stated fixed witness. To prove sufficiency directly, suppose normality and a witness both hold. The normality threshold for this $w,\varepsilon$ conflicts with the witness cutoff obtained by taking $M=N_0$. Conversely, failure of one required fixed-word limit means some positive tolerance has no successful eventual threshold; each proposed threshold then has a violating cutoff.

The witness is equivalent to an increasing sequence $N_j$ of integer cutoffs with the same fixed word/gap. Recursively ask for the next cutoff at least $N_j+1$; conversely an increasing integer sequence is unbounded. This is a legitimate subsequence obstruction to a limit, not a positive convergence proof from selected successes.

## Exact controls

- English periodic binary `001`: $C_1(N)=\lfloor N/3\rfloor$, so frequency at most $1/3$ and absolute gap from $1/2$ at least $1/6$. Fixed $\varepsilon=1/7$ works at every $N\ge1$, thus $N=M$ witnesses every threshold.
- Thai periodic ternary `012`: only pairs `01,12,20` occur. Word `00` has count zero at every cutoff and gap $1/9$ from the required target; choose fixed $\varepsilon=1/10$.
- English checkpoint: fixed gap $0.02$ along $N_j=10^j$ disproves the target limit. Errors at most $1/j$ at the same cutoffs give no fixed gap and say nothing sufficient about intervening cutoffs.
- Thai checkpoint: the corresponding fixed $0.03$ gap along $N_j=j^2$ works. Errors at most $1/j$ neither disprove nor prove the full limit.
- Separate review caught an unnecessary exact-error claim in the original checkpoints: exact $1/j$ need not be feasible for integer counts, and error $1$ is impossible at $j=1$. Both languages now use an upper bound $1/j$, preserving the intended subsequence distinction without an unsupported count realization.
- Finite anomalies can be avoided after their maximum cutoff; abstract errors $1/N$ tend to zero despite remaining positive. Changing the tested word at each stage is not itself a fixed-word witness; an additional extraction/structural argument would be needed. These caveats do not claim all other nonnormality proofs impossible.
- Exact Fraction controls passed at 20,000 cutoffs for periodic gaps, threshold searches for geometric/square subsequences beyond every $M\le1000$, and strict shrinking-gap controls. The general result rests on logic and the infinite stream rules, not finite tests.
- Sparse-zero streams could provide analogous fixed-digit witnesses after their density proof; Champernowne/Stoneham cases require their separate actual status/estimates. No unknown constant's nonnormality is inferred from finite evidence, randomness tests or irrationality.

## Review and artifacts

- [x] Fixed word and positive gap precede arbitrarily large cutoff choices.
- [x] Correct strict/non-strict negation and both directions proved.
- [x] Increasing-cutoff formulation justified; selected failure distinguished from selected success.
- [x] Finite, shrinking-tolerance and moving-word noncertificates correctly scoped.
- [x] Separate languages, exact periodic examples/checkpoints and source attribution checked.
- Separate findings: [continuation review](LEARN-foundations-next-review.md), a review aid rather than expert scrutiny or formal verification.

Draft date/math/XML and identical bilingual SVG checks passed. The shared `disproving-normality` diagram/new pose were rasterized and visually inspected at 1280×640. Its finite markers illustrate the witness form; captions explicitly say a finite list is insufficient. This is illustration-only QA. Browser/mobile/MathJax acceptance remains unverified under the existing host limitation. Final required build/link/lab outcomes are recorded in the [learning log](../../learning/LOGS.md) after completion. No research/Lean status changed.
