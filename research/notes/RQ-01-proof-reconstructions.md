# RQ-01 — Proof reconstructions: six foundational results

[Home](../../README.md) · [RQ-00/RQ-01 log](../LOG.md) · [Theorem ledger](../THEOREM-LEDGER.md)

**Status:** local reconstructions in progress; self-audit only. The proofs below are written independently in modern notation. They are not claims to reproduce the original authors' proofs. Source access and attribution are stated theorem by theorem. No independent mathematical review or Lean verification has occurred.

## Conventions

Fix an integer base (b\ge2). For a digit sequence (x_1x_2\cdots\) and word (w\in\{0,\ldots,b-1\}^k), put

\[
C_w(N)=\#\{0\le n<N:(x_{n+1},\ldots,x_{n+k})=w\}.
\]

Thus overlapping occurrences are counted, and the last (k-1) starts may use digits beyond the first (N) digits. Replacing this convention by counts wholly contained in the prefix changes a count by at most (k-1), hence leaves each fixed-(k) limit unchanged. All limits below keep (b,k,w) fixed before (N\to\infty).

## 1. Borel's normal number theorem

### Statement and source status

For Lebesgue-almost every (x\in[0,1)), (x) is normal in every integer base (b\ge2). Here normal means (C_w(N)/N\to b^{-k}) for every (k\ge1) and every length-(k) word (w). This is the established theorem introduced by É. Borel, “Les probabilités dénombrables et leurs applications arithmétiques” (1909), *Rendiconti del Circolo Matematico di Palermo* 27, 247–271, DOI 10.1007/BF03019651 [R04]. The original article is confirmed bibliographically; its full text and original proof have not been inspected in this session. The proof here is the modern strong-law proof, not an attribution of that proof to Borel.

### Proof

Let (X\) be uniform on ([0,1)), and let (D_j(X)) be its (j\)-th base-(b) digit, using the expansion not eventually equal to (b-1). For any (m\ge1) and digits (a_1,\ldots,a_m),
\[
\mathbb P(D_1=a_1,\ldots,D_m=a_m)=b^{-m},
\]
because this digit cylinder is a half-open interval of length (b^{-m}). Marginalizing gives that any finite subcollection of distinct digit coordinates is independent and uniform on the (b) symbols. (The countable set of expansion endpoints has measure zero and does not affect these identities.)

Fix (k,w), and a residue (r\in\{0,\ldots,k-1\}). For (j\ge0), let (Y_j^{(r)}) indicate that (w) begins at position (r+jk+1). The (k)-digit windows tested by distinct (Y_j^{(r)}) are disjoint. Hence these indicators are independent Bernoulli random variables of common mean (p=b^{-k}). By the strong law,
\[
\frac1J\sum_{j=0}^{J-1}Y_j^{(r)}\longrightarrow p\quad\text{almost surely}.
\]
Among the first (N) starting positions, the number (J_r(N)) in residue class (r) satisfies (J_r(N)/N\to1/k). Therefore
\[
\frac{C_w(N)}N=\sum_{r=0}^{k-1}\frac{J_r(N)}N\left(\frac1{J_r(N)}\sum_{j<J_r(N)}Y_j^{(r)}\right)\longrightarrow\sum_{r=0}^{k-1}\frac1k p=p
\]
almost surely. There are countably many triples ((b,k,w)). Intersecting their probability-one events still gives an event of probability one, proving simultaneous normality in every integer base.

### Scope, checks, and extensions

- This is a metric theorem: it does not imply normality of any prescribed constant, including \(\pi\). A countable set of named constants can lie in the null exceptional set.
- Fixed-block independence is obtained only after splitting starts into (k) residue classes; the overlapping indicators in the original sequence are not independent.
- Rational expansions are eventually periodic and therefore not fully normal. This is consistent with, but not needed for, the measure-one assertion.
- A finite-prefix test, irrationality, or transcendence does not substitute for the almost-sure limiting argument.
- The same cylinder argument works for any finite alphabet with a fixed positive product distribution; it then gives the corresponding typical frequencies, not necessarily normality in the equal-symbol sense.

**Proof audit:** all bases/words form a countable family; each application of the strong law is to a fixed independent identically distributed Bernoulli sequence; combining residue classes is a finite sum. The original Borel proof and its precise historical formulation remain unaudited.

## 2. Wall's equidistribution characterization

### Statement and source status

For fixed integer (b\ge2) and (x\in\mathbb R), (x) is normal to base (b) if and only if the sequence \(\{b^n x\}_{n\ge0}\) is uniformly distributed modulo one. The standard attribution is D. D. Wall, *Normal numbers*, Ph.D. thesis, University of California, Berkeley (1949). The thesis record was located; no full text was available in this search. A detailed modern treatment is Y. Bugeaud, *Distribution Modulo One and Diophantine Approximation* (2012), §4.3, especially Theorem 4.14 [R02]; full chapter PDF was accessible. The proof below is a direct reconstruction.

### Proof

Write (T_b(t)=\{bt\}), and let (x=0.x_1x_2\cdots\) in base (b). For a word (w=(w_1,\ldots,w_k)), let (m=\sum_{j=1}^k w_jb^{k-j}) and (I_w=[m/b^k,(m+1)/b^k)). The digit-shift identity gives
\[
(x_{n+1},\ldots,x_{n+k})=w\quad\Longleftrightarrow\quad T_b^n(x)\in I_w.
\]
Consequently (C_w(N)/N) is exactly the empirical frequency of the orbit points in (I_w).

If the orbit is uniformly distributed, the frequency in every interval (I_w) tends to its length (b^{-k}), so (x) is normal.

Conversely suppose (x) is normal. Fix any interval (I=[u,v)\subseteq[0,1)) and an integer (q\ge1). The union (U_q) of all base-(b) intervals of level (q) wholly contained in (I) and the union (V_q) of all level-(q) intervals meeting (I) satisfy (U_q\subseteq I\subseteq V_q). Their lengths differ from (v-u) by at most (2b^{-q}), since at most two grid cells meet the endpoints. Each is a finite disjoint union of level-(q) intervals, whose orbit frequencies converge by normality. Thus
\[
v-u-2b^{-q}\le\liminf_{N\to\infty}\frac1N\#\{n<N:T_b^n(x)\in I\}
\le\limsup_{N\to\infty}\frac1N\#\{n<N:T_b^n(x)\in I\}\le v-u+2b^{-q}.
\]
Letting (q\to\infty) proves convergence to (v-u), i.e. uniform distribution.

### Scope and checks

The base is fixed. The argument does not claim uniformity in (b). Half-open radix intervals match the canonical digit convention, including terminating expansions. A rational orbit is periodic and cannot be uniformly distributed; this is an elementary obstruction, not a converse for all nonnormal irrationals.

## 3. Weyl's criterion

### Statement

For any sequence (t_n\in\mathbb R), it is uniformly distributed modulo one if and only if, for every nonzero integer (h),
\[
\frac1N\sum_{n=0}^{N-1}e^{2\pi i h t_n}\longrightarrow0.
\]
This is the classical Weyl criterion. The primary source is H. Weyl, “Über die Gleichverteilung von Zahlen mod. Eins” (1916), *Mathematische Annalen* 77(3), 313–352, DOI 10.1007/BF01475864 [R36]; a full scan was located but not audited line-by-line. Kuipers–Niederreiter, *Uniform Distribution of Sequences* (1974), Chapter 1 [R05] is a standard reference. The proof below is reconstructed. A related full-text theorem by Davenport, Erdős, and LeVeque (1963) [R31] concerns an almost-everywhere metric criterion and is not the pointwise Weyl criterion.

### Proof

Let \(\mu_N=N^{-1}\sum_{n<N}\delta_{\{t_n\}}\) be the empirical probability measures on the circle.

Suppose first that the sequence is uniformly distributed. For every continuous periodic (f), uniform continuity allows approximation by step functions on finitely many intervals. The interval-frequency definition implies \(\int f\,d\mu_N\to\int_0^1f(t)\,dt\). Apply this to (f(t)=e^{2\pi iht}), whose integral is zero for (h\ne0).

Conversely, assume the exponential averages tend to zero for every (h\ne0). For a trigonometric polynomial (P(t)=\sum_{|h|\le H}c_he^{2\pi iht}), linearity gives
\[
\int P\,d\mu_N\longrightarrow c_0=\int_0^1P(t)\,dt.
\]
Trigonometric polynomials are uniformly dense in continuous periodic functions (for instance by the Stone–Weierstrass theorem, or Fejér approximation). Since each \(\mu_N\) is a probability measure, uniform approximation implies the same convergence for every continuous periodic (f).

Finally fix an interval (I=[u,v)\) on the circle. For any \(\eta>0\), choose continuous periodic functions (f_-,f_+\) with (0\le f_-\le\mathbf1_I\le f_+\le1), whose integrals differ from (v-u) by at most (\eta); make the transitions only in neighborhoods of the two endpoints of total length less than \(\eta\). Then
\[
\int f_-\,d\mu_N\le\mu_N(I)\le\int f_+\,d\mu_N.
\]
Taking lower and upper limits and using continuous-function convergence bounds them between (v-u-\eta) and (v-u+\eta). Let \(\eta\downarrow0\). This proves the interval-frequency definition of uniform distribution.

### Scope and counterexamples

The condition is pointwise and requires every fixed nonzero integer (h); a finite set of frequencies is insufficient. For a rational (t_n=\{n\alpha\}\), the exponential sums need not tend to zero for all (h), reflecting periodicity. Weyl's criterion is an equivalence, not an estimate that supplies cancellation for a prescribed sequence.

## 4. Piatetski–Shapiro (Pyatetskii–Shapiro) normality criterion

### Precise statement and attribution

For fixed (b\ge2), a digit sequence is normal if and only if there is one finite constant (C>0), independent of word length (k) and word (w), such that
\[
\limsup_{N\to\infty} C_w(N)/N\le Cb^{-k}\quad\text{for every }k\ge1,\ w\in\{0,\ldots,b-1\}^k.
\]
The forward implication holds with (C=1). The reverse implication is commonly called the Piatetski–Shapiro criterion or hot-spot lemma. Bugeaud (2012), Theorem 4.6, attributes the result independently to I. I. Piatetski-Shapiro (1951); see also the original-reference entry [R33] and Bugeaud §4.1 [R02]. Bugeaud's full chapter was accessible and gives a longer combinatorial proof. The short entropy proof below is an independent modern reconstruction, contingent on standard entropy facts proved here.

### Supporting facts

Let \(\Sigma_b=\{0,\ldots,b-1\}^{\mathbb N}\), let \(S\) be the left shift, and let \(\mu\) be the uniform Bernoulli measure. A cylinder ([w]\) has \(\mu([w])=b^{-|w|}\). For a sequence \(x\), define its empirical orbit measures \(\nu_N=N^{-1}\sum_{n<N}\delta_{S^n x}\). The space \(\Sigma_b\) is compact metrizable, so every sequence \(\nu_{N_j}\) has a weakly convergent subsequence. Every such limit \(\nu\) is shift invariant: for continuous (f\),
\[
\left|\int(f\circ S-f)\,d\nu_N\right|=|f(S^Nx)-f(x)|/N\le2\|f\|_\infty/N.
\]
Cylinders are clopen, so weak convergence gives \(\nu([w])=\lim_j C_w(N_j)/N_j\).

For a stationary finite-alphabet process let (H_k=-\sum_{|w|=k}\nu([w])\log\nu([w])\). The entropy rate (h=\lim_k H_k/k\) exists by subadditivity. If (h=\log b), then the process is uniform Bernoulli: writing (X_i) for coordinate variables,
\[
H_k=\sum_{i=1}^k H(X_i\mid X_1,\ldots,X_{i-1}).
\]
Stationarity makes these conditional entropies a nonincreasing sequence bounded above by \(\log b\); if their Cesàro means tend to \(\log b\), every term equals \(\log b\). A distribution on (b) symbols has entropy at most \(\log b\), with equality only for the uniform distribution. Thus each next symbol is uniform conditional on its entire past; iterating conditional probabilities shows all finite cylinders have mass (b^{-k}). Hence \(\nu=\mu\).

### Proof

Assume the displayed uniform bound. Take any subsequential weak limit \(\nu\) of \(\nu_N\). For every word (w) of length (k),
\[
\nu([w])\le Cb^{-k}.
\]
Therefore, whenever \(\nu([w])>0\),
\(-\log\nu([w])\ge k\log b-\log C\). Summing against \(\nu([w])\) yields
\[
H_k\ge k\log b-\log C.
\]
The entropy rate is consequently (h\ge\log b). But a process on (b) symbols has entropy rate at most \(\log b\); hence (h=\log b), and the supporting fact proves \(\nu=\mu\). Every convergent subsequence of empirical measures has the same limit \(\mu\). Compactness then implies the full sequence \(\nu_N\to\mu\): otherwise a subsequence staying outside some weak neighborhood of \(\mu\) would have a further convergent subsequence with a different limit. In particular, for every cylinder ([w]),
\[
C_w(N)/N=\nu_N([w])\longrightarrow\mu([w])=b^{-k},
\]
so the sequence is normal.

### Limitations and variants

The same (C) must work for all (k,w). If (C) is allowed to depend arbitrarily on (k), the entropy lower bound becomes (H_k\ge k\log b-\log C_k), which need not force maximal entropy when \(\log C_k\) is proportional to (k). A stronger literature variant allows (C_k=b^{o(k)}); verify its exact all-prefix formulation before using it (see [R34]). The criterion controls a sequence only through a uniform upper bound on all cylinder frequencies; it is not itself an arithmetic method for proving those bounds.

**Proof audit:** compactness and cylinder continuity handle subsequences; stationarity follows from the telescoping identity; the entropy lower bound uses the same (C) at every length; maximal entropy uniqueness is justified by conditional entropy. This is not the longer proof printed by Bugeaud and is not the original 1951 proof.

## 5. Champernowne's construction

### Statement and source status

For every integer (b\ge2), concatenate the ordinary base-(b) representations of (1,2,3,\ldots):
\[
C_b=0.(1)_b(2)_b(3)_b\cdots.
\]
Then (C_b) is normal to base (b). D. G. Champernowne proved the decimal case in “The Construction of Decimals Normal in the Scale of Ten” (1933), *Journal of the London Mathematical Society* s1-8(4), 254–260, DOI 10.1112/jlms/s1-8.4.254 [R06]. The original is publisher-hosted; only its bibliographic record and accessible first-page/excerpt were inspected here, not all seven pages. The base-(b) generalization follows from the proof of Copeland–Erdős below.

### Proof as a corollary of the reconstructed Copeland–Erdős theorem

The sequence (a_n=n) is strictly increasing and its counting function is (A(X)=\lfloor X\rfloor). For every fixed (0<\theta<1), \(\lfloor X\rfloor\ge X^\theta\) for all sufficiently large (X\). Thus it meets the Copeland–Erdős hypothesis. The theorem proved in §6 implies that the concatenation of (1,2,3,\ldots) is normal in base (b). This is a complete proof contingent on §6; it does not reproduce Champernowne's own proof.

### Scope and counterexamples

The usual convention omits leading zeroes. Adding a leading zero to every integer is a different concatenation; the proof's length and boundary estimates must be rechecked. The proof handles arbitrary prefixes by controlling the unfinished final integer, not just endpoints after complete integers. The construction gives a computable normal number, but says nothing about its normality in another base.

## 6. Copeland–Erdős theorem

### Statement and source status

Let (a_1<a_2<\cdots) be strictly increasing positive integers. Fix (b\ge2), and concatenate their ordinary base-(b) representations without leading zeroes. If for every \(\theta<1\),
\[
A(X):=\#\{n:a_n\le X\}\ge X^\theta
\]
for all sufficiently large (X) (the threshold may depend on \(\theta\)), then the concatenation is normal to base (b). Copeland and Erdős proved this in “Note on normal numbers” (1946), *Bulletin of the American Mathematical Society* 52, 857–860, DOI 10.1090/S0002-9904-1946-08657-7 [R07]. Their author-hosted three-page scan is accessible in full. Their paper states the theorem and gives the single-digit exceptional-count argument; it describes the fixed-(k) extension as an outline. The proof below supplies that extension and arbitrary-prefix interpolation independently.

### Lemma: exponentially few exceptional (m)-digit strings

Fix (k,w,\varepsilon>0). Among all length-(m) strings over (b) symbols, call a string exceptional if its internal overlapping count (S) satisfies (|S-b^{-k}(m-k+1)|\ge\varepsilon m). For all sufficiently large (m), the number of exceptional strings is at most
\[
2k\,b^m\exp\!\left(-\frac{2\varepsilon^2m}{k^2}\right)
=2k\,b^{(1-\delta)m},\qquad \delta=\frac{2\varepsilon^2}{k^2\log b},
\]
The frequency on a nonexceptional string differs from (b^{-k}) by at most (\varepsilon m/(m-k+1)), which tends to (\varepsilon) for fixed (k). Leading-zero restrictions only select a subset of strings, so the same upper bound applies to exceptional ordinary (m)-digit integers.

**Proof.** Choose a uniformly random length-(m) string. For each start (i\le m-k+1), the indicator (Y_i) that (w) occurs there has mean (p=b^{-k}). Partition starts into their (k) residue classes modulo (k). Within each class, the tested windows are disjoint, so its indicators are independent Bernoulli((p)). Let (S_r) be the sum in class (r), and let (q_r) be the number of starts in it. If (|\sum_r S_r-p(m-k+1)|\ge\varepsilon m), then for some (r), (|S_r-pq_r|\ge\varepsilon m/k). Hoeffding's inequality gives
\[
\Pr(|S_r-pq_r|\ge\varepsilon m/k)\le2\exp\left(-2\frac{(\varepsilon m/k)^2}{q_r}\right)\le2\exp(-2\varepsilon^2m/k^2),
\]
since (q_r\le m). The union bound over (k) classes gives the probability estimate. Multiplication by the (b^m) equally likely strings gives the count.

### Proof of the theorem at complete-integer endpoints

Fix (k,w), and take arbitrarily small \(\varepsilon>0\) such that the lemma gives \(0<\delta<1\). Choose constants \(1-\delta<\gamma<\theta<1\). For large \(X\), the number of exceptional integers \(n\le X\), across all digit lengths, is
\[
O\!\left(\sum_{m\le\lfloor\log_bX\rfloor}b^{(1-\delta)m}\right)=O(X^{1-\delta}).
\]
At most (X^\gamma) positive integers are below (X^\gamma), while (A(X)\ge X^\theta). Hence at least (X^\theta-X^\gamma\ge\tfrac12X^\theta) selected integers (a_n\le X) are at least (X^\gamma), for large (X). Their total digit length is at least (cX^\theta\log X) for a constant (c>0). The total length of selected exceptional integers is at most
\[
O(X^{1-\delta}\log X)=o(X^\theta\log X),
\]
because \(1-\delta<\theta\). Thus exceptional selected terms have vanishing proportion of the concatenated digits. On every nonexceptional term of length (m\), the internal count differs from (b^{-k}m) by at most \(\varepsilon m+O(k)\); the (O(k)) accommodates the (m-k+1) eligible internal starts. Summing over terms gives total internal-count error at most \(\varepsilon\) times the total number of digits plus a term negligible relative to that length. The (O(k)) starts crossing each concatenation boundary contribute at most (kA(X)). Since the sequence is strictly increasing, (a_n\ge n), and the total digit length of its first (n) terms is at least \(\sum_{j\le n}\lfloor\log_bj\rfloor\asymp n\log n\); therefore boundary starts have zero limiting proportion. Letting \(\varepsilon\downarrow0\) proves the desired frequency at complete-term endpoints.

### Arbitrary prefixes

Let a prefix stop inside the base-(b) representation of (a_n). The added partial term changes any fixed-word count and the digit length by at most (O(\ell_b(a_n)+k)). At (X=a_n), (A(X)=n\). Taking any fixed \(\theta\in(0,1)\), the density hypothesis gives (n\ge a_n^\theta) for all large (n), so \(\ell_b(a_n)=O(\log n)\). The preceding terms have total length at least \(\sum_{j<n}\lfloor\log_bj\rfloor\asymp n\log n\). Hence the unfinished term and its boundary effect are negligible relative to the prefix length. The endpoint limit therefore interpolates to every digit-prefix length (N\to\infty). Since (k,w) were arbitrary but fixed, the concatenation is normal.

### Consequences, limitations, and controls

- For primes, the prime number theorem gives (A(X)\sim X/\log X\), which satisfies the hypothesis for every fixed \(\theta<1\); hence the concatenation of primes is normal in base (b).
- Growth close to (X^1) is sufficient but not necessary. The theorem is a sufficient density criterion, not a characterization.
- The proof depends on selecting a positive proportion (on a power scale) of the integers from each large range and on exponentially few bad fixed-length strings. It does not apply directly to polynomial-value sequences of degree at least two, whose counting function is only about (X^{1/d}); those require stronger arithmetic input.
- Sparse or digit-biased sequences can fail normality even when their terms grow rapidly; growth alone is not the hypothesis.
- Overlap dependence is handled by residue classes. The argument is fixed-(k): constants may depend on (b,k,w,\varepsilon), which is sufficient because normality quantifies one fixed word at a time.

**Proof audit:** the concentration exponent is uniform over all (m) after fixing (b,k,\varepsilon); the geometric sum handles all lengths; γ and θ are chosen in the correct order; exceptional *digit length*, not merely exceptional count, is negligible; concatenation boundaries and the unfinished final integer are controlled. This proof reconstructs the result and fills a step abbreviated in the original article; it is a local derivation pending independent review.

## Mechanism comparison

| Result | Main mechanism | Uniformity needed | Prefix issue |
|---|---|---|---|
| Borel | product measure + SLLN | countably many fixed bases/words | all (N) from SLLN |
| Wall | radix cylinders approximate intervals | fixed base; then mesh (b^{-q}\to0) | squeeze at arbitrary (N) |
| Weyl | Fourier characters + continuous approximation | every fixed (h\ne0) | weak convergence of empirical measures |
| Piatetski–Shapiro | cylinder upper bounds force maximal entropy | one (C) for all words and lengths | all subsequential empirical limits |
| Champernowne | Copeland–Erdős criterion | fixed word; density (A(X)\ge X^\theta) | included in CE interpolation |
| Copeland–Erdős | concentration + density dominates exceptions | constants may depend on fixed word | boundary and unfinished-term bounds |

## Remaining verification items

1. Independently check the entropy reconstruction of Piatetski–Shapiro, especially the stationary conditional-entropy argument.
2. Compare the Copeland–Erdős interpolation and concentration proof line by line with the original paper and a standard modern source; no independent reviewer has checked it.
3. Locate and inspect the complete original Borel and Wall texts, if digitized and accessible; otherwise preserve the access limitation.
4. Verify the exact bibliographic entry and stronger (C_k=b^{o(k)}) variant in [R33–R34].
5. Formalize foundational definitions and tractable lemmas in Lean only after the textual audit; no formalization or build is represented as complete here.
