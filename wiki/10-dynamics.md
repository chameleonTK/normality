# 10 · Dynamical systems and measure rigidity

[Home](../README.md) · [Wiki guide](README.md) · [Characterizations](04-characterizations.md)

**Established theory; sketches.**

The circle map $T_b(x)=bx\pmod1$ preserves Lebesgue measure, is mixing and ergodic, and corresponds to the digit shift with the uniform Bernoulli measure. By Birkhoff's ergodic theorem, for each integrable f, its orbit averages converge to the integral almost everywhere. Apply to radix interval indicators for normality.

A generic point for Lebesgue measure is one whose empirical orbit measures converge to it. Normality is precisely genericity for this map. The map is not uniquely ergodic: δ_0 is invariant, and the orbit of 1/3 under T_2 is periodic. Positive expansion rate log b therefore says nothing decisive about a particular orbit's normality.

## Orbit measures

$$\mu_N=\frac1N\sum_{n=0}^{N-1}\delta_{T_b^nx}.$$

For a continuous circle test $f$, the integral of $f\circ T_b-f$ against $\mu_N$ is $(f(T_b^Nx)-f(x))/N\to0$. Compactness gives weak subsequential limits. The implication from weak convergence to invariance under $T_b$ is machine-checked as T20. To prove normality, show every accumulation measure is Lebesgue. Nonuniform, nonatomic invariant measures include Bernoulli digit measures with unequal symbol probabilities. See the [Lean proof record](../research/notes/LEAN-03-orbit-measures.md).

## Independent bases

The maps T_2 and T_3 commute. Furstenberg's ×2,×3 measure conjecture predicts that a probability measure invariant and ergodic for the joint action is either supported on a finite rational orbit or Lebesgue. It remains open in general. Rudolph–Johnson positive-entropy results establish a rigidity case: under joint invariance and joint ergodicity, positive entropy for either of a multiplicatively independent pair forces Lebesgue measure. A single-map orbit limit is not automatically jointly invariant, and positive entropy is not maximal entropy. The explicit counterexamples and exact scope are recorded in [RQ-09](../research/notes/RQ-09-invariant-measures.md). Neither joint invariance nor positive entropy may be assumed for π.

For rectangular averages of $T_a^mT_b^n x$, shifting either coordinate changes a bounded continuous test average by at most twice its supremum norm divided by the corresponding side length. T54 checks that every given weak limit along rectangles whose two sides tend to infinity is invariant under both maps. The rigidity step also requires joint ergodicity and the relevant entropy condition. [Proof and controls](../research/notes/RQ-14-RIG-02-rectangle-limits.md)

Furstenberg's topological mixed-orbit theorem (R80, Theorem IV.1) gives density for an irrational point under a nonlacunary semigroup. Density of the mixed orbit does not give frequencies along a single base orbit. T57 verifies only that density of a single radix orbit implies occurrence of every finite word. The [REC/RIG roadmap](../research/notes/RQ-14-pi-normality-roadmap.md) keeps density, existence of an orbit law, and Lebesgue limiting frequencies separate.

Source access also differs: Rudolph's primary theorem was read, Johnson's extension was checked through the R73 survey, and Host's R71 was available only at abstract level. The wiki uses no stronger Host theorem with unchecked hypotheses. [Source/access record](../research/notes/RQ-09-invariant-measures.md)

## Fractal measures

The middle-third Cantor measure is supported on numbers admitting ternary expansions with only digits 0 and 2. These points cannot be ternary normal. Classical Cassels–Schmidt results show that Cantor-measure-almost every point is normal in bases multiplicatively independent of 3. Hochman–Shmerkin provide broader fractal-measure equidistribution results (R19). These are measure-specific almost-everywhere statements, not statements about every point of the fractal.

For the perturbed recurrence $y_n=\{by_{n-1}+r(n)\}$ with $r(n)\to0$, the encoded point $x=y_0+\sum_{j\ge1}r(j)b^{-j}$ satisfies $d(y_n,\{b^nx\})\to0$. Thus equidistribution transfers exactly from the encoded multiplication orbit; the small forcing does not itself imply normality. See the proof and controls in [RQ-07](../research/notes/RQ-07-perturbed-dynamics.md).

The recurrence identity, geometric tail estimate, and transfer of circle equidistribution are machine-checked as T26. See the [Lean proof record](../research/notes/LEAN-03-perturbed-orbit.md).

T55 further verifies that a multiplication orbit approaching a fixed finite set eventually belongs to it, with a rational initial point modulo one. For vanishing forcing, the corresponding encoded point is rational. This excludes a finite attractor for the BBP recurrence. T56 proves normality of $\pi$ in base 16 **conditional on** the strong finite-attractor-or-equidistribution dichotomy for that recurrence; the dichotomy remains unproved. [Finite-attractor proof and scope](../research/notes/RQ-14-REC-02-finite-attractors.md)

Sources: [R02, R19, R23, R30, R56, R67, R70–R73, R80](../library/REFERENCES.md).
