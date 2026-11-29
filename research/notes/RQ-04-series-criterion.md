# RQ-04 — A restricted arithmetic-series criterion

**Status:** complete as a literature-calibrated criterion for the Bailey–Crandall family. The arbitrary-denominator family $F=\sum_j u_j/(q_jb^{m_j})$ remains open in general. The result below is established literature, not a new criterion.

## 1. Scope and relation to prior work

The [RQ-01 Stoneham reconstruction](RQ-01-Stoneham.md) already gives a fixed-frequency, arbitrary-prefix proof for $\alpha_{b,c}$, including modular-order bounds, incomplete exponential sums and a tail comparison. This note audits that proof against the local primary texts and extracts the more general exponent-growth criterion from Bailey and Crandall (2002). The goal is to identify which arithmetic information makes the argument work and where it fails for unrestricted denominators.

Stoneham (1973), pp. 281–286, studies $(j,\varepsilon)$-normality for rational fractions and uses the nonperiodic part of their expansions to obtain normality consequences; the local scan’s Theorem 3 is on printed p. 284. Bailey–Crandall (2002), §4, pp. 533–536, explicitly formulates and proves the Stoneham family as a special case of a broader pseudo-random-generator construction. The full local PDFs were inspected, including the relevant printed theorem pages. Bailey–Crandall is the direct source for the coprimality-only Stoneham statement used here.

## 2. Bailey–Crandall criterion

**Published criterion (Bailey–Crandall, Theorem 4.8 and Corollary 4.9(i)).** Fix coprime integers $b,c>1$. Let $(m_k)$ and $(n_k)$ be strictly increasing sequences of positive integers, and define

$$\mu_k=m_k-m_{k-1},\qquad \nu_k=n_k-n_{k-1},$$

with the initial indexing as in their Definition 4.1. Assume:

1. $(\nu_k)$ is nondecreasing; and
2. for some fixed $\gamma>1/2$, the ratio $\mu_k/c^{\gamma n_k}$ is nondecreasing for all sufficiently large $k$.

Then

$$\alpha_{b,c,m,n}=\sum_{k\ge1}\frac{1}{c^{n_k}b^{m_k}}$$

is normal in base $b$.

This gives an explicit arithmetic-data criterion for a restricted subfamily of $F$: take $u_k=1$ and $q_k=c^{n_k}$ with one fixed $c$ coprime to $b$. The proof does not assume that the desired digit sequence is equidistributed. It uses the arithmetic of powers of $b$ modulo $c^{n_k}$.

### Mechanism in the source proof

The associated generator sequence is decomposed into successive orbits of length $\mu_k$, with the $k$th orbit of the form

$$\left\{\frac{a_k b^j}{c^{n_k}}\right\}_{0\le j<\mu_k},\qquad \gcd(a_k,c)=1.$$

Bailey–Crandall’s Lemmas 4.3–4.4 show that, for fixed coprime $b,c$, the multiplicative order $\operatorname{ord}_{c^n}(b)$ is bounded above and below by positive constant multiples of $c^n$ for sufficiently large $n$. Their Lemma 4.5 supplies an incomplete exponential-sum estimate over a full order, and Theorem 4.6 extends it to every partial length $J$ under an explicit gcd condition on the frequency numerator. Applying the Erdős–Turán inequality gives a discrepancy estimate for each orbit. Lemma 4.7 aggregates the complete orbits and the actual incomplete last orbit; Theorem 4.8’s two growth conditions make the resulting discrepancy tend to zero. Their Theorem 3.1 transfers equidistribution of the generator sequence to normality of the series.

The arbitrary-prefix point is substantive: the decomposition is $N=N_0+\mu_{k_1}+\cdots+\mu_K+J$, with $1\le J\le\mu_{K+1}$, and the proof estimates the final $J$ terms rather than discarding them. The number-series transfer also has to account for the tail attached to a rational partial sum; rapid tail decay alone is not the equidistribution argument. The [RQ-01 proof](RQ-01-Stoneham.md) spells out this carry/tail comparison for the Stoneham parameters and derives a fixed-frequency bound valid for every prefix length.

## 3. Check on $\alpha_{2,3}$

Set $b=2$, $c=3$, $n_k=k$, and $m_k=3^k$. Then $\nu_k=1$, while

$$\frac{\mu_k}{3^{\gamma n_k}}=\frac{3^k-3^{k-1}}{3^{\gamma k}}=\frac23\,3^{(1-\gamma)k}.$$

For any fixed $1/2<\gamma<1$, this ratio is increasing. The hypotheses therefore hold, and the theorem gives

$$\alpha_{2,3}=\sum_{k\ge1}\frac{1}{3^k2^{3^k}}$$

normality in base 2. The local RQ-01 derivation independently checks the details needed in this specialization: $\operatorname{ord}_{3^j}(2)=2\cdot3^{j-1}$, the unit numerator condition, an incomplete-sum estimate uniform in the partial length, and a tail error summed across all completed and partial blocks. This is a reconstruction of an established result; no novelty claim is made.

## 4. Controls for the unrestricted family

The conditions on $q_j$, $m_j$, and the coefficients cannot be omitted in favour of growth or spacing alone.

- **Repeated full digit activity with $q_j=1$.** Set $u_j=1$, $q_j=1$, and $m_j=j$. Then $F=\sum_{j\ge1}b^{-j}=1/(b-1)$. For $b\ge3$ this has the periodic base-$b$ expansion $0.111\ldots$; for $b=2$ it equals $1$, whose fractional part is $0$. Neither is normal. The repeated digit pattern is explicit, and the exceptional binary endpoint does not alter the conclusion.
- **Sparse activity with $q_j=1$.** Set $u_j=1$, $q_j=1$, and $m_j=2^j$. Then $F=\sum_{j\ge1}b^{-2^j}$ has base-$b$ digit $1$ in positions $2,4,8,\ldots$ and zero elsewhere, with no carries. The density of the digit $1$ is zero, so this expansion is not normal.
- **Long periods are not enough.** Even when $\gcd(q_j,b)=1$, the length $\operatorname{ord}_{q_j}(b)$ alone says nothing about the distribution on every incomplete segment. A criterion must bound the relevant fixed-frequency sums uniformly for $J$ up to the segment length and control how the tail perturbs all digit prefixes.

These examples test repeated and sparse choices directly. They refute a general transfer based only on denominator growth, term spacing, or long periods.

## 5. Precise remaining obstacle for general $F$

The Bailey–Crandall theorem handles $q_j=c^{n_j}$ for a fixed $c$ coprime to $b$, with coefficient $u_j=1$ and a linked growth condition on the exponent gaps. It does not immediately handle arbitrary $q_j$ or numerators $u_j$. For a general term, the needed estimate is of the form

$$\sup_{1\le J\le L_j}\left|\sum_{t<J}e\!\left(\frac{h u_j b^t}{q_j}\right)\right|=o(L_j)$$

for every fixed nonzero frequency $h$, with a bound strong enough to sum over all completed segments and the incomplete final segment. The gcd of $h u_j$ with $q_j$ can collapse the effective modulus; the order of $b$ modulo $q_j/\gcd(h u_j,q_j)$ may be short; and even large order does not itself imply cancellation on partial orbits. A separate tail/carry estimate is also required to transfer the model orbits to the actual series. No such uniform incomplete-sum and carry hypotheses are established here for unrestricted $(u_j,q_j,m_j)$.

Accordingly, RQ-04 is closed at the restricted, established-criterion gate. The broader variable-denominator problem is not solved and is a precise obstacle for a later candidate theorem. T30 remains a candidate; no new theorem is entered in the ledger.

## 6. Audit record

- **Fixed parameters:** $b,c$ are fixed coprime integers; $\gamma$ is fixed before $k\to\infty$. For a Weyl-sum application, each nonzero frequency is fixed before the prefix limit. No uniformity in base or frequency is asserted.
- **Order:** the order estimate used in the prior local proof follows by taking $d=\operatorname{ord}_{c^2}(b)$ and applying the valuation formula to $b^d-1$ at each prime dividing $c$; constants depend on fixed $b,c$.
- **Incomplete prefixes:** the last orbit is retained with its actual length $J$, as in Bailey–Crandall’s Theorem 4.6 and Lemma 4.7, and as made explicit in the RQ-01 fixed-frequency derivation.
- **Carries/tail:** the phase perturbation is bounded before reduction modulo one; for the Stoneham parameters its sum over all digit-length bands is $O_{b,c,h}(\log N)$, hence negligible after division by $N$. No such bound is asserted for arbitrary signs or arbitrary denominator sequences.
- **Controls:** the rational repeated series and sparse digit series above are explicit nonnormal examples. A simply-normal periodic digit stream is also not normal; no single-digit condition is substituted for all fixed word lengths.
- **Review:** primary full texts were read locally and theorem statements checked against the scan/text extraction. The existing RQ-01 proof supplies the local derivation for Stoneham; this note records a source-level self-audit, not independent expert review.

## References

- R. G. Stoneham (1973), “On absolute $(j,\varepsilon)$-normality in the rational fractions with applications to normal numbers,” *Acta Arithmetica* 22(3), 277–286, Theorem 3 p. 284. Local full scan: [R53](../../library/REFERENCES.md).
- D. H. Bailey and R. E. Crandall (2002), “Random Generators and Normal Numbers,” *Experimental Mathematics* 11(4), 527–546, Definition 4.1, Lemmas 4.3–4.7, Theorem 4.8 and Corollary 4.9(i), pp. 533–536. Local full text: [R11](../../library/REFERENCES.md).
- J. M. Bailey and D. H. Bailey (2012 draft), “Nonnormality of Stoneham constants,” Corollary 1 and Example 1 p. 11 for the base-$bc$ control; see [R12](../../library/REFERENCES.md).
