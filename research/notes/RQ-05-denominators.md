# RQ-05 — Denominators, rational periods, and digit counts

The least return and precise digit-1 discrepancy for the family $q=b^m-1$ are [Lean-verified as T52](LEAN-prefix-and-radix.md#den-01--long-periods-with-biased-initial-digits).

**Status:** complete at the stated obstruction gate. The exact rational-period reduction and several full-period cases are proved, and the fixed-frequency partial-orbit bound for $q=c^j$ is established in RQ-01. A precise varying-modulus counterexample shows that long period alone cannot imply even sublinear partial discrepancy. Extending cancellation to a useful varying-modulus family remains open; no normality criterion for arbitrary denominator sequences is claimed.

## 1. Fixed parameters and the remainder orbit

Fix an integer base $b\ge2$, a word length $k\ge1$, and a word $w=(w_1,\ldots,w_k)\in\{0,\ldots,b-1\}^k$. Put $B=b^k$ and let $a=\sum_{i=1}^k w_i b^{k-i}$ be its base-$b$ value. These parameters are fixed before any denominator or prefix tends to infinity.

Let $p/q\in(0,1)$ be reduced, with $q>1$. Long division has remainders and digits
\[
r_0=p,\qquad d_{j+1}=\left\lfloor\frac{b r_j}{q}\right\rfloor,\qquad r_{j+1}=b r_j-q d_{j+1}.
\]
Thus $r_j$ is the least positive residue of $p b^j$ modulo $q$ whenever $\gcd(b,q)=1$, and the next $k$ digits have value
\[
\left\lfloor\frac{b^k r_j}{q}\right\rfloor.
\]
Consequently the fixed word $w$ starts at position $j+1$ exactly when
\[
\frac{a q}{B}\le r_j<\frac{(a+1)q}{B}.
\]
This is an exact reduction of a digit question to counting orbit residues in one radix interval; it is not an equidistribution assertion.

If $\gcd(b,q)=1$, the remainder returns to $p$ at time $t$ exactly when $p b^t\equiv p\pmod q$. Since $p$ is invertible modulo $q$, this is equivalent to $b^t\equiv1\pmod q$. The purely periodic expansion therefore has least period
\[
t=\operatorname{ord}_q(b).
\]
If $q$ shares factors with $b$, the expansion is eventually periodic: remove from $q$ its full $b$-supported part to obtain $q'$ coprime to $b$. The eventual cycle length is $\operatorname{ord}_{q'}(b)$ when $q'>1$; if $q'=1$, the expansion terminates. The initial nonperiodic segment must not be confused with the period.

## 2. Full cycles and partial cycles are different questions

For $\gcd(b,q)=1$, write $H=\langle b\rangle\subseteq(\mathbb Z/q\mathbb Z)^\times$. The residues visited in one full period are the coset $pH$, not necessarily all nonzero residues. The number of occurrences of $w$ in one period is exactly
\[
N_w(q;p,b)=\#\left\{r\in pH:\frac{a q}{B}\le r<\frac{(a+1)q}{B}\right\}.
\]
Define the incomplete-prefix discrepancy
\[
D_w(q;J)=\#\left\{0\le j<J:\frac{a q}{B}\le (p b^j\bmod q)<\frac{(a+1)q}{B}\right\}-\frac{J}{B},\qquad 0\le J\le t.
\]
The full-period count is $D_w(q;t)$; an estimate for it does not bound $D_w(q;J)$ for an arbitrary $J<t$. In particular, knowing only $t\to\infty$ supplies no cancellation estimate for a partial orbit. A transfer to an infinite series or concatenation needs appropriate fixed-word bounds at every actual cutoff, as in the specialized Bailey–Crandall mechanism audited in [RQ-04](RQ-04-series-criterion.md) and [RQ-01](RQ-01-Stoneham.md).

## 3. Cases with balanced complete-period counts

### Prime modulus and a primitive root

Suppose $q$ is prime and $b$ is a primitive root modulo $q$. Then $H=(\mathbb Z/q\mathbb Z)^\times$, so the period is $q-1$ and its residues are exactly $1,\ldots,q-1$. The interval defining a word has length $q/B$; counting integers in it gives
\[
N_w(q;p,b)=\frac qB+O(1),\qquad
\frac{N_w(q;p,b)}{q-1}=B^{-1}+O_B(q^{-1}).
\]
The implied constant is absolute for this interval count (and in particular independent of the numerator coset, which here is the full unit group). This is a complete-period result under a strong arithmetic hypothesis. It neither asserts that such moduli occur in a useful sequence for every fixed base nor controls the order in which the orbit visits the interval.

### Prime powers and the exact order formula

Let $\ell$ be an odd prime not dividing $b$. Set $d=\operatorname{ord}_{\ell}(b)$ and $s=v_\ell(b^d-1)$. Then
\[
\operatorname{ord}_{\ell^u}(b)=
\begin{cases}
d,&u\le s,\\
d\ell^{u-s},&u>s.
\end{cases}
\]
Indeed, any exponent giving $1$ modulo $\ell^u$ must first be divisible by $d$; writing it as $dn$, the odd-prime lifting-the-exponent identity gives $v_\ell(b^{dn}-1)=s+v_\ell(n)$. The least admissible $n$ is $1$ for $u\le s$ and $\ell^{u-s}$ otherwise. This computes the period but, on its own, does not compute digit frequencies.

When $b$ is a primitive root modulo $\ell^u$, the orbit covers all $\varphi(\ell^u)$ units. In any interval of length $q/B+O(1)$, the count of residues coprime to the fixed prime $\ell$ is
\[
\frac{\varphi(q)}{B}+O(1),\qquad q=\ell^u.
\]
Hence the word frequency over a complete period is $B^{-1}+O(1/\varphi(q))$. The constant may depend on the fixed prime $\ell$. For the concrete pair $(b,\ell)=(2,3)$, $2$ is primitive modulo every $3^u$, $\operatorname{ord}_{3^u}(2)=2\cdot3^{u-1}$, and this gives the same balanced complete-period conclusion. This is consistent with, but much weaker than, normality of the irrational Stoneham series $\alpha_{2,3}$: it concerns each rational orbit’s complete cycle only.

For a composite modulus, orders combine by the Chinese remainder theorem as a least common multiple of component orders (for coprime factors). The subgroup $H$ can be a proper subset of the unit group even when the order is large. Its interval discrepancy, not merely its cardinality, determines the complete-period word counts.

| Denominator and hypothesis | Period $t$ | Complete-period count for a fixed length-$k$ word | Partial-period information |
|---|---:|---|---|
| Prime $q$, $b$ primitive modulo $q$ | $q-1$ | $q/b^k+O(1)$; normalized frequency $b^{-k}+O_b(q^{-1})$ | No general bound follows from the period length; an incomplete-orbit estimate is separate. |
| $q=\ell^u$, $\ell$ fixed odd prime, $b$ primitive modulo $q$ | $\varphi(q)$; the general order is given by the $d,s$ formula above | $\varphi(q)/b^k+O_{b,k,\ell}(1)$; normalized frequency $b^{-k}+O_{b,k,\ell}(\varphi(q)^{-1})$ | Complete-cycle unit counts do not control the order of visits; require an independent prefix estimate. |
| $q=c^j$, fixed $c>1$ coprime to $b$, unit numerator $A$, fixed $h\ne0$ | $\operatorname{ord}_{c^j}(b)\asymp_{b,c}c^j$ for large $j$ | RQ-04/RQ-01 provide the orbit context; this row is a fixed-frequency exponential-sum estimate, not itself a word-count formula. | $\left|\sum_{u<J}e(hA b^u/c^j)\right|\ll_{b,c,h}j c^{j/2}$ for every $J\ge0$ (local RQ-01 derivation; Bailey–Crandall Theorem 4.6 gives a published partial-orbit estimate under its stated gcd condition). |
| $q=b^m-1$, numerator $1$ | $m$ | One digit $1$ and $m-1$ zeros per cycle; digit-$1$ frequency $1/m$ | The explicit periodic word gives count $J/m+O(1)$ in every initial segment $J$, but this is maximally biased as $m$ grows. |

## 4. Long-period counterexample

Fix $b\ge2$ and $m\ge2$, and put $q=b^m-1$. Then $\gcd(b,q)=1$ and
\[
\operatorname{ord}_{q}(b)=m.
\]
Certainly $b^m\equiv1\pmod q$; for $0<d<m$, $0<b^d-1<q$, so no smaller positive exponent works. Yet
\[
\frac1{b^m-1}=\sum_{j\ge1}b^{-jm}=0.\underbrace{00\cdots0}_{m-1}1\underbrace{00\cdots0}_{m-1}1\cdots{}_b,
\]
whose period has only one digit $1$ and $m-1$ zeros. As $m\to\infty$, the period grows without bound while the period frequency of digit $1$ tends to zero. This refutes any inference from large multiplicative order alone to balanced digits, much less normality. It is a family of rational periodic expansions, so none of its members is normal.

The same example gives an explicit incomplete-prefix obstruction. Number the digit-start residues from $j=0$. For the one-letter word $w=(1)$, the first $J=m-1$ starts contain no occurrence, so
\[
D_{(1)}(b^m-1;m-1)=-\frac{m-1}{b},\qquad
\frac{|D_{(1)}(b^m-1;m-1)|}{m-1}=\frac1b.
\]
Thus no estimate $D_w(q;J)=o(J)$ can hold uniformly over all coprime varying moduli $q$ and all $J\le\operatorname{ord}_q(b)$, even for the fixed base $b$, fixed word $(1)$, and numerator $p=1$. This is an obstruction to a modulus-uniform theorem, not a claim that every varying-modulus sequence fails cancellation; a useful restricted family still requires its own arithmetic hypotheses.

## 5. Stoneham comparison: base $2$ and base $6$

For $\alpha_{2,3}=\sum_{j\ge1}(3^j2^{3^j})^{-1}$, Bailey–Crandall’s theorem gives normality in base $2$; see R11, Corollary 4.9(i), and the all-prefix reconstruction in [RQ-01](RQ-01-Stoneham.md). The modular orders $\operatorname{ord}_{3^j}(2)=2\cdot3^{j-1}$ are relevant, but the proof also requires fixed-frequency incomplete-orbit cancellation and a tail comparison for every prefix.

The same constant is not normal in base $6$. In the local proof, with $M=3^j$, the first $j$ terms have denominator dividing $6^M$, while the scaled tail obeys
\[
0<6^M r_j\le \frac{1}{2\cdot3^j}\left(\frac34\right)^M.
\]
For $\lambda=\log_6(4/3)$ and $L_j=\lfloor\lambda M\rfloor$, this forces zero digits in positions $M+1,\ldots,M+L_j$. Along these prefixes the zero-run contributes a lower limiting frequency at least $\lambda/(1+\lambda)$ for any fixed zero block contained in the run, which exceeds $6^{-k}$ for a suitable fixed block length $k$. This contradicts base-6 normality. The detailed endpoint calculation is in [RQ-01 § base-six control](RQ-01-Stoneham.md#base-six-control-for-\alpha_23-t14); the published statement is Bailey–Borwein, R12, Corollary 1 and Example 1, p. 11 of the local draft.

This contrast is not explained by saying that a period is long or short. The base-2 proof uses coprime modular orbits and their incomplete sums. The base-6 disproof uses a denominator-aligned tail that creates forced zero blocks. It therefore illustrates why denominator arithmetic, partial-prefix bounds, and carries/tails must be treated together.

## 6. Transferable statement and exact gap

The exact transferable reduction established here is:

> For fixed $b,k,w$, counts of $w$ in a reduced rational expansion with denominator coprime to $b$ are interval counts of the multiplicative orbit $p\langle b\rangle$ modulo $q$. A complete-period estimate follows from a residue-distribution estimate for that orbit; a statement about arbitrary prefixes requires a separate incomplete-orbit estimate.

For fixed powers $q=c^j$ with $c$ coprime to $b$, the RQ-01 Stoneham reconstruction already supplies a nontrivial fixed-frequency estimate uniform over every partial length; Bailey–Crandall’s Theorem 4.6 is the published source-level counterpart under an explicit gcd hypothesis. These estimates underpin the known series result in RQ-04. The obstruction gate is met: the family above proves that no modulus-uniform all-partial-length cancellation estimate follows from period growth alone. A positive result for a restricted varying-modulus family remains open. A sequence of rational approximants still needs estimates at every actual cutoff and a tail/carry comparison before it can yield normality of a limit. The prime/primitive-root full-period counts and rational examples do not supply that extension.

## 7. Self-audit and source scope

- **Quantifiers:** base, word, and block length are fixed first. Limits in $q$, prime-power exponent, or prefix length are stated separately. No uniform-in-base or uniform-in-word claim is made.
- **Complete versus partial:** the interval formula is exact; primitive-root and unit-group estimates concern $J=t$ only. The note does not interpolate them to $J<t$.
- **Period hypotheses:** the formula $t=\operatorname{ord}_q(b)$ assumes reduced $p/q$ and $\gcd(b,q)=1$. The non-coprime case is described using the eventual denominator after removing base factors.
- **Counterexample:** $q=b^m-1$ verifies the long-period failure exactly; the digit pattern is read from a convergent geometric series.
- **Stoneham control:** the base-six forced-zero estimate and arbitrary-prefix binary proof are reused from the audited RQ-01 local derivation, not presented as new proofs or new literature results.
- **Review/access:** no separate reviewer was used. The elementary arithmetic is locally derived; the cited Stoneham claims were previously checked against local full texts R11 and R12. No new external source was required.

## References

- Bailey, D. H., & Crandall, R. E. (2002). “Random Generators and Normal Numbers.” *Experimental Mathematics* 11(4), 527–546. R11, especially Theorem 4.6 p. 534 and Corollary 4.9(i) p. 536; full local reference and PDF in [REFERENCES.md](../../library/REFERENCES.md).
- Bailey, D. H., & Borwein, J. M. (2012). “Nonnormality of Stoneham Constants.” *Ramanujan Journal* 29, 409–422. R12, Corollary 1 and Example 1 p. 11 of the local author draft; [REFERENCES.md](../../library/REFERENCES.md).
- Stoneham, R. G. (1973). “On absolute $(j,\varepsilon)$-normality in the rational fractions with applications to normal numbers.” *Acta Arithmetica* 22(3), 277–286. R53, Theorem 3 p. 284; [REFERENCES.md](../../library/REFERENCES.md).
