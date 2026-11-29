# RQ-00 · Piatetski-Shapiro’s interval criterion (1957)

**Source and status.** Reconstruction and local proof audit, 29 November 2026. Equation numbers below refer to printed pp. 317–322 (PDF pages 4–9) of [R40, the uploaded Russian scan](../../library/Piatetski%E2%80%93Shapiro%20%281957%29x.pdf). The paper proves sufficiency by counting atypical words and illustrates sharpness in base two. The endpoint convention, bounds, generic-point argument and extension to every fixed base below are explicit details of this reconstruction.

### Page 317 and Theorem 1 on p. 318 · (1)–(5)

Fix an integer $q\ge2$, set $T(x)=\{qx\}$, and let $P_v(x,I)$ count the visits of $T^j x$ to $I$ for $0\le j<v$. Work on $[0,1)$ with half-open intervals, including $[0,t)$. Use a positive nondecreasing gauge $\varphi$ on $(0,1]$. For a prescribed $x$, hypothesis (3) is
$$
\forall I,\quad \limsup_{v\to\infty} P_v(x,I)/v\le C\varphi(|I|),
$$
with one finite $C$ independent of $I$. Equations (1) and (2) recall earlier linear and logarithmically enlarged bounds. Neither is needed as a lemma.

Theorem 1 says (3) forces uniform distribution if (4) holds: for every $e>0$, $\liminf_{t\downarrow0}\varphi(t)/t^{1-e}=0$. If (5) holds, the same lower limit is positive (possibly infinite) for some $e>0$, and there exists an $x$ satisfying (3) whose orbit fails uniform distribution. The converse asserts existence with a common constant, not existence for every prescribed value of that constant.

### Pages 318–319 · exceptional words, (6)–(11)

1. **(6)–(7).** Fix one digit $a$ and $0<u<1/q$. Of all $q^L$ words of length $L$, count those whose number $m$ of copies of $a$ satisfies $|m/L-1/q|\ge u$. Denote their number by $K$. The word has exactly $L$ positions.
2. **(9).** For each eligible integer $m$, choose its positions and fill the rest with any of the other $q-1$ digits. The summand is $\binom Lm(q-1)^{L-m}$. Use the actual integer tails, including equality if it is counted in (7). This also bounds the strict-tail convention.
3. **(10)–(11).** For $z=m/L$, the summand is at most $\exp(LF(z))$, where $F(z)=-z\log z-(1-z)\log(1-z)+(1-z)\log(q-1)$ with $0\log0=0$. This follows by retaining the $m$th term of the binomial expansion of $(z+1-z)^L$. It supplies the exponential bound used after Stirling in the scan without a rounding convention. The uncancelled first denominator in the last line of (10) appears to omit $M^M$; (11) has that factor.
4. **(8).** The derivative $\log((1-z)/(z(q-1)))$ changes sign at $1/q$, where $F=\log q$. On the closed exceptional set its maximum is $\log q-d$ for some $d=d(q,u)>0$. Thus $K\le(L+1)e^{L(\log q-d)}\le A q^{(1-\eta)L}$ with $0<\eta<\min(1,d/\log q)$ and finite $A=A(q,u,\eta)$. The polynomial is absorbed before choosing the window length.

### Pages 319–320 · one-digit frequencies, (12)–(19)

5. **(12)–(15).** Use the radix expansion from repeated floors (terminating expansions have a zero tail). Then $T^s x\in[a/q,(a+1)/q)$ exactly when digit $s+1$ equals $a$. This gives the indicator identity used in (13)–(14). Endpoint handling matters: if one tested only open intervals strictly inside $(0,1)$, $x=0$ would satisfy every upper bound. The theorem requires an interval convention that tests mass at zero.
6. **(16).** Fix $0<\delta<1/q$, put $u=\delta/2$ and choose $\eta$ as above. By (4) choose $t_j\downarrow0$ with $\varphi(t_j)/t_j^{1-\eta}\to0$. Take $q^{-L_j}\le t_j<q^{1-L_j}$. Monotonicity yields $q^{(1-\eta)L_j}\varphi(q^{-L_j})\le q^{1-\eta}\varphi(t_j)/t_j^{1-\eta}$. Hence some fixed $L$ has $KC\varphi(q^{-L})\le\delta/2$. No rate in the orbit length is used.
7. **Shift averages before (17).** Let $f$ be the digit indicator. Shifting a sum of $v$ indicators by $s$ changes it by at most $2s$. Averaging shifts $0\le s<L$ and dividing by $v$ changes the frequency by at most $(L-1)/v$. The resulting average is the mean over all $v$ starts of their length-$L$ digit frequencies.
8. **(17)–(18).** Good windows have absolute deviation at most $\delta/2$; each bad window has deviation at most one. Thus the full deviation is at most $\delta/2+R_v/v+(L-1)/v$, where $R_v$ counts bad starts. The finite equality in (17) suppresses the shift error displayed immediately above it. Taking absolute values also requires the triangle inequality.
9. **(19).** Bad starts are visits to a union of at most $K$ fixed half-open cylinders of length $q^{-L}$. Finite subadditivity of limsup and (3) bound $\limsup R_v/v$ by $KC\varphi(q^{-L})$. First send $v$ to infinity with $L$ fixed, then send $\delta$ to zero. This proves (15) and (20) for every digit along the full orbit.

### Page 321 · all interval lengths, (20)–(23)

10. **(21).** Fix a depth $n$, write $Q=q^n$, and split the orbit into residues $0\le r<n$. The first $m$ visits in residue $r$ are included among the first $nm$ original visits. Each subsequence therefore satisfies (3) with $nC$, and (4) is unchanged. Apply the already proved one-digit result in base $Q$ to $T^r x$. Its one-digit cells have length $q^{-n}$. This change of base is justified separately for each fixed $n$.
11. **(22)–(23).** In an arbitrary prefix of length $v$, each class contains either $\lfloor v/n\rfloor$ or $\lceil v/n\rceil$ starts. Their proportions tend to $1/n$, so every depth-$n$ cell has limiting frequency $q^{-n}$. Squeeze any interval between its inner and outer grid unions; their lengths differ by at most $2q^{-n}$. Take the orbit limit bounds first and then increase $n$. This proves uniform distribution.

### Pages 321–322 · sharpness, (24)–(26)

12. **(24).** In base two take independent digits with probabilities $p,1-p$, $0<p<1/2$. The mass of a cylinder with $s$ ones among $n$ digits is $p^{n-s}(1-p)^s$. These masses are consistent by summing over the last digit. The product measure pushed to $[0,1]$ has no atoms since the largest cylinder mass tends to zero.
13. **(25).** From (5) choose $0<\xi<1$ with $\varphi(t)\ge c t^{1-\xi}$ for all sufficiently small $t$. If necessary decrease the exponent parameter $e$ in (5), which preserves that lower bound with the weaker power. Choose $p$ sufficiently close to $1/2$ so $s_*=-\log(1-p)/\log 2\ge1-\xi$. Every level-$n$ cylinder then has mass at most $(2^{-n})^{s_*}$.
14. **Footnote on p. 322.** Existence of a single orbit with all the prescribed frequencies needs justification. For each fixed word of length $k$, split occurrence indicators by starting position modulo $k$. Within each residue they depend on disjoint independent digit blocks, so the strong law gives the cylinder mass as their limiting mean. Recombine the finitely many residues and intersect these probability-one events over the countably many finite words. Choose one expansion in this intersection outside the null set of ambiguous expansions. For any interval its inner and outer grid approximations differ in mass by at most twice the maximal cylinder mass, tending to zero. The chosen orbit consequently realizes all interval masses at once.
15. **(26).** For $t=|I|$, choose $2^{-n}\le t<2^{1-n}$. The interval meets at most three level-$n$ cells in positive length. Hence $\mu(I)\le3t^{s_*}\le4t^{1-\xi}$, sufficient for the printed constant four. For small $t$, divide by the lower gauge bound. For $t\ge t_0>0$, use $\mu(I)\le1$ and $\varphi(t)\ge\varphi(t_0)>0$. A single finite constant works for every interval. The frequency of digit zero is $p\ne1/2$, witnessing failure of uniform distribution.
16. **Fixed $q>2$ (extension of the printed binary calculation).** Give two digits probabilities $1/q+h$ and $1/q-h$ and all others $1/q$. Choose $0<h<1/q$ so $M=1/q+h\le q^{-(1-\xi)}$, possible because the right side exceeds $1/q$. Put $s_*=-\log_q M$. For $q^{-n}\le t<q^{1-n}$ the interval meets at most $q+1$ cells in positive length, each of mass at most $q^{-ns_*}\le t^{s_*}$. The generic-point argument and large-interval bound apply verbatim. The first digit's biased frequency witnesses failure for this fixed base.

### Controls and scope

With $\varphi(t)=t$, (4) holds for every $e>0$. A periodic orbit has an atom of positive frequency, contradicting (3) on small intervals containing it, even for the simply normal binary orbit with repeating digits 01. With $\varphi(t)=t^s$, $0<s<1$, taking $e=1-s$ activates (5). The construction gives a prescribed biased digit law while controlling *every* interval. Conversely any uniformly distributed orbit, including Champernowne’s decimal orbit, satisfies (3) for the linear gauge with $C=1$. None of these controls uses finite empirical evidence. This audit establishes the steps of a literature reconstruction under the stated interval convention. Independent expert review and formal verification remain open.

**Separate proof check.** A second agent independently checked the endpoint counterexample, the radix-length discretization, the shift error, residue-class constants and the biased-measure construction. Its checks agreed on these points. This is a targeted mathematical cross-check, with expert review still outstanding.
