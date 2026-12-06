# RQ-14 F1 — Exact radix word and interval counts

[Roadmap](RQ-14-pi-normality-roadmap.md) · [Theorem ledger](../THEOREM-LEDGER.md)

Fix an integer base $b\ge2$. For every length-$k$ word $w$, define

$$
A(w)=\sum_{i=0}^{k-1} w_i b^{k-1-i}.
$$

Mathlib's finite-word equivalence numbers digits from the least significant end. Composing it with reversal gives the bijection `radixWordEquiv b k` from words to integers $0\le a<b^k$ in the usual digit order. For $y_n=\{b^nx\}$, the weighted-prefix identity T43 gives $A(w_n)=\lfloor b^k y_n\rfloor$, where $w_n$ is the length-$k$ word beginning at position $n$. Injectivity shows that $w$ occurs there exactly when $y_n$ belongs to $[A(w)/b^k,(A(w)+1)/b^k)$.

Consequently, every finite occurrence count equals the corresponding orbit visit count. Bijection of words and intervals then gives equivalence between real base-$b$ normality and convergence of the visit frequencies on the radix intervals at every positive level to their lengths. See [`RadixWords.lean`](../../lean/Normality/RadixWords.lean).

## Self-audit

- For binary words of length two, $01$ has index $1$ and $10$ has index $2$. At $x=1/2$, the word $10$ starts at position zero and its interval includes $1/2$. The previous interval excludes that endpoint.
- The count uses all starts below $N$, even if a word extends beyond the first $N$ digits. At $N=0$ both counts vanish. The empty word corresponds to the single interval $[0,1)$, and the normality equivalence uses positive lengths.
- The grid-level limit keeps the base, level, and interval fixed as $N\to\infty$. To obtain Wall's theorem, approximate arbitrary half-open intervals by finite unions of radix intervals and justify the two limit stages.

The finite correspondence reconstructs the cylinder step of Wall's theorem. See [RQ-01, §2](RQ-01-proof-reconstructions.md#2-walls-equidistribution-characterization) and the local bibliography R02, Theorem 4.14, and R10, Theorem 5.

## Verification

The full root build passed with 9,056 jobs on Lean 4.35.0 and Mathlib v4.35.0. The axiom audit reported only `propext`, `Classical.choice`, and `Quot.sound`. Lean also checked the two binary word indices by computation.
