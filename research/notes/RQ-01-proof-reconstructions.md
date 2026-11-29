# RQ-01 — Proof reconstructions: six foundational results

[Home](../../README.md) · [RQ-00/RQ-01 log](../LOG.md) · [Theorem ledger](../THEOREM-LEDGER.md)

**Status:** local proof reconstructions, with independent review status recorded in the [mechanism comparison](RQ-01-proof-mechanisms.md). The proofs below are written independently in modern notation. They are not claims to reproduce the original authors' proofs. Source access and attribution are stated theorem by theorem. Lean verification currently covers foundational definitions and finite-count lemmas.

## Conventions

Fix an integer base (b\ge2). For a digit sequence (x_1x_2\cdots\) and word (w\in\{0,\ldots,b-1\}^k), put

\[
C_w(N)=\#\{0\le n<N:(x_{n+1},\ldots,x_{n+k})=w\}.
\]

Thus overlapping occurrences are counted, and the last (k-1) starts may use digits beyond the first (N) digits. Replacing this convention by counts wholly contained in the prefix changes a count by at most (k-1), hence leaves each fixed-(k) limit unchanged. All limits below keep (b,k,w) fixed before (N\to\infty).

## 1. Borel's normal number theorem

### Statement and source status

For Lebesgue-almost every (x\in[0,1)), (x) is normal in every integer base (b\ge2). Here normal means (C_w(N)/N\to b^{-k}) for every (k\ge1) and every length-(k) word (w). This is the established theorem introduced by É. Borel, “Les probabilités dénombrables et leurs applications arithmétiques” (1909), *Rendiconti del Circolo Matematico di Palermo* 27, 247–271, DOI 10.1007/BF03019651 [R04]. In the supplied complete primary scan, Borel states simple normality and the probability-one digit-frequency conclusion on printed p. 260; p. 261 states the fixed-block characterization, full normality, and absolute-normality probability-one conclusion. His explicit construction begins on pp. 261–262. The proof here is a modern strong-law reconstruction, not an attribution of that argument to Borel; his historical probability derivation is not reconstructed line by line.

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

**Proof audit:** all bases/words form a countable family; each application of the strong law is to a fixed independent identically distributed Bernoulli sequence; combining residue classes is a finite sum. Source audit: the original paper states the result at the pages above, but this modern SLLN proof is not Borel's proof. The historical derivation is not reconstructed line by line.

### Fourier proof of the same metric theorem

For fixed $b\ge2$ and nonzero $h\in\mathbb Z$, let $S_N(x)=\sum_{n<N}\exp(2\pi i h b^nx)$. For Lebesgue measure on $[0,1)$ the frequencies $hb^n$ are distinct integers. Orthogonality gives
$$
\int_0^1|S_N(x)|^2\,dx=N.
$$
For any $\varepsilon>0$, Markov's inequality gives $\lambda\{|S_{j^2}|>\varepsilon j^2\}\le\varepsilon^{-2}j^{-2}$. The sum over $j$ converges. By the first Borel–Cantelli lemma, intersecting over $\varepsilon=1,1/2,1/3,\ldots$ gives $S_{j^2}(x)/j^2\to0$ on a set of full measure. Independence of these exceptional events is unnecessary.

If $j^2\le N<(j+1)^2$, then
$$
\frac{|S_N(x)|}{N}\le\frac{|S_{j^2}(x)|}{j^2}+\frac{2j+1}{j^2}.
$$
The interpolated limit holds for every prefix on the same full-measure set. The countable intersection over $(b,h)$ has full measure. Weyl's criterion (§3) and the radix-cylinder characterization (§2) then give absolute normality. This is a modern Fourier proof. The pointwise conclusion is for each $x$ in that full-measure set.

## 2. Wall's equidistribution characterization

### Statement and source status

For fixed integer (b\ge2) and (x\in\mathbb R), (x) is normal to base (b) if and only if the sequence \(\{b^n x\}_{n\ge0}\) is uniformly distributed modulo one. The standard attribution is D. D. Wall, *Normal numbers*, Ph.D. thesis, University of California, Berkeley (1949). The thesis is deferred. Maxfield [R10], Theorem 5 and its footnote on p. 193, give the one-dimensional equivalence and credit Wall. A detailed modern treatment is Y. Bugeaud, *Distribution Modulo One and Diophantine Approximation* (2012), Theorem 4.14, §4.3 [R02]; the chapter PDF was read. The exact theorem number is verified in this secondary source; no original thesis page is claimed. The proof below is a direct reconstruction.

### Proof

Write $T_b(t)=\{bt\}$. Replacing $x$ by its fractional part leaves the orbit and digit frequencies unchanged. Write $x=0.x_1x_2\cdots$ in the canonical base-$b$ expansion. For a word (w=(w_1,\ldots,w_k)), let (m=\sum_{j=1}^k w_jb^{k-j}) and (I_w=[m/b^k,(m+1)/b^k)). The digit-shift identity gives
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

The base is fixed. The argument does not claim uniformity in (b). Half-open radix intervals match the canonical digit convention, including terminating expansions. A rational orbit is eventually periodic and cannot be uniformly distributed; this is an elementary obstruction, not a converse for all nonnormal irrationals. A natural extension is the same cylinder-grid argument for any expanding radix map with a generating partition whose mesh tends to zero; the exact endpoint and cylinder correspondence would need to be supplied for that system.

**Proof audit:** the digit-shift identity identifies each length-(k) cylinder with one half-open interval of length (b^{-k}); the forward implication applies equidistribution to those intervals. For the reverse implication, at fixed mesh level (q), only the at most two cells meeting the endpoints are undecided, giving an error at most (2b^{-q}); first take the orbit limit with (q) fixed, then let (q\to\infty). No joint limit or uniform-in-base assertion is used. This is a local reconstruction rather than a transcription of Wall's thesis.

## 3. Weyl's criterion

### Statement

For any sequence (t_n\in\mathbb R), it is uniformly distributed modulo one if and only if, for every nonzero integer (h),
\[
\frac1N\sum_{n=0}^{N-1}e^{2\pi i h t_n}\longrightarrow0.
\]
This is the classical Weyl criterion. The primary source is H. Weyl, “Über die Gleichverteilung von Zahlen mod. Eins” (1916), *Mathematische Annalen* 77(3), 313–352, DOI 10.1007/BF01475864 [R36]. Satz 1 and its proof were checked directly in the supplied full scan on printed p. 315. Weyl assumes the Fourier limit for every fixed integer m≠0, obtains the criterion using trigonometric approximation, and extends from continuous to piecewise-continuous test functions. Kuipers–Niederreiter, *Uniform Distribution of Sequences* (1974), Chapter 1 [R05] is a standard reference. The proof below is reconstructed. Davenport–Erdős–LeVeque (1963), Theorem 1 [R31], is a separate almost-everywhere metric criterion, not the pointwise Weyl criterion.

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

The condition is pointwise and requires every fixed nonzero integer (h); a finite set of frequencies is insufficient. For example, let (t_n) cycle through the (q) points (j/q), (0≤j<q). For every tested frequency (0<|h|<q), its average is zero, while the sequence is supported on a finite set and is not uniformly distributed. For rational α, the orbit ({nα}) is periodic and also fails the full criterion. Weyl's criterion is an equivalence, not an estimate that supplies cancellation for a prescribed sequence.

A standard higher-dimensional analogue on the torus tests every fixed nonzero frequency vector in (Z^d); it is a possible extension of this proof, not a theorem formalized or source-audited here.

**Proof audit:** empirical measures have total mass one, so uniform approximation controls integral errors by the sup norm. Fejér/Stone–Weierstrass approximation supplies all continuous periodic tests from the characters. For the final interval step, continuous majorants/minorants can be chosen with transitions in neighborhoods of arbitrarily small total length; this yields upper and lower limits before the neighborhood size tends to zero. The condition is for every fixed (h≠0), with no uniformity in (h). Primary-source check: Weyl's Satz 1 on p. 315 directly states the sufficient Fourier condition and proves it through finite trigonometric sums, uniform approximation of continuous functions, and approximation of piecewise-continuous indicators; the local proof modernizes that route.

## 4. Piatetski–Shapiro (Pyatetskii–Shapiro) normality criterion

### Precise statement and attribution

For fixed (b\ge2), a digit sequence is normal if and only if there is one finite constant (C>0), independent of word length (k) and word (w), such that
\[
\limsup_{N\to\infty} C_w(N)/N\le Cb^{-k}\quad\text{for every }k\ge1,\ w\in\{0,\ldots,b-1\}^k.
\]
The forward implication holds with (C=1). The reverse implication is commonly called the Piatetski–Shapiro criterion or hot-spot lemma. In his 1951 primary paper, Piatetski-Shapiro's Theorem II (printed p. 52) assumes one constant (c) such that for every interval (Δ) on the circle,
\[
\limsup_{\nu\to\infty}\frac{P_\nu(\Delta;\alpha)}{\nu+1}\le c|\Delta|,
\]
where (P_ν) counts (0≤j≤ν) with ({αq^j}∈Δ), and concludes uniform distribution of ({αq^j}). The interval hypothesis specializes to the displayed block bound by taking radix intervals, with the same constant for every word and length. The entropy argument below separately proves sufficiency of the block bound. The original theorem and proof were read in the Math-Net full-text scan [R33]. Bugeaud (2012), Theorem 4.6 (printed p. 83), gives the block-frequency formulation and Lemma 4.7 (pp. 83–84) a concentration estimate in its proof [R34]. The entropy proof below is a local modern reconstruction, not a transcription of either cited proof.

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
The conditional entropy of $X_{i+1}$ given $X_1,\ldots,X_i$ is at most its conditional entropy given $X_2,\ldots,X_i$, which equals the preceding term by stationarity. Each term is bounded above by $\log b$; if their Cesàro means tend to \(\log b\), every term equals \(\log b\). A distribution on (b) symbols has entropy at most \(\log b\), with equality only for the uniform distribution. Thus each next symbol is uniform conditional on every positive-probability finite past; iterating conditional probabilities shows all finite cylinders have mass (b^{-k}). Hence \(\nu=\mu\).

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

The same (C) must work for all (k,w). If it is allowed to depend arbitrarily on (k), the conclusion can fail: in base 2 the periodic sequence (010101…) has frequency (1/2) for the word (0101), whose expected frequency is (1/16), and the ratios for recurring length-(k) words grow exponentially with (k). Thus no single constant works, while finite constants depending on (k) do. Bailey–Misiurewicz's *A strong hot spot theorem* (2006) gives a stronger reformulation: Theorem 1.1 gives a uniform upper bound over every interval, and Theorems 3.4–3.5 strengthen the converse by locating a point with arbitrarily dense small-cylinder visits [R37]. The [1957 primary-source audit](RQ-00-piatetski-shapiro-1957-proof-audit.md) reconstructs the sharp gauge criterion [R40]. The criterion is a sufficient distribution test, not an arithmetic method for proving its hypotheses.

**Proof audit:** compactness and cylinder continuity handle subsequences; stationarity follows from the telescoping identity; the entropy lower bound uses the same (C) at every length; maximal entropy uniqueness is justified by conditional entropy. This is not the longer proof printed by Bugeaud and is not the original 1951 proof.

## 5. Champernowne's construction

### Statement and source status

For every integer (b\ge2), concatenate the ordinary base-(b) representations of (1,2,3,\ldots):
\[
C_b=0.(1)_b(2)_b(3)_b\cdots.
\]
Then (C_b) is normal to base (b). D. G. Champernowne proved the decimal case in “The Construction of Decimals Normal in the Scale of Ten” (1933), *Journal of the London Mathematical Society* s1-8(4), 254–260, DOI 10.1112/jlms/s1-8.4.254 [R06]. The supplied complete scan has Theorem I and proof on pp. 255–258, Theorem II's repeated-block proof on p. 259, and Theorem III and its proof on pp. 259–260. The local Copeland–Erdős route below is a distinct derivation, not a reconstruction of Champernowne's proof. The base-(b) generalization follows from the proof of Copeland–Erdős below.

### Direct proof by digit positions

Fix a base $b$, word length $k$, and word $w$ with numeric value $u$. For ordinary numerals in a contiguous run of $A$ integers of digit length $m\ge k$, the occurrence at the position with $s$ digits to its right is detected by $\lfloor n/b^s\rfloor\bmod b^k=u$, for $0\le s\le m-k$. This indicator in the integer $n$ has period $b^{s+k}$, with exactly $b^s$ hits per period. On any run of $A$ integers its count differs from $A b^{-k}$ by at most one period length, since full periods cancel and the remaining interval contains fewer than $b^{s+k}$ integers. Summing this error over $s$ gives at most $\sum_{s=0}^{m-k}b^{s+k}=O_b(b^m)$. This remains valid at the leading position because the run already consists of $m$-digit numbers.

Let a digit prefix of $C_b$ end inside or immediately after an $M$-digit integer. Its completed numerals at each digit length form a contiguous run. They contribute total internal-count error $O_b(b^M)$ against the expected count on the eligible internal starts, by summing the geometric bounds for lengths at most $M$. Short numerals of length less than $k$ have no eligible starts. Comparing with the expected count on *all* starts costs $O(k)$ per numeral, because at most $k-1$ starts in each numeral extend beyond its end, and ignoring the unfinished numeral costs $O(M+k)$. There are at most $b^M$ numerals and, for $M\ge2$, the prefix contains the full $(M-1)$-digit run of length $(M-1)(b-1)b^{M-2}$. Hence the error divided by the prefix length tends to zero as $M\to\infty$. All parameters except the prefix length are fixed. This direct counting proof is a modern derivation alongside the corollary route below.

### Proof as a corollary of the reconstructed Copeland–Erdős theorem

The sequence (a_n=n) is strictly increasing and its counting function is (A(X)=\lfloor X\rfloor). For every fixed (0<\theta<1), \(\lfloor X\rfloor\ge X^\theta\) for all sufficiently large (X\). Thus it meets the Copeland–Erdős hypothesis. The theorem proved in §6 implies that the concatenation of (1,2,3,\ldots) is normal in base (b). This is a complete proof contingent on §6; it does not reproduce Champernowne's own proof.

### Scope and counterexamples

The usual convention omits leading zeroes. The theorem here is specifically a base-(b) statement; it does not show normality in another base. As a contrast showing that concatenation itself is not enough, concatenating the base-(b) expansions of (b,b²,b³,…) gives a digit string with zero density tending to one, hence a nonnormal number. The proof handles arbitrary prefixes by controlling the unfinished final integer, not just endpoints after complete integers. The two arguments here prove the result in every integer base.

**Proof audit:** in the direct argument the full preceding digit band controls the denominator even at the start of a new band. The corollary separately checks the cumulative density and uses the all-prefix bound of §6. The seven-page primary scan was available and the theorem pages were checked.

## 6. Copeland–Erdős theorem

### Statement and source status

Let (a_1<a_2<\cdots) be strictly increasing positive integers. Fix (b\ge2), and concatenate their ordinary base-(b) representations without leading zeroes. If for every \(\theta<1\),
\[
A(X):=\#\{n:a_n\le X\}\ge X^\theta
\]
for all sufficiently large (X) (the threshold may depend on \(\theta\)), then the concatenation is normal to base (b). Copeland and Erdős proved this in “Note on normal numbers” (1946), *Bulletin of the American Mathematical Society* 52, 857–860, DOI 10.1090/S0002-9904-1946-08657-7 [R07]. Their four-page primary scan is accessible in full. Their paper states the theorem and gives the single-digit exceptional-count argument; it describes the fixed-(k) extension as an outline. The proof below supplies that extension and arbitrary-prefix interpolation independently. The only concentration inequality invoked below is Hoeffding (1963), Theorem 2, p. 16 [R38]; its independent bounded-variable hypothesis is met within each residue class.

### Lemma: exponentially few exceptional (m)-digit strings

Fix (k,w,\varepsilon>0). Among all length-(m) strings over (b) symbols, call a string exceptional if its internal overlapping count (S) satisfies (|S-b^{-k}(m-k+1)|\ge\varepsilon m). For all sufficiently large (m), the number of exceptional strings is at most
\[
2k\,b^m\exp\!\left(-\frac{2\varepsilon^2m}{k^2}\right)
=2k\,b^{(1-\delta)m},\qquad \delta=\frac{2\varepsilon^2}{k^2\log b},
\]
The frequency on a nonexceptional string differs from (b^{-k}) by at most (\varepsilon m/(m-k+1)), whose upper bound tends to $\varepsilon$ for fixed $k$. Leading-zero restrictions only select a subset of strings, so the same upper bound applies to exceptional ordinary (m)-digit integers.

**Proof.** Choose a uniformly random length-(m) string. For each start (i\le m-k+1), the indicator (Y_i) that (w) occurs there has mean (p=b^{-k}). Partition starts into their (k) residue classes modulo (k). Within each class, the tested windows are disjoint, so its indicators are independent Bernoulli((p)). Let (S_r) be the sum in class (r), and let (q_r) be the number of starts in it. If (|\sum_r S_r-p(m-k+1)|\ge\varepsilon m), then for some (r), (|S_r-pq_r|\ge\varepsilon m/k). Hoeffding's inequality gives
\[
\Pr(|S_r-pq_r|\ge\varepsilon m/k)\le2\exp\left(-2\frac{(\varepsilon m/k)^2}{q_r}\right)\le2\exp(-2\varepsilon^2m/k^2),
\]
since (q_r\le m). The union bound over (k) classes gives the probability estimate. Multiplication by the (b^m) equally likely strings gives the count.

### Proof of the theorem at complete-integer endpoints

Fix (k,w), and take arbitrarily small \(\varepsilon>0\) such that the lemma gives \(0<\delta<1\). Choose constants \(1-\delta<\gamma<\theta<1\). For large \(X\), the number of exceptional integers \(n\le X\), across all digit lengths, is
\[
O\!\left(\sum_{m\le1+\lfloor\log_bX\rfloor}b^{(1-\delta)m}\right)=O(X^{1-\delta}).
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
- Growth close to (X^1) is sufficient but not necessary. The theorem is a sufficient density criterion, not a characterization. Bugeaud also proves a repetition extension (Theorem 4.10, §4.2) for increasing integer sequences of controlled growth, allowing each term to be repeated according to a prescribed length-dependent rule [R34]; this is a published generalization, not part of the original CE theorem.
- The proof uses the cumulative count through $X$ and an exponential bound on the number of bad strings at each length. It does not apply directly to polynomial-value sequences of degree at least two, whose counting function is only about (X^{1/d}); those require stronger arithmetic input.
- A local counterexample to weakening the hypothesis to one fixed power is available in base 10. For each length (m), select every decimal integer whose word has leading digit 1, then (⌊m/2⌋) forced zeroes, followed by an arbitrary suffix of the remaining length; concatenate these selected integers in increasing order. There are (10^(m−1−⌊m/2⌋)) such integers of length (m), so the cumulative counting function is bounded above and below by constant multiples of (X^(1/2)) for large (X). Each term has at least $\lfloor m/2\rfloor$ zeroes, a deficit of at most $1/2$ from half its length. The total deficit at complete-term prefixes is therefore $O(1)$ per term and is negligible by the $\gg n\log n$ length bound. The unfinished term changes the count and length by $O(\log n)$ because the cumulative count has order $X^{1/2}$. Hence the zero frequency has lower limit at least $1/2$, above the required $1/10$. This sequence does not satisfy the CE hypothesis for every θ<1. Bugeaud reports a sharper result by Shiokawa: for each fixed (0<θ<1), a nonnormal selected-term concatenation exists with counting function between (X^θ) and (b²X^θ) eventually [R34, §4.7, p. 97]; the primary construction has since been checked in Shiokawa (1974), Theorem p. 273 and proof pp. 274–275 [R39].
- Overlap dependence is handled by residue classes. The argument is fixed-(k): constants may depend on (b,k,w,\varepsilon), which is sufficient because normality quantifies one fixed word at a time.

**Proof audit:** the concentration exponent is uniform over all (m) after fixing (b,k,\varepsilon); the geometric sum handles all lengths; γ and θ are chosen in the correct order; exceptional *digit length*, not merely exceptional count, is negligible; concatenation boundaries and the unfinished final integer are controlled. This proof reconstructs the result and fills a step abbreviated in the original article; it is a local derivation pending independent review.

## 7. Base powers, alignment, and multiplicative dependence

**Sources.** Niven–Zuckerman [R48], §§1–3, equations (2) and (5), gives the overlapping and aligned count equivalence. Long [R49], Theorems 1–2 pp. 1164–1165, treats unbounded versus finite sets of exponents. Schmidt [R50], Theorem 1(A–B), pp. 661–662, gives the dependent-base result and the contrasting independent-base result. All three primary scans are in the local library. The first proof below uses the uniform cylinder bound from §4.

**Base powers.** For integer $m\ge1$ group the canonical base-$b$ digits into successive length-$m$ groups, which are the canonical base-$b^m$ digits. If $x$ is $b$-normal, a length-$k$ word in the grouped alphabet corresponds to a length-$mk$ base-$b$ word $w$. Its occurrence count among the first $N$ grouped starts is at most $C_w(mN)$, because its starts lie in one residue class modulo $m$. Thus its limiting upper frequency is at most $m b^{-mk}$. The same $m$ works for all $k$ and words in the grouped alphabet, so §4 gives $b^m$-normality. The argument also works for any fixed offset $r\in\{0,\ldots,m-1\}$ by replacing $mN$ with $mN+r$.

Conversely suppose $x$ is $b^m$-normal. By §2 the orbit $y_j=\{b^{mj}x\}$ is uniformly distributed. For every $0\le r<m$, the preimage of an interval $I$ in $[0,1)$ under $t\mapsto\{b^r t\}$ is a union of $b^r$ half-open intervals of total length $|I|$. Thus each sequence $\{b^{mj+r}x\}$ is uniformly distributed. Among the first $N$ indices of the full orbit each residue class has $N/m+O(1)$ indices. Taking the weighted average of their frequency limits gives uniform distribution, hence $b$-normality. If $b^m=d^n$ for positive integers $m,n$, normality to either base is equivalent to normality to their common power.

**Unbounded simple-normal powers.** Fix a short base-$b$ word $w$ of length $k$ and any tested exponent $m\ge k$. Among the first $J$ aligned length-$m$ groups, simple normality to $b^m$ gives limit $b^{-m}$ for each group value. For each of the $m-k+1$ internal starts, exactly $b^{m-k}$ of the possible groups realize $w$. Hence the internal occurrences per $mJ$ base-$b$ starts tend to $((m-k+1)/m)b^{-k}$. At most $(k-1)J$ starts cross group boundaries, including those at the right edge of the last group. An arbitrary prefix is at distance less than $m$ from a complete-group prefix. Holding $m$ fixed and taking lower and upper limits over *all* prefix lengths therefore traps the frequency between $((m-k+1)/m)b^{-k}$ and that value plus $(k-1)/m$. If the tested $m$ are unbounded, these bounds converge to $b^{-k}$. The converse follows from the base-power equivalence.

**Finite sets and base dependence.** For a nonempty finite set of tested exponents let $L$ be their least common multiple. Repeat the periodic word consisting of every length-$L$ base-$b$ word once, including those with leading zeros. For each tested $m\mid L$, the start alignment repeats at the period boundary. At each aligned $m$-slot inside an $L$-word, every $m$-word occurs exactly $b^{L-m}$ times per period. So every required power is simply normal, whereas the original expansion is rational and fails full normality. For independent bases there is no common power. The Stoneham control in the [series proof](RQ-01-Stoneham.md) gives a single explicit example for bases 2 and 6, while Schmidt proves pairwise separation in general.

**Self-audit.** The dominance factor $m$ is fixed across grouped word lengths. The averaging over residues is finite; the separate proof using simple normality takes the prefix limit before increasing $m$. A periodic word with uniform aligned counts at one block length does not justify a claim about all lengths.

## Further proof records

The [Stoneham proof](RQ-01-Stoneham.md) treats all prefix lengths in the base of construction and gives the base-six counterexample. The [mechanism comparison](RQ-01-proof-mechanisms.md) records shared hypotheses, boundary terms, and review status.
