# 02 · Examples, counterexamples and logical implications

[Home](../README.md) · [Wiki guide](README.md) · [Foundations](01-foundations.md)

**Status: established examples; elementary proofs unless marked otherwise.**

| Object | Property in indicated base |
|---|---|
| $1/3=0.333\ldots$ | Not simply normal in base 10 |
| $0.\overline{0123456789}$ | Simply normal in base 10, not fully normal |
| $L=\sum_{j\ge1}10^{-j!}$ | Transcendental; zeros have density 1 in decimal |
| Champernowne $0.123456789101112\ldots$ | Normal in base 10 |
| Concatenated primes $0.23571113\ldots$ | Normal in base 10 |
| Stoneham $\alpha_{2,3}$ | Normal in base 2, not normal in base 6 |
| Computable absolutely normal constructions | Absolutely normal, not Martin-Löf random |
| π, e, $\sqrt2$ | Normality in any integer base is unresolved in the baseline literature |

## Proofs of elementary counterexamples

A rational expansion is eventually periodic (long division has finitely many possible remainders). With preperiod length q and period p, at most q+p distinct words of any fixed length can start anywhere. For sufficiently large k, $b^k>q+p$, so some word is missing; a rational is never fully normal.

Simple normality does not imply irrationality: the decimal periodic example in the table has correct single-digit frequencies but never contains `00`.

The Liouville constant has at most $O(\log N)$ nonzero digits in its first N positions (a coarse bound suffices), so is not simply normal. Irrationality follows from unbounded zero gaps and infinitely many nonzero digits. Its transcendence follows from Liouville's theorem, not merely its sparse digits.

A disjunctive but non-normal sequence can be constructed by enumerating all finite words $w_j$ in increasing length order. Insert a zero run of length at least $j^2(1+\sum_{i\le j}|w_i|)$ before $w_j$. The proportion of nonzero symbols tends to zero, including at intermediate prefixes, because the inserted word lengths are negligible relative to the cumulative zero lengths. Each finite word nonetheless occurs.

## Implication chart

Absolute normality ⇒ base-b normality ⇒ simple normality. Base-b normality ⇒ disjunctivity ⇒ irrationality. Simple normality and disjunctivity are incomparable: the periodic example disproves one direction, the sparse construction disproves the other.

Algorithmic randomness is stronger than absolute normality; see [12](12-information.md). Transcendence alone implies neither normality nor simple normality.

## Finite-prefix impossibility

Every finite prefix can be continued by all zeros (rational), a balanced periodic cycle (simply normal only), or a normal tail. For a normal tail y, prefixing m digits gives $x=(a+y)/b^m$ and preserves base-b normality by a shift. There are also absolutely normal numbers in every nonempty interval by Borel's theorem. Thus finite observations alone cannot decide normality.

## Verification and source boundaries

Rational nonnormality is Lean-verified as T01, finite-prefix invariance as T50, and Champernowne and Copeland–Erdős in their respective construction bases as T10/T11. For every finite prescribed set of positive exponents, T35 also constructs a rational simply normal in each corresponding power of one base; no finite list of such tests forces full normality. [Rational proof](../research/notes/LEAN-03-wall-rational.md) · [Prefix proof](../research/notes/LEAN-prefix-and-radix.md) · [Classical constructions](../research/notes/LEAN-03-classical-concatenation.md) · [Finite-power control](../research/notes/LEAN-03-long-and-prefix-interpolation.md)

Stoneham's base-six failure of simple normality is now Lean-verified as T14; its positive construction-base normality proof T13 remains unformalized. See [07](07-arithmetic-series.md). The bibliography also retains claims about $\sqrt2$ in Carella, Uberti and Isaac (R43–R44, R61–R63). These are **externally reported** claims pending proof assessment here. The **source-checked** Stephan preprint (R60) refutes the TU condition used in Isaac's 2006/2011 route; this does not settle every later revision. The [dated literature audit](../research/notes/RQ-00-literature-audit.md) preserves these distinctions and leaves the classical normality questions open.

Sources: [R02, R03, R06, R07, R11, R15, R22](../library/REFERENCES.md).
