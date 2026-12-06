# 01 · Foundations and notation

[Home](../README.md) · [Wiki guide](README.md) · [Next: examples](02-examples.md)

**Status: established definitions; elementary derivations.**

A base is the number of available digit symbols. In base 10, the alphabet is 0 through 9; in base 2, it is 0 and 1. For an integer $b\ge2$ and real $x$, work with its fractional part $u=\{x\}=x-\lfloor x\rfloor$. Adopt the expansion not ending in an infinite string of $b-1$ digits.

$$u=\sum_{j\ge1}d_jb^{-j},\qquad d_j=\lfloor b^ju\rfloor-b\lfloor b^{j-1}u\rfloor.$$

For a word $w=(w_1,\ldots,w_k)$, write $A_b=\{0,\ldots,b-1\}$. Define the count by starting positions (including overlap):

$$C_w(N)=\sum_{n=0}^{N-1}\mathbf1\{(d_{n+1},\ldots,d_{n+k})=w\}.$$

This convention may use the next $k-1$ digits beyond a prefix of length $N$. Counting only complete words in that prefix changes the count by at most $k-1$ and does not change the limiting frequency for fixed k.

## Definitions

- **Simply normal in base b:** for every $a\in A_b$, $C_a(N)/N\to1/b$.
- **Normal in base b:** for every $k\ge1$ and $w\in A_b^k$, $C_w(N)/N\to b^{-k}$.
- **Absolutely normal:** normal in every integer base $b\ge2$.
- **Disjunctive:** every finite word occurs at least once; this implies each occurs infinitely often (apply the definition to repeated copies of the word).
- **Discrepancy:** a quantitative distance from a uniform distribution; see [09](09-fourier.md).

For example, a decimal-normal number has limiting frequencies 0.1 for `7`, 0.01 for `37`, and 0.001 for `000`. The order of quantifiers is essential: choose any fixed word and then let N grow.

## Quantifiers and local conventions

For fixed $b$ and $x$, normality means that for every $k\ge1$, every word $w$ of length $k$, and every $\varepsilon>0$, there is $N_0(b,x,k,w,\varepsilon)$ such that $|C_w(N)/N-b^{-k}|<\varepsilon$ for every $N\ge N_0$. The threshold need not be uniform in the length or tolerance. Its negation requires one fixed word and one fixed positive gap occurring at arbitrarily large cutoffs; changing the word with the cutoff does not suffice. [Quantifier audit](../research/notes/FND-12-quantifier-order-audit.md) · [Disproof audit](../research/notes/FND-15-disproving-normality-audit.md)

Lean verifies the canonical digit shift and floor identities (T43), the word/interval count equality (T44), and equivalence with the exact pinned Formal Conjectures definition (T46). The last bridge explicitly assumes $b\ge2$ and treats the upstream empty word. It imports no normality conjecture. [Radix proof record](../research/notes/RQ-14-radix-word-counts.md) · [Compatibility and source revision](../research/notes/RQ-15-compatibility.md)

The counting-endpoint difference above is $O_k(1)$ and hence $o(N)$ for fixed $k$. These notations describe an eventual bound and a ratio limit, respectively; they give no uniformity in growing $k$. The [counting-error audit](../research/notes/FND-09-counting-errors-audit.md) uses the local MIT asymptotics source R89.

## Exercises

1. Convert $5/8$ to binary using successive multiplication by 2. Answer: 0.101.
2. Count `11` in `11101` using complete overlapping blocks. Answer: 2.
3. Explain why observing each digit equally often is not sufficient for normality. See [02](02-examples.md).

## Sources

[R01, R02, R03, R83, R89](../library/REFERENCES.md). The Wikipedia article is an orientation source, not the authority for advanced proof claims.
