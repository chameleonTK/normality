# T13 · Stoneham normality in the construction base

- **Statement.** For fixed coprime integers \(b,c\ge2\), the real \(\displaystyle\alpha_{b,c}=\sum_{j\ge1}c^{-j}b^{-c^j}\) is normal in base \(b\).
- **Source.** Bailey and Crandall (2002), *Random Generators and Normal Numbers*, [DOI](https://doi.org/10.1080/10586458.2002.10504704), Corollary 4.9(i), printed p. 536. The [local full text](../../library/Bailey%20and%20Crandall%20%282002%29.pdf) also gives the orbit decomposition and the modular-power sum approach on pp. 533–535. The formal argument follows the [RQ-01 reconstruction](RQ-01-Stoneham.md) through the modular progression, then uses a fixed residue threshold to prove the required limit.
- **Conventions.** The series uses a zero-based index in Lean, so its term at index \(i\) is the positive-index term \(i+1\). The construction base and each nonzero integer frequency are fixed before any prefix limit.

## Rational orbit and tail

At \(c^j\le n<c^{j+1}\), the first \(j\) terms, scaled by \(b^n\), give \(b^{n-c^j}A_j/c^j\). The numerator \(A_j\) is \(1\bmod c\) for \(j>0\), since the newest term contributes one and the earlier terms are multiples of \(c\). The remaining scaled sum is nonnegative and at most \(c^{-j}/(b(c-1))\) by geometric comparison. The distance on the circle between the two orbits tends to zero. The comparison uses circle distance directly and so applies through wraps at integer endpoints. [Rational truncation and all-prefix transfer](../../lean/Normality/StonehamOrbit.lean)

## Modular lift and spacing

Take \(x=b^{\varphi(c^2)}\), \(d=2\varphi(c^2)\) and \(K=2(x-1)\). Euler's theorem gives \(c^2\mid x-1\). For each \(m\ge0\), lifting the even exponent \(2c^m\) shows that \(b^{d c^m}=1+c^mD_m\) for a positive integer \(D_m\). At primes dividing \(c\), \(D_m\) has exactly the valuations of \(K\). The odd-prime lifting formula and the formula for 2 cover all \(c\). If \(2\mid c\), then \(4\mid x-1\) and \(\nu_2(x+1)=1\). The same lifting argument gives \(c^\ell\mid Kt\) whenever \(b^t\equiv1\bmod c^\ell\).

Fix a positive frequency magnitude \(H\). For each \(j\) write \(\ell=\lfloor j/2\rfloor\), \(m=j-\ell\), \(Q=c^\ell\), \(q=c^m\) and \(L=dq\). Then \(Q\mid q\) and \(Q\le q\le cQ\). For a unit numerator \(A\), two equal residues \(HAD_m b^r\bmod Q\) and \(HAD_m b^t\bmod Q\), with \(r<t\), imply \(Q\mid KH (b^{t-r}-1)\). Here \(Ab^r\) cancels because it is coprime to \(c\). Removing the fixed factor \(KH\) loses at most a fixed power of \(c\). The return-time bound then gives \(Q\le C(t-r)\) for a fixed positive constant \(C\), once \(\ell\) is sufficiently large. [Order and spacing](../../lean/Normality/StonehamOrder.lean)

## Incomplete ranges

Write \(J=TL+J\bmod L\), where \(T=\lfloor J/L\rfloor\) and the omitted remainder contributes norm at most \(L\). Group the \(TL\) retained starts as \(u=r+tL\) for \(r<L\), \(t<T\). Modulo \(qQ\), the power \((1+qD_m)^t\) agrees with its linear term \(1+tqD_m\), since \(qQ\mid q^2\). The character in each row is therefore a unit factor times a geometric progression with ratio \(e(v_r/Q)\), where \(e(t)=\exp(2\pi it)\) and \(v_r=HAD_m b^r\bmod Q\).

For a positive integer threshold \(R\), the rows with \(v_r<R\) or \(Q-v_r<R\) cost at most \(T\) per row. The map \(r\mapsto(\lfloor Cr/Q\rfloor,v_r)\) is injective on these rows by the spacing bound. Since \(L\le dcQ\), at most \(2RCdc\) rows lie near the endpoints. Every other row has \(\lvert e(v_r/Q)-1\rvert\ge4R/Q\) by the sine chord inequality and costs at most \(Q/(2R)\). Taking \(J\le c^{j+1}-c^j\) gives \(T\le cQ\). After dividing by \(c^j=qQ\) the bound is at most
\[
\frac{2RCdc^2+d}{Q}+\frac{d}{2R}.
\]
Choose \(R\) at the fixed tolerance before taking \(j\to\infty\). This gives uniform cancellation in the unit numerator and partial length. Negative modes follow by complex conjugation. [Geometric progression](../../lean/Normality/StonehamPhase.lean) · [Cancellation](../../lean/Normality/StonehamCancellation.lean)

The prefix proof sums the eventual complete range bounds and includes the last incomplete range explicitly. Weyl's criterion and the vanishing tail comparison then give \(b\)-normality. An equality of series connects the specialization \((b,c)=(2,3)\) to the constant in T14, which fails simple normality in base six.

## Scope review

Two separate AI proof-scope reviews checked the 2-adic case, residue collisions, all incomplete lengths, frequency signs and prefix limits. The reviewer also ran 360 exact stride congruence checks and 198 quotient/remainder checks across small coprime pairs. These finite controls test the indexing. The formal result establishes the normality theorem via uniform cancellation, with the quantitative \(O(jc^{j/2})\) estimate in the text reconstruction outside the scope of this formal proof.

## Verification · 6 December 2026

The targeted build passed 9,065 jobs and the integrated root build passed 9,106 jobs on Lean 4.35.0 (commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc) and Mathlib v4.35.0 (revision 56a005855ea17e0b0958f73ec801ae140b0a1679). The 22 public theorem axiom checks depend only on propext, Classical.choice and Quot.sound. [Module build](../checks/T13-modules-build.txt) · [Root build](../checks/T13-root-build.txt) · [Axiom script](../checks/T13-axioms.lean) · [Axiom output](../checks/T13-axioms.txt).
