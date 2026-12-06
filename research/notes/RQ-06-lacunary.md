# RQ-06 — Lacunary sums: metric results and pointwise cancellation

**Status:** the classical Weyl and metric mean-square mechanisms are reconstructed, and the exact correlation identity for a fixed point is derived. The pointwise correlation hypothesis below is a valid conditional test, but it is equivalent in strength to the target Weyl criterion unless its correlations are bounded independently. No new pointwise class beyond the audited Stoneham example is established; RQ-06 remains open at that gate.

## 1. Fixed-point target: Weyl's criterion

Fix a base $b\ge2$ and a point $x\in[0,1)$. For each fixed integer $h\ne0$, write
\[
S_N(h,x)=\sum_{n=0}^{N-1}e(hb^n x),\qquad e(t)=e^{2\pi i t}.
\]
Weyl's criterion says that $\{b^n x\}$ is uniformly distributed modulo one if and only if
\[
S_N(h,x)=o_{b,h,x}(N)\quad\text{for every fixed }h\ne0.
\]
The radix-cylinder criterion then says that this is equivalent to normality of the base-$b$ expansion of $x$. The quantifier is pointwise: after fixing $x,b,h$, the limit is taken in $N$. It is not enough to prove an integral estimate over $x$.

The primary statement is Weyl (1916), Satz 1, p. 315 (R36); its Fourier-to-interval approximation is reconstructed in the foundational note. The local proof there uses trigonometric polynomial approximation and continuous majorants/minorants for interval indicators.

## 2. Mean-square Borel argument and the DEL criterion

### Orthogonality proof for almost every point

For Lebesgue measure on $[0,1)$ and fixed $b,h$, the integers $hb^n$ are distinct. Orthogonality of integer exponentials gives
\[
\int_0^1 |S_N(h,x)|^2\,dx=N.
\]
At square indices, Chebyshev's inequality yields
\[
\lambda\{x:|S_{j^2}(h,x)|>\varepsilon j^2\}
\le \frac{j^2}{\varepsilon^2j^4}=\frac{1}{\varepsilon^2j^2}.
\]
The right side is summable. The first Borel–Cantelli lemma, followed by a countable intersection over $\varepsilon=1/m$, gives $S_{j^2}(h,x)/j^2\to0$ for almost every $x$. No independence of exceptional events is required. If $j^2\le N<(j+1)^2$, then
\[
\frac{|S_N(h,x)|}{N}
\le \frac{|S_{j^2}(h,x)|}{j^2}+\frac{2j+1}{j^2},
\]
so the limit holds for all prefixes, not only squares. Intersect over the countable pairs $(b,h)$ and apply Weyl plus radix cylinders: almost every real is absolutely normal. This is the modern Fourier reconstruction in [RQ-01](RQ-01-proof-reconstructions.md#1-borels-normal-number-theorem), not a line-by-line reconstruction of Borel's historical proof.

### Davenport–Erdős–LeVeque (DEL)

For measurable real phases $s_n(x)$ on a finite interval $I$, let
\[
A_N(m)=\frac1N\sum_{n<N}e(ms_n(x)),\qquad
I_N(m)=\int_I |A_N(m)|^2\,dx.
\]
DEL's Theorem 1 (1963, p. 311; proof pp. 312–313, local R31) states that if, for every fixed nonzero integer $m$,
\[
\sum_{N\ge1}\frac{I_N(m)}N<\infty,
\]
then $s_n(x)$ is uniformly distributed modulo one for almost every $x\in I$. The proof selects a sequence of indices with summable mean-square errors, applies the almost-sure convergence principle, then interpolates between indices whose ratio tends to one; countability handles all $m$.

This is a metric theorem. It does not identify whether a prescribed constant belongs to the full-measure set. The source also constructs sequences that are not uniformly distributed for any $x$ although their integrated mean-square errors tend to zero, and can make the partial sums of $I_N/N$ grow arbitrarily slowly. Thus $I_N\to0$ alone is not a sufficient replacement for the DEL summability condition, much less a pointwise result.

For $s_n(x)=b^n x$ on $[0,1)$, the orthogonality computation gives $I_N(h)=1/N$, and hence $\sum_N I_N(h)/N=\sum_N N^{-2}<\infty$. This recovers the almost-everywhere theorem. The geometric growth of $b^n$ is compatible with the argument, but the integral orthogonality follows simply from distinct integer frequencies; it says nothing about a chosen $x$.

## 3. Exact correlations and a conditional differencing lemma

For the fixed point $x$, put $z_n=e(hb^n x)$, so $|z_n|=1$. For a fixed shift $r\ge1$,
\[
z_{n+r}\overline{z_n}
=e\!\left(h(b^{n+r}-b^n)x\right)
=e\!\left(h(b^r-1)b^n x\right).
\]
Thus the shifted correlation is exactly another lacunary exponential sum. [FOU-05](RQ-14-FOU-05-weighted-differencing.md) verifies the exact phase, endpoints and finite weighted bound in Lean.
\[
C_{N,r}(h,x)=\sum_{n=0}^{N-r-1}z_{n+r}\overline{z_n}
=S_{N-r}\bigl(h(b^r-1),x\bigr).
\]
For each fixed positive integer $H$, the van der Corput differencing inequality gives
\[
|S_N(h,x)|^2\le \frac{N+H-1}{H}
\left(N+2\sum_{r=1}^{H-1}\left(1-\frac rH\right)|C_{N,r}(h,x)|\right).
\]
Therefore, if for every fixed $h\ne0$ and every fixed $r\ge1$ one independently proves
\[
S_N\bigl(h(b^r-1),x\bigr)=o(N),
\]
then for each fixed $H$, division by $N^2$ and passage to $\limsup_N$ gives
\[
\limsup_{N\to\infty}\frac{|S_N(h,x)|^2}{N^2}\le\frac1H.
\]
Letting the auxiliary fixed integer $H\to\infty$ proves Weyl cancellation for the original fixed $h$. The order of limits matters: first $N\to\infty$ with $H$ fixed, then $H\to\infty$.

The displayed hypothesis is not a shortcut by itself. Quantified over every $h$, it is equivalent in strength to the desired Weyl conclusion: normality implies it, and van der Corput proves the converse. It is useful only when the shifted sums admit an independent arithmetic estimate. If the estimate is merely asserted because the original sequence is “lacunary,” the proof is circular or incomplete.

### What is and is not “lacunary” here

- **Metric orthogonality:** for integer frequencies $b^n$, distinctness gives exact $L^2$ orthogonality in $x$ and a square-subsequence Borel–Cantelli proof. It is explicitly almost-everywhere.
- **Pointwise Weyl sums:** at a specified $x$, distinct or geometrically growing frequencies do not force cancellation. The exact shifted frequencies are $h(b^r-1)b^n$; their sums still require an estimate at the same $x$.
- **Incomplete/prefix control:** a bound on selected $N_j$ is insufficient unless the gaps satisfy $N_{j+1}/N_j\to1$ or another explicit interpolation estimate applies. The square subsequence works because the gap is $2j+1=o(j^2)$ and each new summand has modulus one.
- **Large-sieve or general lacunary results:** a metric estimate or an estimate averaged over $x$ cannot be applied pointwise to a named constant without a separate hypothesis. No generic pointwise large-sieve estimate is invoked in this note.

## 4. Controls and the structured example

### Rational control

If $x=a/q$ is rational in lowest terms, its base-$b$ digits are eventually periodic (terminating expansions included), hence it is not normal. Directly, at frequency $h=q$, $e(hb^n x)=1$ for every $n$, so $S_N(q,x)=N$. The pointwise Weyl condition fails maximally. This also shows why a metric full-measure theorem does not cover all individual points.

### Sparse Liouville control

For fixed $b\ge2$, consider
\[
L_b=\sum_{j\ge1}b^{-j!}.
\]
Its truncation at $j!$ has denominator $b^{j!}$ and error comparable to $b^{-(j+1)!}$, so it is a Liouville number. Its base-$b$ expansion has digit $1$ at factorial positions and zeros elsewhere; along prefixes ending just before $(j+1)!$, the proportion of ones tends to zero. Thus it is not simply normal, and Weyl's criterion fails for at least one fixed frequency. The argument does not identify that frequency explicitly; it uses the fixed-base Weyl equivalence. In particular, neither irrationality nor a very strong approximation property implies cancellation.

### Stoneham check of the conditional lemma

For $x=\alpha_{b,c}$ with fixed coprime $b,c>1$, the audited RQ-01 proof gives, for every fixed nonzero frequency $m$,
\[
S_N(m,\alpha_{b,c})=O_{b,c,m}\!\left(\sqrt N\log N\right)=o(N).
\]
For each fixed pair $(h,r)$, $m=h(b^r-1)$ is fixed, so these independent number-theoretic bounds verify the correlation hypothesis; differencing recovers Weyl cancellation. This is a consistency check on the criterion, not a stronger Stoneham theorem: the RQ-01 source reconstruction already proves the needed estimates directly.

## 5. Result and exact remaining gap

The pointwise criterion that would close RQ-06 is now precise: for a named structured $x$, independently prove bounds for all fixed frequencies, either directly or for the shifted frequencies in the differencing lemma, with an error $o(N)$ valid for every sufficiently large prefix. The DEL condition is a well-established route to an almost-everywhere result, and the Stoneham example supplies one independently controlled pointwise class. However, the present task has not found a new checkable arithmetic condition covering a broader pointwise class than the already audited Bailey–Crandall family. Treating the conditional correlation identity as a new criterion would be misleading because it is equivalent to Weyl cancellation.

The exact obstacle for extension is therefore not a missing inequality but an arithmetic input: an independently verifiable estimate at a specified $x$ for sums $\sum_{n<N}e(mb^n x)$ (or the shifted frequencies), uniformly over every prefix and for each fixed $m\ne0$. Metric mean-square bounds do not supply it. RQ-06 remains open at the “new structured pointwise class” subtask.

## 6. Self-audit and sources

- Fixed $(b,x,h)$ before $N\to\infty$; auxiliary $H$ is held fixed during that limit.
- The $L^2$ proof uses distinct integer frequencies and is labelled almost-everywhere. It does not claim a bound for $\pi$, Stoneham, or any other prescribed point unless separate arithmetic estimates are supplied.
- The DEL theorem is stated for normalized exponential sums; its summability condition is $\sum_N I_N(m)/N<\infty$. Its interpolation step and slow-decay counterexample are in the local source.
- The sparse Liouville control is nonnormal by an explicit digit-density argument; the existence, not a named value, of a failing Weyl frequency follows from Weyl's criterion.
- Stoneham is only a reuse of the checked RQ-01 estimate; no independent expert review or new result is claimed.

**Primary references:** H. Weyl (1916), Satz 1, p. 315, R36; H. Davenport, P. Erdős & W. J. LeVeque (1963), Theorem 1 and proof, pp. 311–313, R31; Bailey & Crandall (2002), R11, for the Stoneham source criterion and fixed-frequency orbit estimates. Full bibliographic entries and access notes are in [REFERENCES.md](../../library/REFERENCES.md).
