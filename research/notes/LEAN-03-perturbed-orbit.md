# LEAN-03 — Perturbed multiplication on the circle

[Home](../../README.md) · [RQ-07](RQ-07-perturbed-dynamics.md) · [Theorem ledger](../THEOREM-LEDGER.md)

## Exact identity and bound

Fix an integer base $b\ge2$, an initial state $y_0\in\mathbb R/\mathbb Z$, and real forcing $r(n)\to0$. Write $[t]$ for the class of $t$ modulo one. Define $y_{n+1}=by_n+[r(n+1)]$ and

$$
\tau_n=\sum_{j\ge0}r(n+j+1)b^{-(j+1)},\qquad x=y_0+[\tau_0].
$$

The forcing is bounded, so each tail is absolutely summable by comparison with a geometric series. If $M$ bounds $|r(j)|$ for every $j>n$, Lean proves $|\tau_n|\le M/(b-1)$. Taking $M=\varepsilon(b-1)/2$ for all sufficiently large $n$ proves $\tau_n\to0$. Separating the first term gives $b\tau_n=r(n+1)+\tau_{n+1}$. Induction then gives $y_n+[\tau_n]=b^nx$ for every $n$. The quotient norm bounds circle distance by $|\tau_n|$.

## Distribution transfer

Uniform continuity on the compact circle makes the pointwise difference of each continuous test function on the two orbits tend to zero. Cesàro averaging preserves this limit. The first-$N+1$ empirical measures therefore converge weakly to the same probability measure whenever either does. With normalized Haar measure as the target, this is equivalence of circle equidistribution. The generic averaging lemma is in [`OrbitMeasures.lean`](../../lean/Normality/OrbitMeasures.lean). The tail, orbit identity, and transfer are in [`PerturbedOrbit.lean`](../../lean/Normality/PerturbedOrbit.lean).

## Self-audit

- Position $0$ is the initial state. The first forcing is $r(1)$ and the term $r(0)$ is unused. The exact equation holds at $n=0$. The convergence estimates apply to every sufficiently large index with the base fixed.
- The circle norm handles wrapping across an integer. Ordinary distance between representatives in $[0,1)$ can remain large even when circle distance tends to zero.
- For zero forcing the identity gives exact equality of the two orbits. With $y_0=0$ and $r(n)=b^{-n}$, the encoded point is $1/(b^2-1)$ and the unforced orbit is periodic. Thus decaying forcing alone cannot establish equidistribution. The sparse Liouville and Stoneham-coded controls in RQ-07 illustrate the same transfer with nonnormal and known normal encoded points, respectively.
- The result transfers a specified limiting distribution between the two orbits. The identification of circle equidistribution of the multiplication orbit with real digit normality is a separate part of the RQ-14 program.

## Sources

Lagarias (2001), Theorem 3.1 and Lemma 3.2, gives the orbit coupling and transfer. Bailey–Crandall (2001), Theorem 2.1, gives stability under asymptotically constant perturbations modulo one. Both were checked in the [local sources R56 and R30](../../library/REFERENCES.md).

## Verification

The module and full root build passed on Lean 4.35.0 and Mathlib v4.35.0, with 9,056 jobs in the full build. Lean's axiom audit of the main declarations reported only `propext`, `Classical.choice`, and `Quot.sound`. A separate Lean check evaluated the zero-forcing tail to zero.
