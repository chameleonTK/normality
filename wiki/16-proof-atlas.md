# 16 · Proof-method atlas and failure modes

[Home](../README.md) · [Agent backlog](../research/AGENT-TODO.md)

This is a project synthesis rather than a published classification.

| Method | Proven success | Main obstacle for a fixed constant |
|---|---|---|
| Probability / Borel–Cantelli | Almost-everywhere normality | Cannot remove a specified point from exceptional set |
| Enumeration / concentration | Champernowne and Copeland–Erdős | Need a controllable combinatorial structure |
| Arithmetic digit estimates | Polynomial concatenations | Need distribution estimates rather than just density |
| Modular periods | Stoneham | Carries, period structure, uniform prefix control |
| Nested intervals | Computable absolutely normal numbers | Constructs a new point, not a prescribed one |
| Exponential sums | Equivalent Weyl test; metric results | Pointwise cancellation of lacunary phases |
| Ergodic / rigidity | Genericity, fractal measures | Extra invariance and entropy hypotheses |
| Finite-state / entropy | Characterizations and selection | Must prove incompressibility or entropy independently |
| Diophantine approximation | Complexity lower bounds | Too weak to ensure block frequencies |
| Perturbed recurrences | Reduction for arithmetic series | Equidistribution of the actual forced orbit unresolved |

## Reject these arguments unless a missing step is independently proved

- Full-measure normality ⇒ π normal.
- Irrationality or transcendence ⇒ normality.
- Each block exists ⇒ all frequencies are correct.
- A single large balanced prefix, or convergence on a sparse subsequence ⇒ normality.
- Chaotic map ⇒ all orbits uniform.
- Very rapid approximation by rationals ⇒ uniform digits.
- Normality in base 2 ⇒ normality in base 10.
- Sublinear Fourier sums averaged over x ⇒ sublinear sums at a prescribed x.
- Replacing an unproved statement by an equivalent entropy, dynamical or Fourier statement constitutes progress toward a proof without a new independent bound.

## Research hierarchy

First reproduce known proofs. Next isolate reusable lemmas, search for their sharp hypotheses and counterexamples, then attempt new results for explicitly parameterized families. Only then examine whether an independently proven lemma applies to a π-specific formula. Document negative results as valuable output.

Sources: [bibliography](../library/REFERENCES.md) and preceding wiki pages.
