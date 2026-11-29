# RQ-08 — Arithmetic information and simple normality

**Status:** complete as a literature-calibrated limitation study. The reviewed approximation and complexity results do not yield a verified pointwise digit-frequency condition for a specified algebraic or transcendental number. A precise hierarchy of weaker statistics and countercontrols is recorded; no novel normality criterion is claimed.

## 1. Quantifiers and levels of digit evidence

Fix a base $b\ge2$ and a digit $d\in\{0,\ldots,b-1\}$. Let
\[
C_d(N)=\#\{1\le n\le N:x_n=d\},
\]
where $x_1x_2\ldots$ is the base-$b$ expansion of a fixed irrational $x$. The following assertions are distinct:

| Information | Formal content | What it does not imply |
|---|---|---|
| Infinitely many occurrences | $C_d(N)\to\infty$ | Positive density or a limiting frequency |
| Positive lower density | $\liminf_N C_d(N)/N>0$ | The correct value $1/b$, or existence of a limit |
| Simple normality | $C_d(N)/N\to1/b$ for every digit $d$ | Correct frequencies for blocks of length $k\ge2$ |
| Frequency on a subsequence | $C_d(N_j)/N_j\to1/b$ for selected $N_j$ | The limit over every prefix $N$ |
| Full normality | Every fixed word $w$ has frequency $b^{-|w|}$ over all prefixes | This is strictly stronger than the preceding digit-only condition |

An all-prefix error bound such as
\[
\left|C_d(N)-\frac Nb\right|\le K_{b,d}N^{1-\delta}
\quad(N\ge1),\qquad \delta>0,
\]
for each fixed digit $d$ is a quantitative sufficient condition for simple normality. If the same kind of bound is proved for every fixed word $w$ with main term $N b^{-|w|}$, it proves full normality. The quantifier over all sufficiently large $N$ is essential; a bound only on chosen endpoints needs an explicit interpolation estimate.

## 2. Controls separating the levels

### Infinitely often is not positive density

In base $b$, the sparse expansion
\[
L_b=\sum_{j\ge1}b^{-j!}
\]
has digit $1$ infinitely often but with frequency zero. It is irrational and Liouville, yet not even simply normal. This also shows that arbitrarily strong rational approximation does not force positive digit density.

### Positive densities are not the correct frequencies

In base 3, the periodic expansion $0.\overline{001}_3$ gives digit frequencies $2/3$ for $0$, $1/3$ for $1$, and $0$ for $2$. Every digit with positive frequency need not be equally frequent; positivity alone is too weak.

### Simple normality is not full normality

The binary rational $1/3=0.010101\ldots{}_2$ has limiting frequencies $1/2$ for both digits, so it is simply normal. Its length-two words $00$ and $11$ never occur, while $01$ and $10$ occur with frequency $1/2$ rather than $1/4$; it is not normal. Thus even exact all-prefix single-digit balance cannot be promoted to block balance without new hypotheses.

### A subsequence can hide large prefix oscillations

Consider the binary stream
\[
0^1 1^1\,0^2 1^2\,0^4 1^4\,0^8 1^8\cdots.
\]
At the end of every paired stage, the proportion of ones is exactly $1/2$. At the end of the zero block of stage $j$, however, the current zero-heavy block is comparable to the entire preceding length, so the proportion of ones stays bounded away from $1/2$ along those other prefixes. The subsequence limit is therefore not the all-prefix frequency limit. This example is an irrational digit stream and shows why interpolation cannot be omitted.

## 3. What arithmetic approximation controls

Let $p_N=\lfloor b^N x\rfloor$ for an irrational $x\in(0,1)$. If
\[
0<x-\frac{p_N}{b^N}<b^{-(N+L)},
\]
then the next $L$ base-$b$ digits are zero. This is a direct way in which an unusually good approximation by a radix rational forces a specific long digit run. The converse inference is also direct: a run of $L$ zeros immediately after position $N$ gives the displayed approximation. Such estimates control selected runs; by themselves they do not count every digit or every word throughout all prefixes.

More general rational approximants $p/q$ do not align with base-$b$ digit cylinders. To turn them into digit-frequency information one needs additional control of the residues $p b^n\bmod q$ and, for arbitrary prefixes, an incomplete-orbit estimate. RQ-05 gives exact examples: primitive-root hypotheses balance a full rational period, but long multiplicative order alone does not, and complete-period counts do not control partial periods.

The irrationality exponent $\mu(x)$ compresses infinitely many approximation facts into one scalar. It cannot classify simple normality: there are nonnormal Liouville numbers such as $L_b$, and there are absolutely normal Liouville numbers (Becher–Heiber–Slaman, R17). Both have $\mu(x)=\infty$ but opposite digit behavior. In particular, a claim that “very strong approximation” or “large irrationality exponent” suffices for simple normality is false. A possible condition at a more restrictive exponent remains unproved here; this comparison does not rule out every specialized approximation criterion.

## 4. Algebraic complexity and digit frequencies

Adamczewski–Bugeaud (2007), Theorem 1, p. 3 of the local full preprint R18, prove that for every fixed integer base $b\ge2$ and every irrational algebraic number, its factor-complexity function satisfies
\[
\lim_{k\to\infty}\frac{p_x(k)}k=+\infty,
\]
where $p_x(k)$ counts distinct length-$k$ blocks in the expansion. This is a strong lower bound on how many different words occur, but it is not a frequency estimate: it gives no all-prefix count for a particular digit or word, no positive lower density for a digit, and no discrepancy rate. Normality would require the much stronger exact asymptotic frequency $b^{-k}$ for each fixed word.

The local literature audit records that Borel's conjecture that every irrational algebraic number is normal remains unresolved in the checked baseline. Several papers assert simple or full normality for particular square roots, but their proofs are pending project review; those assertions are not promoted here to established facts. Complexity growth and irrationality results should not be substituted for those missing frequency bounds.

For transcendental numbers, behavior is demonstrably diverse: the project has an explicit sparse Liouville nonnormal control and a source-established absolutely normal Liouville construction (R17). These examples are enough to reject a uniform implication from transcendence class or irrationality exponent to digit frequencies. They do not settle any named constant such as $\pi$ or $\log 2$.

## 5. Arithmetic criteria: candidate and limitation

The strongest simple sufficient certificate considered here is a family of fixed-digit residue-count bounds: if an independent arithmetic argument shows, for every digit $d$ and every prefix $N$,
\[
\#\{0\le n<N:\{b^n x\}\in[d/b,(d+1)/b)\}
=\frac Nb+O_{b,d,x}(N^{1-\delta}),
\]
then $x$ is simply normal in base $b$. This is a valid, quantitative criterion for the single-digit question. It applies to each digit and every prefix by construction. However, it is a restatement of the needed interval discrepancy at the radix-one-digit scale, not a new arithmetic approximation theorem. To establish it for a prescribed $x$, one must still produce the independent residue or exponential-sum estimate.

Even this certificate does not extend to length-$k$ words unless analogous estimates are proved for all $b^k$ radix cylinders (or a stronger equidistribution theorem is supplied). The binary alternating rational satisfies the certificate for $k=1$ with zero error and fails for $k=2$. Thus an all-prefix simple-normality condition cannot by itself prove full normality.

Kanado–Saito (2024), Theorem 1.1 and Corollary 1.2, give an exact analytic reformulation for each fixed positive algebraic irrational $\alpha$: normality in base $b$ is equivalent to specified limits of finite sums involving $\zeta(-k+2\pi i n/\log b)$ and $\exp(2\pi i n\log\alpha/\log b)$, for every fixed $k\ge0$. This is precise and arithmetic, but its zero limits have to be proved independently; the equivalence alone does not supply them. Its algebraicity hypothesis also excludes $\pi$ and $\log2$. See the exact formula and hypotheses in the [RQ-00 audit](RQ-00-literature-audit.md#dated-frontier-check--29-november-2026).

## 6. Outcome and self-audit

- The source-backed result for algebraic irrationals is a factor-complexity lower bound, not a digit-frequency lower bound. No proof of even simple normality for a specified irrational algebraic number was accepted from the reviewed sources.
- The normal and nonnormal Liouville controls show that $\mu(x)=\infty$ is neither sufficient nor a discriminator for normality. No claim is made about sufficiency of a finite exponent threshold.
- Infinitude, positive lower density, correct limiting digit frequency, subsequential balance, and all-word normality are kept separate and tested with explicit controls.
- The residue-count sufficient condition has all-prefix and per-digit quantifiers but is identified as a target estimate, not an independent arithmetic theorem. Extending it to words needs new bounds.
- No separate expert review was used. The R18 and R17 full local texts and R41 theorem statement were reused; the cited pending square-root claims remain labelled as unverified. No novelty claim or statement about $\pi$ normality is made.

## References

- Adamczewski, B., & Bugeaud, Y. (2007). “On the complexity of algebraic numbers I. Expansions in integer bases.” *Annals of Mathematics* 165(2), 547–565. Theorem 1 p. 3; local full text [R18](../../library/REFERENCES.md).
- Becher, V., Heiber, P. A., & Slaman, T. A. (2015). “A computable absolutely normal Liouville number.” *Mathematics of Computation* 84(296), 2953–2967. Opening theorem, p. 1 of the draft; local full text [R17](../../library/REFERENCES.md).
- Kanado, Y., & Saito, K. (2024). “Normality of algebraic numbers and the Riemann zeta function.” Theorem 1.1 and Corollary 1.2, pp. 2–3; local full text [R41](../../library/REFERENCES.md).
- RQ-01, §5 and §6, for simple-normal periodic controls and the all-prefix distinction; RQ-05 for rational residue-orbit estimates.
