# 12 · Information theory and computational randomness

[Home](../README.md) · [Wiki guide](README.md) · [Characterizations](04-characterizations.md)

**Established results; elementary entropy identity.**

For fixed k, let $P_{N,k}(w)=C_w(N)/N$ and U_k the uniform distribution on $b^k$ words. The Shannon entropy is $H(P)=-\sum P(w)\log P(w)$, with 0 log 0=0. Then

$$D_{KL}(P_{N,k}\|U_k)=k\log b-H(P_{N,k}).$$

On the finite probability simplex the unique entropy maximizer is U_k. Hence convergence of entropy to $k\log b$ for every fixed k is equivalent to normality. Compactness and continuity justify the converse. Do not interchange k and N.

Lean verifies the fixed-length entropy equivalence through strict concavity and compactness. [T17 proof and scope](../research/notes/LEAN-03-normality-core.md#t17--empirical-block-entropy)

## Finite-state compression

A lossless finite-state compressor has finitely many internal states; the output and final state identify the input. Becher–Heiber give an elementary direct proof that a digit sequence is normal iff it is incompressible by these devices (R14). Finite-state dimension equals 1 iff the sequence is normal. These are mathematical characterizations, not claims that general-purpose compressors must fail.

Agafonov's theorem: a finite-state selection rule that decides whether to retain the next symbol from the previously read prefix preserves normality if the selected subsequence is infinite. A rule that inspects the current symbol and retains only zeroes produces a nonnormal subsequence and is outside the theorem. See the model distinctions and scope in [RQ-10](../research/notes/RQ-10-finite-state.md).

The source survey distinguishes overlapping empirical entropy (T17) from the aligned binary block-entropy-rate framework of R46, Theorems 5.10 and 6.1, and the liminf finite-state compression characterization in R21, Theorem 7.2. Agafonov's original note R55 uses a Bernoulli parameter; R47 states the deterministic binary theorem and a probabilistic-selector extension under its own model. [T18](../research/notes/T18-source-map.md) verifies the finite-record compression and binary dimension equivalences. [T19](../research/notes/T19-source-port.md) verifies infinite deterministic prefix selection for a fixed uniform alphabet.

**Source-checked external code:** the pinned R90 archive concerns finite-state randomness, automata and binary de Bruijn concatenation. Its source was read without an external build or import. It does not reproduce the specific Prove2Me classical proofs requested under RQ-15.03. [Revision, license, toolchain and scope comparison](../research/notes/RQ-15-external-audit.md#related-public-source--6-december-2026)

## Stronger randomness notions

Martin-Löf random ⇒ computably random ⇒ Schnorr random ⇒ absolutely normal ⇒ base-b normal. A computable sequence is not Martin-Löf random: its prefix-free Kolmogorov complexity for length n is at most K(n)+O(1)=O(log n). Nevertheless, it can be absolutely normal. Thus π being computable is compatible with normality.

## NLP perspective

For any fixed context w and next digit a, normality implies $C_{wa}(N)/C_w(N)\to1/b$. A fixed-order empirical Markov model consequently tends to uniform predictions and perplexity b (under consistent empirical evaluation). A learned model may exploit finite-prefix artifacts or use an unbounded algorithm; its success or failure on finite data neither proves nor disproves normality.

Sources: [R14, R21, R27, R46–R47, R55, R66, R90](../library/REFERENCES.md). R27 remains a reading lead; no new full-text review of the algorithmic-randomness hierarchy is claimed in this synchronization.
