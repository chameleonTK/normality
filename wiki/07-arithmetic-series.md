# 07 · Arithmetic series and Stoneham numbers

[Home](../README.md) · [π-specific series](15-pi.md)

**Established theorem; mechanism sketch and candidate research directions.**

For coprime integers b,c>1, define the Stoneham number

$$\alpha_{b,c}=\sum_{j\ge1}\frac{1}{c^j b^{c^j}}.$$

Stoneham (1973) proved normality for particular parameter families; Bailey–Crandall (2002) proved b-normality for all coprime b,c>1. The special case $\alpha_{2,3}$ is binary normal but not base-6 normal. See R11–R12. This gives a concrete series whose digits are not specified by a direct concatenation rule.

## Modular arithmetic prerequisite

If gcd(b,q)=1, long division of p/q cycles through remainders $p b^j\bmod q$. When gcd(p,q)=1 the period is the multiplicative order $\operatorname{ord}_q(b)$, the least positive t with $b^t\equiv1\pmod q$. For q=3^j and b=2, this order is $2\cdot3^{j-1}$; prove it using lifting of exponents or induction. A long period by itself does not guarantee uniform word frequencies.

## Series mechanism

Let $A_J=\sum_{j=1}^J (c^j b^{c^j})^{-1}$. Then $A_J$ is rational with denominator dividing $c^J b^{c^J}$, and the tail satisfies

$$0<\alpha_{b,c}-A_J\le \frac{c^{-(J+1)}b^{-c^{J+1}}}{1-1/c}.$$

This coarse bound follows by monotonicity of $b^{-c^j}$ and a geometric sum in $c^{-j}$. It indicates large regions controlled by rational approximants. Establishing digit agreement needs care near radix boundaries, because a small tail can cause carries. A rigorous proof must control rational period blocks, prefix bias, transition regions and all intermediate prefix lengths. The bound alone does not prove normality.

## Candidate family for exploration (not a theorem)

$$F=\sum_{j\ge1}\frac{u_j}{q_j b^{m_j}}.$$

Seek explicit conditions on denominator orders, residue distribution, growth of $m_j$, and tail/carry interactions sufficient for b-normality. Test conditions against degenerate families with small q or excessively sparse digit activity. Do not assert that q_j coprime to b alone suffices.

Korobov-type constants and broader rational-series constructions are further literature targets; exact theorem statements have not yet been reconstructed in this wiki.

Sources: [R02, R11, R12](../library/REFERENCES.md). Agent tasks RQ-04 and RQ-05.
