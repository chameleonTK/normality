# 10 · Dynamical systems and measure rigidity

[Home](../README.md) · [Characterizations](04-characterizations.md)

**Established theory; sketches.**

The circle map $T_b(x)=bx\pmod1$ preserves Lebesgue measure, is mixing and ergodic, and corresponds to the digit shift with the uniform Bernoulli measure. By Birkhoff's ergodic theorem, for each integrable f, its orbit averages converge to the integral almost everywhere. Apply to radix interval indicators for normality.

A generic point for Lebesgue measure is one whose empirical orbit measures converge to it. Normality is precisely genericity for this map. The map is not uniquely ergodic: δ_0 is invariant, and the orbit of 1/3 under T_2 is periodic. Positive expansion rate log b therefore says nothing decisive about a particular orbit's normality.

## Orbit measures

$$\mu_N=\frac1N\sum_{n=0}^{N-1}\delta_{T_b^nx}.$$

For continuous circle test f, the difference between integrals of f and f∘T_b against μ_N is $(f(T_b^Nx)-f(x))/N\to0$. Compactness implies subsequential limits exist and each is invariant. To prove normality, show every accumulation measure is Lebesgue. Excluding atomic measures alone is insufficient; nonuniform non-atomic invariant measures exist, e.g. Bernoulli digit measures with unequal symbol probabilities.

## Independent bases

The maps T_2 and T_3 commute. Furstenberg's ×2,×3 measure conjecture predicts that a probability measure invariant and ergodic for the joint action is either supported on a finite orbit or Lebesgue. Rudolph–Johnson positive-entropy results establish important special cases. An orbit measure obtained from T_2 alone is not automatically T_3-invariant; neither joint invariance nor positive entropy may be assumed for π. Verify the exact ergodicity/entropy hypotheses before applying a rigidity theorem.

## Fractal measures

The middle-third Cantor measure is supported on numbers admitting ternary expansions with only digits 0 and 2. These points cannot be ternary normal. Classical Cassels–Schmidt results show that Cantor-measure-almost every point is normal in bases multiplicatively independent of 3. Hochman–Shmerkin provide broader fractal-measure equidistribution results (R19). These are measure-specific almost-everywhere statements, not statements about every point of the fractal.

For the perturbed recurrence $y_n=\{by_{n-1}+r(n)\}$ with $r(n)\to0$, the encoded point $x=y_0+\sum_{j\ge1}r(j)b^{-j}$ satisfies $d(y_n,\{b^nx\})\to0$. Thus equidistribution transfers exactly from the encoded multiplication orbit; the small forcing does not itself imply normality. See the proof and controls in [RQ-07](../research/notes/RQ-07-perturbed-dynamics.md).

Sources: [R02, R19, R23](../library/REFERENCES.md).
