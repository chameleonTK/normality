# RQ-01 — Stoneham normality and prefix control

[Proof reconstructions](RQ-01-proof-reconstructions.md) · [Mechanism comparison](RQ-01-proof-mechanisms.md) · [Theorem ledger](../THEOREM-LEDGER.md)

**Status.** Local reconstruction of an established result, 29 November 2026. The arithmetic step is proved below for each fixed frequency, with the corresponding published estimate identified. The base-six calculation is a separate specialization of the published nonnormality mechanism.

**Theorem (T13).** Fix coprime integers $b,c\ge2$. Then
$$
\alpha_{b,c}=\sum_{j\ge1}\frac{1}{c^j b^{c^j}}
$$
is normal in base $b$. The estimate below applies to every orbit-prefix length for each fixed nonzero integer frequency.

**Sources.** Bailey–Crandall, *Random Generators and Normal Numbers* (2002), [R11, full local PDF](../../library/Bailey%20and%20Crandall%20%282002%29.pdf), Definition 4.1 and orbit decomposition p. 533, Theorem 4.6 p. 534, Theorem 4.8 p. 535, Corollary 4.9(i) p. 536. Stoneham’s [R53](../../library/Stoneham%20%281973%29.pdf), Theorem 3 p. 284, is an earlier period-length construction. Bailey–Borwein, *Nonnormality of Stoneham constants* (2012), [R12, full local author draft](../../library/Bailey%20and%20Borwein%20-%20Stoneham%20%282012%29.pdf), Corollary 1 and Example 1 p. 11, give the contrasting base-$bc$ result.

## Proof of base-$b$ normality

Write $e(t)=\exp(2\pi i t)$ and $d_j=c^j$. For an integer $n\ge0$, define the real truncated sum
$$
z_n=\sum_{d_i\le n}\frac{b^{n-d_i}}{c^i}.
$$
If $d_j\le n<d_{j+1}$, write $z_n=b^{n-d_j}a_j/c^j$, with
$$
a_j=\sum_{i=1}^j c^{j-i}b^{d_j-d_i}\in\mathbb Z,
\qquad a_j\equiv1\pmod c.
$$
Thus within this range the phases come from successive modular powers of $b$ with denominator $c^j$ and a numerator prime to $c$.

The omitted terms satisfy, on the same range,
$$
0<b^n\alpha_{b,c}-z_n
=\sum_{i>j}\frac{b^{n-d_i}}{c^i}
\le \frac{c^{-j}}{b(c-1)}.
$$
Indeed every $d_i\ge n+1$, and the denominators sum geometrically. For each fixed integer $h$, the absolute difference of the corresponding complex phases is at most $2\pi|h|c^{-j}/(b(c-1))$. This comparison holds before reducing modulo one, so a wrap around a digit-cylinder endpoint causes no problem. Its average tends to zero by Cesàro convergence. It suffices to bound the phases of $z_n$.

### Incomplete sums for the Stoneham ranges

We need a bound uniform in the partial length $J$ for the unit numerators $a_j$. The following elementary calculation gives it. It uses the usual valuation identity for powers: if $p$ is odd and $p\mid u-1$, or if $p=2$ and $4\mid u-1$, then $v_p(u^t-1)=v_p(u-1)+v_p(t)$ for $t\ge1$. Indeed raising to an exponent prime to $p$ does not change the valuation, by the sum-of-powers factor. A binomial expansion of $(1+z)^p-1$ shows raising to $p$ increases the valuation by exactly one under the stated conditions. Iterating proves the identity.

Let $d=\operatorname{ord}_{c^2}(b)$, and for each prime $p\mid c$ let $a_p=v_p(b^d-1)$. If $a=v_p(c)$ then $a_p\ge 2a$. For $n\ge2$, any exponent $t$ with $b^t\equiv1\pmod{c^n}$ is divisible by $d$. The valuation identity applied to $b^d$ gives
$$
v_p(t/d)\ge \max(0,nv_p(c)-a_p)
\quad(p\mid c).
$$
Thus $\operatorname{ord}_{c^n}(b)\gg_{b,c}c^n$, since the product of the required prime powers is at least $c^n/\prod_{p\mid c}p^{a_p}$.

For large $j$ put $m=\lceil j/2\rceil$, $\ell=j-m$, and $L=d c^m$. Write $b^L=1+c^m D_j$. The valuation identity gives $v_p(D_j)=a_p$ for each $p\mid c$. With $h\ne0$ fixed and any numerator $A$ prime to $c$, put $G=\gcd(hD_j,c^\ell)$, $Q=c^\ell/G$ and $B=hA D_j/G$. For sufficiently large $j$, $G=\prod_{p\mid c}p^{v_p(h)+a_p}$ is constant, $Q>1$, and $B$ is coprime to $Q$. There is an integer $s\ge0$ depending only on $b,c,h$ such that $G\mid c^s$. For $\ell$ sufficiently large, $c^{\ell-s}\mid Q$, so
$$
\operatorname{ord}_{Q}(b)\ge\operatorname{ord}_{c^{\ell-s}}(b)\gg_{b,c,h}c^\ell.
$$

Group the exponents $0\le u<J$ by $u=r+tL$ with $0\le r<L$. Since $2m\ge j$, the binomial theorem gives
$$
e(hA b^{r+tL}/c^j)=e(hA b^r/c^j)\,e(t B b^r/Q).
$$
The second factor gives a geometric sum over consecutive $t\ge0$, possibly empty. For the nonzero residue $v=B b^r\bmod Q$, its magnitude is $O(Q/\min(v,Q-v))$ by the geometric series formula and $|1-e(v/Q)|=2|\sin(\pi v/Q)|$. As $r$ ranges over $0,\ldots,L-1$, each such residue appears at most $1+L/\operatorname{ord}_Q(b)=O_{b,c,h}(1)$ times, since $m-\ell\le1$. Summing over residues gives
$$
\left|\sum_{u=0}^{J-1}e(hA b^u/c^j)\right|
\ll_{b,c,h} Q(1+\log Q)
\ll_{b,c,h} j c^{j/2}.
$$
This bound is valid for every $J\ge0$ and is uniform in $A$ prime to $c$. Bailey–Crandall’s Theorem 4.6 supplies an alternative published estimate: for $H=h a_j$, its condition $\gcd(H,c^j)<D c^j$ holds eventually because $\gcd(H,c^j)\le|h|$. The local calculation proves the fixed-frequency bound needed here without invoking that theorem.

### Assemble an arbitrary prefix

For a prefix $0\le n<N$, choose $K$ with $c^K\le N<c^{K+1}$. The full ranges have $j<K$ and the range $j=K$ contributes its first $J=N-c^K$ indices, with the sum empty at $J=0$. Each used range has length at most $(c-1)c^j$. The arithmetic estimate therefore bounds its contribution by $O_{b,c,h}(j c^{j/2})$ for all sufficiently large $j$. The initial indices cost $O_{b,c,h}(1)$. Summing gives
$$
\left|\sum_{n<N}e(hz_n)\right|
\ll_{b,c,h}1+Kc^{K/2},
\qquad
\frac{1}{N}\left|\sum_{n<N}e(hz_n)\right|
\ll_{b,c,h}\frac{1+\log N}{\sqrt N}.
$$
The geometric sum uses $\sum_{j\le K}j c^{j/2}\le Kc^{K/2}/(1-c^{-1/2})$. The same bound in order of magnitude holds for the true phases, since the aggregate truncation error is $O_{b,c,h}(1+K)$ over these ranges. Weyl’s criterion gives uniform distribution of $\{b^n\alpha_{b,c}\}$ and the radix-cylinder characterization gives normality. This is a fixed-frequency bound and does not assert a discrepancy bound uniform in frequency.

## Base-six control for $\alpha_{2,3}$ (T14)

Let $M=3^j$, let $s_j$ be the sum of the first $j$ terms of $\alpha_{2,3}$, and write $r_j=\alpha_{2,3}-s_j$. Every denominator $3^i2^{3^i}$ with $i\le j$ divides $6^M$, so $6^M s_j$ is an integer. The positive tail satisfies
$$
6^M r_j
\le 6^M\,2^{-3M}\sum_{i>j}3^{-i}
=\frac{1}{2\,3^j}\left(\frac34\right)^M.
$$
Set $\lambda=\log_6(4/3)>0$ and $L_j=\lfloor\lambda M\rfloor$. Then $0<6^M r_j<6^{-L_j}$, so the digits in positions $M+1,\ldots,M+L_j$ are zero in the canonical base-six expansion. Positivity and the strict upper bound keep the fractional part inside the zero cylinder.

Fix $k$ with $6^{-k}<\lambda/(1+\lambda)$. In the prefix of length $M+L_j$, at least $L_j-k+1$ occurrences of $0^k$ are wholly inside this run for large $j$. Their proportion has lower limit at least $\lambda/(1+\lambda)$ along these prefixes, contradicting the required frequency $6^{-k}$. Here one subsequence suffices to disprove the full limit.

## Boundary and hypothesis audit

- The phase proof controls the actual last range even when it contains a positive fraction of the prefix. Throwing it away would not justify normality.
- A full-period distribution bound would need additional work to control arbitrary incomplete sums. The geometric-sum argument gives the required bound for every partial length. Coprimality and the fixed $h$ keep the reduced modulus comparable to $c^{\ell}$.
- Rapidly vanishing tails are insufficient by themselves. Dropping the $c^j$ denominator gives $\sum_j b^{-c^j}$, whose isolated nonzero digits have density zero. Its modular phase model lacks the cancellation used here.
- Binary normality of $\alpha_{2,3}$ follows with $b=2,c=3$. For example, $\operatorname{ord}_{3^j}(2)=2\,3^{j-1}$ by lifting $v_3(4^m-1)=1+v_3(m)$. This order calculation describes the period and cannot replace the incomplete-sum estimate. Base six is outside the coprimality hypothesis for an orbit driven by multiplication by six.
