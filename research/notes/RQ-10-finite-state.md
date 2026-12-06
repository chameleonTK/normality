# RQ-10 — Finite-state predictability and normality-preserving transformations

[Home](../../README.md) · [Information theory](../../wiki/12-information.md) · [Structural properties](../../wiki/05-structure.md) · [Backlog](../AGENT-TODO.md)

**Status: completed at the restricted-transformation gate.** Results are scoped to fixed base and fixed transformations. No finite model experiment is used as proof.

## 1. Three distinct models

Fix a finite alphabet $A$ and an infinite stream $x=x_1x_2\ldots$.

1. A **lossless finite-state compressor** is an injective finite-state transducer with an output and final-state convention that permits recovery of each input. For a fixed base, normality is equivalent to incompressibility by this class (Becher–Heiber, R14). The model includes finite control and output, not arbitrary memory.
2. A **finite-state prefix selector** has finitely many states, reads the prefix $x_1\ldots x_{n-1}$, and then decides whether to retain $x_n$. Agafonov's theorem says that if $x$ is normal and the selected subsequence is infinite, the selected subsequence is normal (in the corresponding alphabet/base formulation). The preceding-prefix convention matters.
3. A **general computable selector** may use unbounded memory and may inspect $x_n$ before deciding. For any normal binary $x$, the computable rule “retain position $n$ iff $x_n=0$” selects an infinite all-zero subsequence: normality guarantees infinitely many zeroes, but the selected output is not normal. This refutes a blanket computable-selection principle. It does not contradict Agafonov, whose selector must decide before seeing the current digit.

The converse form of Agafonov's theorem characterizes normality: a sequence is normal precisely when every finite-state prefix selector that produces an infinite output produces a normal output. The forward direction is the preservation theorem used here.

## 2. Proven transformation classes

### Rational affine maps

For fixed base $b$, if $x$ is normal and $a\in\mathbb Q\setminus\{0\}$ and $c\in\mathbb Q$, then $ax+c$ is normal to base $b$. This classical result is listed in the project ledger (R30, Theorem 2.4; R10, Theorem 6; R68, Theorem 1). The nonzero condition excludes collapse to a rational constant. It is a theorem about the real number's expansion after the map, not about applying an arbitrary digitwise map. No uniformity in the rational parameters is claimed.

### Zero-density digit edits

Suppose a base-$b$ digit sequence $x$ is normal and $y$ differs from it at a set $E\subseteq\mathbb N$ with $|E\cap[1,N]|=o(N)$. Fix a word of length $k$. An occurrence indicator at starting index $n$ can change only if its $k$-window meets an edited coordinate. At most $k|E\cap[1,N+k]|$ starting windows are affected. Dividing by $N$ gives $o(1)$ for each fixed $k$. Hence $y$ remains normal. This all-prefix counting argument is the local proof underlying the cited result R69, §0.9. The fixed-$k$ order is essential; no joint limit in $k,N$ is used.

These classes yield a defensible restricted preservation statement: rational affine maps with nonzero rational multiplier, and digit edits whose changed-coordinate set has asymptotic density zero, preserve base-$b$ normality. They do not imply preservation under arbitrary nonlinear functions or arbitrary digit transductions.

## 3. Finite-state dimension and entropy

For a fixed base, finite-state compressibility measures asymptotic savings attainable with finite memory. The cited equivalence between normality and finite-state incompressibility (R14; R46, Theorem 6.1) concerns this defined resource bound. It does not imply resistance to general-purpose compression or prediction with unbounded memory. Empirical cross-entropy of a fitted model is a finite-data quantity and cannot certify asymptotic finite-state dimension.

Agafonov selection is a sampling theorem for normal streams, not a claim that every subsequence of a normal sequence is normal. A non-automaton subsequence can be deliberately biased, e.g. selection by the current digit. Similarly, an arbitrary computable transformation of a real can map every input to a rational, so transformation hypotheses cannot be omitted.

## 4. Nonlinear and broader transformations

The sources checked here do not establish that a general nonlinear map (for example, squaring an arbitrary normal real) preserves normality. The safe classifications are the specific rational affine theorem, sparse digit modifications, and the finite-state prefix-selection theorem. A transformation's computability or continuity alone is not a substitute for the arithmetic/digit structure required by those results.

The proposed restricted class is therefore exactly the union of these three source-backed mechanisms, not a conjectural extension to all finite-state transductions. A broader transducer class would need an output normality theorem with explicit handling of variable output length, symbol coding, and prefixes; the sources cited here do not justify that generalization.

## 5. Audit and remaining scope

- The current-symbol selector counterexample applies to every normal binary stream and produces infinitely many selected zeroes by normality.
- The zero-density edit proof counts affected overlapping windows and holds at every prefix.
- The finite inequalities T41 and T42, the shifted density-zero limit, and the resulting normality equivalence T08 are machine-checked. The formal result concerns symbolic streams with substitutions at fixed coordinates. See [LEAN-03](LEAN-03-edit-windows.md).
- Rational affine preservation is attributed to the cited literature; no original proof was independently reconstructed in this note.
- The finite-state compressor model and Agafonov's selector model are distinct; neither is silently identified with unrestricted computation.
- Expert review is optional under project direction. This note's self-audit does not constitute independent expert review.

## References

Agafonov [R55]; Becher–Heiber [R14]; Bourke–Hitchcock–Vinodchandran [R46]; Léchine–Seiller–Simonsen [R47]; rational affine transformations [R10, R30, R68]; sparse edits [R69].
