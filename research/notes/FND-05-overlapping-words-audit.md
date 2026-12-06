# Proof/source record — FND-05 words and overlapping occurrences

- **Date/status:** 6 December 2026; finite counting convention **source-checked**, examples/indexing and elementary bound **verified here**. No novelty or new theorem-ledger claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-05-overlapping-words.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-05-overlapping-words.md), separately authored. Prerequisite FND-01 is complete. English starts with `11` in `11101`; Thai starts with `00` in `0000`.
- **Definition/scope:** fix integer $b\ge2$, alphabet $A_b=\{0,\ldots,b-1\}$, finite string $s$ of integer length $L\ge0$, and a word $w$ of integer length $k\ge1$. Count the one-based starts $j$ satisfying $1\le j\le L-k+1$ and $(s_j,\ldots,s_{j+k-1})=w$. Windows must be fully contained. No infinite continuation or limiting frequency is assumed.

## Source annotation

Read **Yann Bugeaud (2012), _Distribution Modulo One and Diophantine Approximation_**, chapter 4 opening, unnumbered block-count definition immediately after eq. (4.1), printed p. 78 / PDF p. 96, in the [existing full local PDF](../../library/Bugeaud%20%282012%29.pdf), R02/R34 in the [bibliography](../../library/REFERENCES.md). [Public exact-page link](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). Local full-text passage extracted on 6 December 2026; no abstract-only inference. PDF SHA-256 `21c2fb56d4872cd234c625450e88aad46cb4131dd88326f32b8540e0defb880e`.

Bugeaud counts zero-based starts $0\le j\le N-k$ with digits numbered from one. Setting $L=N$ and replacing his start $j$ by the one-based start $j+1$ gives exactly the contained-window convention in these posts. Empty start sets are used when $L<k$. Only this definition is attributed here, not every later theorem in the chapter. No new reference/download or source-access gap was needed.

Also read [RQ-01 conventions](RQ-01-proof-reconstructions.md#conventions), local T32–33 in the [ledger](../THEOREM-LEDGER.md), and `Definitions.lean`. The research convention counts all starts below a cutoff on an infinite stream, possibly using lookahead. FND-05 intentionally counts contained windows of a finite string; FND-06 owns their quantitative comparison. No silent equivalence of the finite counts or new Lean verification is asserted.

## Definition and finite argument

A word is an ordered list, retaining leading zeros and length. Integer numerals `01` and `1` may have the same value, but the corresponding words ask different matching questions. Each of the $k$ positions has $b$ choices, giving $b^k$ possible words without assigning any probabilities.

A length-$k$ window at one-based start $j$ ends at $j+k-1$. Requiring its first position to be at least one and its last at most $L$ is equivalent to $1\le j\le L-k+1$. There are exactly $M=\max(0,L-k+1)$ such starts. The count selects a subset of these starts, so $0\le C_w(s)\le M$. Overlaps do not remove starts; each start contributes zero or one for the fixed word. Empty words are explicitly excluded, while empty strings are allowed and give zero.

## Controls and counterexample search

| String / word | Matching starts | Count |
|---|---|---|
| `11101` / `11` | 1, 2 | 2 |
| `01010` / `010` | 1, 3 | 2 |
| `0000` / `00` | 1, 2, 3 | 3 |
| `0101010` / `010` | 1, 3, 5 | 3 |
| `10101` / `101` (English checkpoint) | 1, 3 | 2 |
| `0010010` / `001` (Thai checkpoint) | 1, 4 | 2 |
| `0000` / `11` | none | 0 |
| `1` / `11` | none | 0 |
| empty string / `1` | none | 0 |

These nine direct controls passed. An exhaustive script compared window slicing with an independent repeated string-search method advancing the search offset by **one**, not by word length. It passed **146,490** word/string counts: binary strings of length 0–8 and ternary strings of length 0–6, with word lengths 1–4. Every count obeyed the bound. Summing counts over all words of a fixed length also gave exactly the number of eligible starts, since each window spells exactly one word. This last partition is a verification control, not an extra asymptotic theorem in the posts.

Periodic/all-zero strings show why consuming digits or moving by $k$ would answer a different question; the examples explicitly expose this error. Sparse-zero, Champernowne and Stoneham infinite streams do not need special hypotheses for their finite prefixes, but no prefix count certifies a frequency for their infinite continuations. Base and word are fixed; no limit, endpoint interpolation, normality assertion or probability model is used.

## Review and artifacts

- [x] Legal alphabet, order/length and leading zeros explained.
- [x] Fully contained windows, one-based endpoints and all overlap starts explicit.
- [x] $L=0$, $L<k$, $L=k$, $k=1$ and nonempty-word restriction checked.
- [x] Possibility count $b^k$ distinguished from probability/frequency.
- [x] English/Thai checkpoint values and equivalent mathematical scope checked after separate writing sessions.
- Separate editorial/proof review: [session review](LEARN-20261206-review.md), a review aid rather than formal verification or expert scrutiny.

Both unpublished drafts built with matching metadata/date and valid inline/display math delimiters. Their SVGs parsed and matched byte-for-byte. The shared `overlapping-words` pose and two-window illustration were rasterized and visually inspected at 1280×640; the boxes select positions 1–2 and 2–3 of the same string. This is illustration-only QA. Browser/mobile layout and MathJax typesetting remain unverified because the isolated host was unavailable in this session. Final root/subpath build, link and lab outcomes are recorded in the [learning log](../../learning/LOGS.md) after the pair passes its gate.
