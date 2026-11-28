# 12 · Information theory and computational randomness

[Home](../README.md) · [Characterizations](04-characterizations.md)

**Established results; elementary entropy identity.**

For fixed k, let $P_{N,k}(w)=C_w(N)/N$ and U_k the uniform distribution on $b^k$ words. The Shannon entropy is $H(P)=-\sum P(w)\log P(w)$, with 0 log 0=0. Then

$$D_{KL}(P_{N,k}\|U_k)=k\log b-H(P_{N,k}).$$

On the finite probability simplex the unique entropy maximizer is U_k. Hence convergence of entropy to $k\log b$ for every fixed k is equivalent to normality. Compactness and continuity justify the converse. Do not interchange k and N.

## Finite-state compression

A lossless finite-state compressor has finitely many internal states; the output and final state identify the input. Becher–Heiber give an elementary direct proof that a digit sequence is normal iff it is incompressible by these devices (R14). Finite-state dimension equals 1 iff the sequence is normal. These are mathematical characterizations, not claims that general-purpose compressors must fail.

Agafonov's theorem: a finite-state selection rule that decides whether to retain the next symbol from the previously read prefix preserves normality if the selected subsequence is infinite. Selecting only zeros by inspecting the current symbol is not covered.

## Stronger randomness notions

Martin-Löf random ⇒ computably random ⇒ Schnorr random ⇒ absolutely normal ⇒ base-b normal. A computable sequence is not Martin-Löf random: its prefix-free Kolmogorov complexity for length n is at most K(n)+O(1)=O(log n). Nevertheless, it can be absolutely normal. Thus π being computable is compatible with normality.

## NLP perspective

For any fixed context w and next digit a, normality implies $C_{wa}(N)/C_w(N)\to1/b$. A fixed-order empirical Markov model consequently tends to uniform predictions and perplexity b (under consistent empirical evaluation). A learned model may exploit finite-prefix artifacts or use an unbounded algorithm; its success or failure on finite data neither proves nor disproves normality.

Sources: [R14, R21, R27](../library/REFERENCES.md).
