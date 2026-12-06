# Proof/source record — FND-08 natural density versus finiteness

- **Date/status:** 6 December 2026; source terminology **source-checked**, ratio definition and elementary examples explained and **verified here**. No novelty or digit-edit preservation claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-08-natural-density.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-08-natural-density.md). Separate writing sessions; English's main infinite zero-density set is the squares, Thai's is the cubes. Both include finite sets and even positions. FND-07 prerequisite complete.
- **Definition:** for a fixed subset $A$ of positive integers, $A(N)=\#(A\cap\{1,\ldots,N\})$ for integer $N\ge1$. Natural density is $\delta(A)=\lim_{N\to\infty}A(N)/N$ when that limit exists. Zero density uses the all-sufficiently-large-$N$ tolerance definition, not eventual absence of members.

## Source annotation and access limits

Read the existing full scan of **P. Szüsz & B. Volkmann (1994), “A combinatorial method for constructing normal numbers,” _Forum Mathematicum_ 6, 399–414**, §0.9, printed p. 401 / PDF p. 4, R69: [local PDF](../../library/Szusz%20and%20Volkmann%20%281994%29.pdf) · [DOI](https://doi.org/10.1515/form.1994.6.399). The 17-page PDF opens, but its extracted text is incomplete. Following the PDF skill, rendered page 4 with Poppler and inspected its image on 6 December 2026. It visibly uses “a set of density zero” for changed-digit indices. **It does not define the count-ratio formula in that paragraph.** The posts state and explain that standard ratio definition themselves, with explicit elementary proofs. No claim of reading all proofs in the paper is made.

The same paragraph states an editing/invariance claim; that claim is **not used or newly certified** in FND-08. Nor is the paper's separately disputed construction theorem used. This task needs only the index-set terminology. Consulted local [RQ-10 §2](RQ-10-finite-state.md#2-proven-transformation-classes) for project context; its sparse-edit theorem remains a separate obligation/topic.

Also read **Bugeaud (2012), Definition 4.1, printed p. 78 / PDF p. 96**, R02/R34, in the [existing local full text](../../library/Bugeaud%20%282012%29.pdf): [public page](https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf#page=96). It supplies the count/prefix-length interpretation for digit positions, not a claim that this source passage defines natural density for arbitrary sets. No new reference/download was needed. Incomplete text extraction was resolved through a readable local page image; no needed source remains inaccessible.

## Derivations

If $A$ is finite with $M$ members, $0\le A(N)/N\le M/N\to0$ for every positive cutoff. The empty set has $M=0$ and the same conclusion.

For positive square positions, $A(N)=\lfloor\sqrt N\rfloor$. Hence $0\le A(N)/N\le1/\sqrt N$. For any $\varepsilon>0$, an integer $N_0>1/\varepsilon^2$ controls every $N\ge N_0$. The squares are infinite because successive positive squares strictly increase. No inference is based solely on the subsequence of square cutoffs.

For positive cube positions, let $m^3\le N<(m+1)^3$, with integer $m\ge1$ when $N\ge1$. The count is exactly $m$, and $m/N\le1/m^2$. For any tolerance, choose integer $K\ge1$ with $1/K^2<\varepsilon$ and then $N_0=K^3$. Every $N\ge N_0$ has $m\ge K$, so the proportion is $<\varepsilon$. This explicitly fills gaps between cube cutoffs.

For even positions $E$, $E(N)=\lfloor N/2\rfloor$. Even/odd cases give $|E(N)/N-1/2|\le1/(2N)$, proving positive density one half.

Thus finite implies density zero, but the converse is false. Infinitude alone also does not force positive density. These are elementary counting statements, not normality results. The set is fixed before the limit; the definition has no base parameter. If a set is generated from digit positions, its base/stream must first be fixed.

## Controls and review

- English checkpoint: seven square positions up to 50, proportion $7/50$; sufficient strict $1/100$ threshold $N_0=10001$.
- Thai checkpoint: four positive cube positions up to 100, proportion $1/25$; sufficient threshold $N_0=1331$, giving $m\ge11$ and proportion $\le1/121<1/100$. Not claimed minimal.
- Exact integer/Fraction controls passed at all cutoffs 1–100,000 for square/cube counts, the finite three-position control, both strict thresholds and even-position error. Square roots were checked with integer square root; cubes with exact integer inequalities, avoiding floating-point conclusions.
- The finite figure has exactly 16 evenly spaced positions and four marked ones at indices 1, 4, 9, 16. Its displayed $4/16$ is a finite ratio. Thai's caption asserts only that finite count; English explains the square sequence's infinite behavior in its text. Neither uses the figure as proof of a limit.
- [x] Finite/empty/infinite sets distinguished; definition requires an existing limit.
- [x] Every sufficiently large cutoff controlled, not merely square/cube cutoffs.
- [x] Fixed set, positive indexing and positive denominator explicit.
- [x] Source terminology separated from locally supplied definitions/proofs; no source preservation theorem transferred.
- Separate findings: [session proof/editorial review](LEARN-20261206-review.md), a review aid rather than expert scrutiny or formal verification.

Draft date/math/XML checks and byte-identical bilingual figures passed. The standalone 1280×640 figure raster was visually inspected; this is illustration-only QA. Browser/mobile/MathJax visual acceptance remains unverified under this session's isolated-host limitation. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) after the pair passes its gate. No research theorem or Lean status changed.
