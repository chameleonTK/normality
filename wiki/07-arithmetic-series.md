# 07 · Arithmetic series and Stoneham numbers

[Home](../README.md) · [Wiki guide](README.md) · [π-specific series](15-pi.md)

**Established theorem; mechanism sketch and candidate research directions.**

For coprime integers b,c>1, define the Stoneham number

$$\alpha_{b,c}=\sum_{j\ge1}\frac{1}{c^j b^{c^j}}.$$

Stoneham (1973) proved normality for particular parameter families; Bailey–Crandall (2002) proved b-normality for all coprime b,c>1. The special case $\alpha_{2,3}$ is binary normal but not base-6 normal. See R11–R12 and the [RQ-01 reconstruction](../research/notes/RQ-01-Stoneham.md) for the incomplete modular sums, tail comparison and base-six zero run. This gives a concrete series whose digits are not specified by a direct concatenation rule. [T14 verifies the base-six obstruction in Lean](../research/notes/LEAN-03-stoneham-base-six.md), including failure of the single-digit frequency limit.

**Verification scope · 7 December 2026.** [T13](../research/notes/LEAN-03-stoneham-normality.md) verifies construction-base Stoneham normality, including normality of α₂,₃ in base two. [T14](../research/notes/LEAN-03-stoneham-base-six.md) verifies failure of simple normality for the same constant in base six. [T38](../research/notes/LEAN-03-bailey-crandall.md) verifies the broader exponent-gap criterion. [Ledger](../research/THEOREM-LEDGER.md) · [Coverage](../research/notes/LEAN-COVERAGE.md).

## Modular arithmetic prerequisite

For reduced $p/q$ with $\gcd(b,q)=1$, long division visits the residues $p b^j\bmod q$ and has exact period $\operatorname{ord}_q(b)$. A fixed length-$k$ word, represented by $a\in[0,b^k)$, occurs at remainder $r$ exactly when $aq/b^k\le r<(a+1)q/b^k$. Thus a full-period digit count is an interval count on the coset $p\langle b\rangle$; a partial-period count requires a separate incomplete-orbit estimate.

If $q$ is prime and $b$ is a primitive root, the period visits every nonzero residue and each fixed word occurs $q/b^k+O(1)$ times in a complete cycle. More generally, when $b$ generates all units modulo a fixed-prime power $q=\ell^u$, interval counts of units give the same limiting complete-period frequency. These conclusions do not control arbitrary initial segments of the orbit. Nor does order growth alone imply balance: for $q=b^m-1$, $1/q=0.00\ldots01$ with period $m$ and only one digit $1$ per period. The exact formulas, hypotheses, partial-period gap, and Stoneham comparison are recorded in [RQ-05](../research/notes/RQ-05-denominators.md).

T52 verifies the least period $m$ of the family $1/(b^m-1)$ and the normalized digit-1 discrepancy $1/b$ at cutoff $m-1$. Thus a growing period does not guarantee small discrepancy at an initial cutoff of comparable size. [Lean counterexample](../research/notes/LEAN-prefix-and-radix.md#den-01--long-periods-with-biased-initial-digits)

## Series mechanism

Let $A_J=\sum_{j=1}^J (c^j b^{c^j})^{-1}$. Then $A_J$ is rational with denominator dividing $c^J b^{c^J}$, and the tail satisfies

$$0<\alpha_{b,c}-A_J\le \frac{c^{-(J+1)}b^{-c^{J+1}}}{1-1/c}.$$

This coarse bound follows by monotonicity of $b^{-c^j}$ and a geometric sum in $c^{-j}$. It indicates large regions controlled by rational approximants. Establishing digit agreement needs care near radix boundaries, because a small tail can cause carries. A rigorous proof must control rational period blocks, prefix bias, transition regions and all intermediate prefix lengths. The bound alone does not prove normality.

## Candidate family for exploration (not a theorem)

$$F=\sum_{j\ge1}\frac{u_j}{q_j b^{m_j}}.$$

Seek explicit conditions on denominator orders, residue distribution, growth of $m_j$, and tail/carry interactions sufficient for b-normality. Test conditions against degenerate families with small q or excessively sparse digit activity. Do not assert that q_j coprime to b alone suffices.

## Established restricted criterion

Bailey–Crandall (2002), Theorem 4.8 and Corollary 4.9(i), provide an explicit criterion for

$$\alpha_{b,c,m,n}=\sum_{k\ge1}\frac{1}{c^{n_k}b^{m_k}},$$

where $b,c>1$ are fixed and coprime, and $m_0=n_0=0$ with $m_k,n_k$ strictly increasing. Write $\mu_k=m_k-m_{k-1}$ and $\nu_k=n_k-n_{k-1}$. If $\nu_k$ is nondecreasing and, for some fixed $\gamma>1/2$, $\mu_k/c^{\gamma n_k}$ is nondecreasing for all sufficiently large $k$, then the series is normal in base $b$. The proof uses multiplicative orders modulo $c^{n_k}$, incomplete exponential-sum estimates, Erdős–Turan discrepancy, and a decomposition that retains the actual incomplete final orbit. The Stoneham choice $n_k=k$, $m_k=c^k$ satisfies these conditions for any $1/2<\gamma<1$.

This is a criterion for a restricted subfamily of $F$, not for arbitrary $u_j,q_j,m_j$. The [RQ-04 note](../research/notes/RQ-04-series-criterion.md) records its scope, the $\alpha_{2,3}$ specialization, and counterexamples with $q_j=1$: a repeated geometric series and a sparse power series are both nonnormal. The general family remains open because order growth alone does not control incomplete-orbit cancellation or carries.

Korobov-type constants and broader rational-series constructions are further literature targets; exact theorem statements have not yet been reconstructed in this wiki.

## Sums of Stoneham constants

**Externally reported:** R74 is an AI-authored repository preprint, pinned at revision `f4d3d1f01d00c57425c684409849053e58e42261`, claiming $\alpha_{b,c}+\alpha_{b,d}$ is $b$-normal whenever $b,c,d\ge2$ and $\gcd(b,c)=\gcd(b,d)=1$. Its displayed text received a separate AI audit; no local source snapshot or independent Lean build was obtained, and this is not specialist validation. The [RQ-12 record](../research/notes/RQ-12-candidate-theorem.md) preserves the report and its limitations. It is not promoted to a verified local theorem.

**Proposed:** T39 asks about fixed finite sums $\sum_{i=1}^r u_i\alpha_{b,c_i}$ for $r\ge3$, positive integer weights and each $c_i$ coprime to $b$. The reduced-denominator survival estimate for weighted truncations remains missing. Normal numbers are not closed under addition; the individual summand theorems do not supply this estimate. Kano's one-series theorem and Vandehey's incomplete-sum results (R75–R76) are background with separate hypotheses.

Sources: [R02, R11–R12, R45, R53, R74–R76](../library/REFERENCES.md). RQ-04/RQ-05 met their reconstruction or obstruction gates; arbitrary-denominator incomplete sums and carry control remain open. Their documented gaps carry into RQ-12 and the [π roadmap](../research/notes/RQ-14-pi-normality-roadmap.md).
