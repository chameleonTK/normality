# Finite-prefix invariance and radix estimates

[Research backlog](../AGENT-TODO.md) · [RQ-14 parallel tasks](RQ-14-parallel-todos.md) · [Theorem ledger](../THEOREM-LEDGER.md)

## RQ-15.06 · Substitution, deletion and prepending

For streams that agree at indices at least $d$, the number of disagreements below any cutoff is at most $d$. Dividing by the cutoff gives a zero-density disagreement set. T08 therefore transfers normality in both directions.

For a single stream $x$, write $C_x(N)$ for the count of a fixed word at starts below $N$ and $x^{(d)}_n=x_{d+n}$. Splitting the start set gives
$$
C_x(d+N)=C_x(d)+C_{x^{(d)}}(N)=C_x(N)+C_{x^{(N)}}(d).
$$
It follows that $|C_x(N)-C_{x^{(d)}}(N)|\le d$. After normalization the two frequencies have the same limit whenever either converges. Prepending a prefix is the reverse application of the same result. [Lean proof](../../lean/Normality/FinitePrefix.lean)

## DIO-01 · Rational approximation from a zero run

A run of $L$ zeros at digit indices $n,\ldots,n+L-1$ gives radix floor zero for the first $L$ digits of the shifted orbit. T43 puts that orbit value in $[0,b^{-L})$. Dividing by $b^n$ gives
$$
0\le x-\frac{\lfloor b^n x\rfloor}{b^n}<\frac{1}{b^{n+L}}.
$$
The integer floor includes the integer part of $x$. The lower endpoint is attained for terminating expansions. The upper endpoint is excluded by the half-open cylinder. The bound also holds for $L=0$, and the proof needs only a positive natural base; the ordinary radix application uses $b\ge2$. [Lean proof](../../lean/Normality/ZeroRuns.lean)

## DEN-01 · Long periods with biased initial digits

For integers $b,m\ge2$, take $q=b^m-1$. The inequality $b^{m-1}<q$ implies that $b^j$ is its own residue for $0\le j<m$. At $j=m$ the residue is $1$, whereas for $0<j<m$ it is strictly greater than $1$. The first return is therefore at $m$. For $j<m-1$, the stronger comparison $b^{j+1}<q$ puts the orbit value below $1/b$. Every one of the first $m-1$ digits is zero, and the absolute normalized discrepancy for digit 1 at that cutoff is $1/b$. This supplies the period-growth obstruction in FA-06 with arbitrarily large $m$ at fixed $b$. [Lean proof](../../lean/Normality/LongPeriods.lean)

## BEL-01–02 · Adjacent pairing and Bellard's coefficients

An initial sum of $N$ pairs is the original sum over its first $2N$ terms. For an unconditionally summable sequence, the even and odd subsequences are summable. Therefore the paired series is summable, and its sum is identified by the limit along the cutoffs $2N$. For terms $(-1)^n f(n)/B^n$ with $B>1$, expansion of each pair gives $(f(2j)-f(2j+1)/B)/(B^2)^j$. [Pairing proof](../../lean/Normality/PairedSeries.lean)

Bellard (1997), equation (1), p. 1, uses $B=1024$ and a common factor $1/64$. The seven triples of signed numerator, slope and offset are $(-32,4,1),(-1,4,3),(256,10,1),(-64,10,3),(-4,10,5),(-4,10,7),(1,10,9)$. Each reciprocal with original denominator $a n+c$ yields paired factors $2aj+c$ and $2aj+a+c$, with the second contribution additionally divided by 1024 and subtracted. Thus the slopes are 8 and 20, and the new geometric base is $1048576$. The Lean theorem preserves the sum supplied by its `HasSum` premise. The proof of the original sum's equality to $\pi$ and the separate residue/tail estimates are BEL-03. [Local source](../../library/Bellard%20%281997%29.pdf) · [Coefficient proof](../../lean/Normality/BellardPairs.lean)

## RIG-01, BAS-01 and FOU-05

For a bounded array $f$ with $|f|\le C$, shifting the first coordinate by one telescopes to a sum of $N$ endpoint differences $f(M,n)-f(0,n)$. Its magnitude is at most $2CN$. Dividing by $MN$ gives $2C/M$. Transposing the two indices gives $2C/N$ for the other shift. Applied to $f(T_a^mT_b^n x)$, these are the separate boundary errors for the commuting maps. For an empty rectangle the Lean convention sets its average to zero; the displayed estimates use positive transverse side lengths. [Rectangle proof](../../lean/Normality/RectangleAverages.lean)

Mathlib's `Nat.factorization_pow` gives the entire prime-exponent function for $b^k$, namely $k$ times the one for $b$. Evaluating at any prime gives BAS-01 directly. [Pinned Mathlib source](../../lean/.lake/packages/mathlib/Mathlib/Data/Nat/Factorization/Defs.lean)

The complex conjugate in the lag-$r$ product changes the sign of its real phase. The product is the exponential with phase $h(b^r-1)b^nx$. Fractional-part invariance holds by FOU-01. The finite van der Corput correlation bound from RQ-06 remains to be formalized. [Lag identity](../../lean/Normality/FourierLags.lean)

## HOT-02 · Length-dependent bound

Every start in the all-zero stream is an occurrence of the length-$k$ all-zero word. Its observed relative frequency is 1 at each positive cutoff, so dividing by the uniform target gives $b^k$. All other words are also bounded above by $b^k$ times the target, since no word count can exceed the total number of starts. At length one, the frequency 1 contradicts the target $1/b$ for $b\ge2$. [Lean proof](../../lean/Normality/HotSpotControls.lean)

## Self-audit and verification

All symbolic counts use the same number of starts and allow windows crossing the prefix boundary. In particular, with $d=0$ the discrepancy bound vanishes, and with the empty word both counts equal the cutoff. The long-period obstruction includes $b=m=2$, where the first two binary digits of $1/3$ are $01$. The radix approximation includes negative reals because it uses integer floor. Each asymptotic argument fixes the base, word and auxiliary shift before taking its prefix limit. The rectangle bound controls both side lengths separately. None of these results supplies a pointwise distribution estimate for $\pi$.

Lean 4.35.0 and Mathlib v4.35.0 (revision `56a005855ea17e0b0958f73ec801ae140b0a1679`) are pinned. From `lean/`, run:

```sh
export ELAN_HOME="$PWD/.elan-home"
export PATH="$ELAN_HOME/bin:$PATH"
lake build
lake env lean ../research/checks/lean-prefix-and-radix-axioms.lean
```

[Integrated build output](../checks/lean-prefix-and-radix-root-build.txt) · [Axiom audit script](../checks/lean-prefix-and-radix-axioms.lean) · [Axiom audit output](../checks/lean-prefix-and-radix-axioms.txt)
