# RQ-14 HOT-01, HOT-05 and DIO-03 — Endpoint errors and rational approximants

**Date and scope.** 4 December 2026. The endpoint bound is a local derivation from circle geometry and finite counts. The BBP specialization uses the checked signed residue identity and tail bound T48, whose source is Bailey–Borwein–Plouffe (1997), Theorem 1 and §3, local R28. [BBP source audit](RQ-14-bbp-weyl-reduction.md) · [Bibliography](../../library/REFERENCES.md)

## Finite interval-count error

Let $A$ be the image of $[u,v)$ under the projection from $\mathbb R$ to the unit circle. For finitely many starts $i\in S$, suppose a candidate point $x_i$ and a true point $y_i$ satisfy $d(x_i,y_i)\le\delta_i$. If their membership of $A$ differs, then $x_i$ is within $\delta_i$ of at least one endpoint class.

Indeed, the closed circle ball of radius $\delta_i$ about $x_i$ is the continuous image of a closed real interval centered at any real lift of $x_i$. In particular it is connected. If the ball contains no frontier point of $A$, the interiors of $A$ and its complement partition it into two relatively open pieces. Both pieces cannot contain a point because the ball is connected. The frontier of the arc is contained in the two endpoint classes, so differing membership forces an endpoint into the ball. This argument uses circle distance even when the corresponding real representatives lie near opposite ends of $[0,1)$.

Each indicator difference now has absolute value at most the indicator that the candidate lies in the union of the closed endpoint neighborhoods. The triangle inequality for the sum gives
$$
|V_A(x;S)-V_A(y;S)|\le
\#\{i\in S:\ d(x_i,u)\le\delta_i\ \text{or}\ d(x_i,v)\le\delta_i\}.
$$
The union counts each start once. This also covers an empty set of starts, zero radius, and coincident endpoint classes.

## Exact BBP count at fixed hexadecimal length

Take $x_n=R_n\bmod1$, $y_n=16^n\pi\bmod1$ and
$\delta_n=1/[15(n+1)^2]$. The circle projection does not increase the real error, so T48 gives $d(x_n,y_n)\le\delta_n$ at every start.

For a fixed length $k$ and endpoint $e=a/16^k$, write the exact signed rational difference $R_n-e=p/d$ with $d>0$. Let $r=p\bmod d$ be its Euclidean remainder in $[0,d)$. Distance from the candidate to the endpoint is $\min(r,d-r)/d$, including for negative $p$. The closed neighborhood is therefore detected by the integer inequality
$$
15(n+1)^2\min(r,d-r)\le d.
$$
Test this formula at $a/16^k$ and $(a+1)/16^k$ and count the union of hits below any cutoff $N$. Lean checks that this gives the exact number $E_{k,a}(N)$ of candidate endpoint visits and an upper certificate for the interval-count error.

For a **fixed** $k$ and cell $a$, the condition $E_{k,a}(N)=o(N)$ is sufficient to transfer the limiting cell frequency from the candidate phases to the true orbit. At each fixed $k$, this is equivalent to $\max_a E_{k,a}(N)/N\to0$ because there are finitely many cells. To contribute a common constant to a hot-spot upper bound, it would suffice to have $\limsup_N E_{k,a}(N)/N\le C16^{-k}$ with $C$ independent of $k$ and $a$. These are distinct conditions. The finite certificate establishes neither limit or bound, and normality by the direct counting route would still require control of the candidate cell frequencies. The limits here hold $k$ fixed as $N$ tends to infinity.

For a fixed level, [`bbpGridEndpointHit_iff`](../../lean/Normality/BBPEndpointArithmetic.lean) reduces checking the full hexadecimal grid to one circle-distance test at the scaled residue. The [PaperLib follow-up](RQ-15-paperlib-frontier.md#hot-05--a-fourier-bound-for-the-existing-endpoint-certificate) derives the finite Erdős–Turán–Vaaler bound that this reduction makes available.

## Relation to radix rational approximants

For $b\ge2$, distance at most $\delta_n$ from the true circle phase $b^n x$ to the endpoint $a/b^k$ is equivalent to existence of an integer $j$ with
$$
\left|x-\frac{a+j b^k}{b^{n+k}}\right|\le\frac{\delta_n}{b^n}.
$$
To see this, subtract the endpoint in the circle group, choose the nearest integer to the difference in its real lift, and divide the resulting inequality by $b^n$. The numerator belongs to the congruence class $a\bmod b^k$. The displayed denominator need not be reduced. For two endpoints, count each **start** for which either congruence class works exactly once.

If a BBP candidate hits an endpoint at radius $\delta_n$, the true phase hits it at radius $2\delta_n$ by the triangle inequality. Thus a sufficient arithmetic estimate would give an $o(N)$ bound, for fixed $k,a$, on the number of starts $n<N$ with an approximant to $\pi$ of displayed denominator $16^{n+k}$, one of the two prescribed numerator classes modulo $16^k$, and error at most $2/[15\cdot16^n(n+1)^2]$. This is a count over all starts. A scalar lower bound of the form $q^{-2-\varepsilon}$ for individual rational approximations does not by itself exclude such errors for exponentially growing $q=16^{n+k}$.

## Audit and controls

- The wraparound pair $x=99/100$, $y=0$, with $A=[0,1/4)\bmod1$ and $\delta=1/100$, changes membership and lies exactly on the endpoint radius. This checks the weak inequality and rules out replacing it by a strict one.
- A candidate phase identically equal to a rational endpoint is counted at every start, even at radius zero. Thus shrinking radii cannot by themselves bound the visit count. The bound permits the same behavior for periodic or sparse controls whenever they repeatedly visit these neighborhoods.
- At $n=0$ the signed phase is $R_0=-13/15$. For length one, the cell $a=2$ counts the start $0$ and the cell $a=8$ does not. An exact Fraction calculation on $0\le n<12$ gives counts $1$ and $0$ for those cells, respectively. The finite results are controls and carry no asymptotic inference.
- A separate proof-scope review checked the circle wrapping, closed boundary, signed Euclidean remainder, positive denominators, numerator congruence and factor of two for transfer. Kernel verification and the declaration axiom check are recorded below.

[Circle and finite count proof](../../lean/Normality/EndpointVisits.lean) · [Exact BBP arithmetic](../../lean/Normality/BBPEndpointArithmetic.lean) · [Radix approximation](../../lean/Normality/RadixEndpointApproximation.lean) · [Build](../checks/RQ-14-HOT-01-root-build.txt) · [Axioms and finite controls](../checks/RQ-14-HOT-01-axioms.txt)
