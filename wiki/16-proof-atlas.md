# 16 · Proof-method atlas and failure modes

[Home](../README.md) · [Wiki guide](README.md) · [Agent backlog](../research/AGENT-TODO.md)

This is a project synthesis rather than a published classification. The [failed-approach registry](../research/FAILED-APPROACHES.md) records exact counterexamples, verification scope and repair tasks; the [external audit](../research/notes/RQ-15-external-audit.md) separates source reports from local checks.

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

## Current local proof map · 6 December 2026

| Mechanism | Verified local scope | Remaining obligation |
|---|---|---|
| Probability, orbit grids and entropy | T02 Borel; T03/T04 Wall/Weyl; T09/T31 uniform upper-frequency criterion; T17 fixed-length entropy | Independently prove the hypotheses at a prescribed constant |
| Powers, marginals and one-sided estimates | T35 unbounded aligned powers; T47 one-sided exact-target bounds; T49 unbounded all-start word lengths | Finite powers do not suffice; these criteria supply no new arithmetic estimates |
| Concatenation | T36 all-prefix growth/density criterion; T11/T10 independent classical constructions | Polynomial and broader arithmetic constructions retain their separate source/text status |
| Series and recurrences | T26 vanishing-tail transfer; T45 BBP identity; T48 exact residues; T55/T56 finite-attractor exclusion and conditional implication; T14 base-six Stoneham obstruction | T13/T38 positive arithmetic-series normality formalizations and the BBP dichotomy remain open |
| Endpoint and joint-orbit tools | T53 weighted differencing; T54 rectangular-limit invariance; T58–T60 endpoint errors and rational tests | Correlation cancellation, endpoint visit counts, joint ergodicity/entropy and single-orbit transfer |
| Source compatibility | T46 exact pinned upstream predicate; T50 finite-prefix invariance | External proof reproduction RQ-15.03 requires its actual source and dependencies |

The [wiki status index](README.md) links each subject to its proof records. The [coverage matrix](../research/notes/LEAN-COVERAGE.md) is authoritative for declaration-level status and saved build/axiom evidence. Text reconstruction, source checking and a platform report are separate evidence levels. A checked conditional theorem retains its premise; a checked definition bridge validates no unrelated external proof.

The [failed-approach registry](../research/FAILED-APPROACHES.md) also preserves the long-period counterexample, the restricted Machin obstruction and the need for declaration-specific axiom checks. Reopening a disconfirmed shortcut requires a stronger independently justified hypothesis, not a new name for the same conclusion.

Sources: [bibliography](../library/REFERENCES.md) and preceding wiki pages.
