# LEAN-03 · Drafting batch

Opened 6 December 2026. This queue records the 14 rows from the previous
41-row checkpoint. The [7 December batch](LEAN-03-batch-verification.md)
accepted T18, T19, T34 and T38. T25 and T06 passed subsequent integrated checks.
T12 and T37 passed the scoped integrated build and combined axiom audit.
T21 subsequently passed an integrated build and axiom audit. T23 then passed the pinned root build and axiom audit. Three rows still need full-statement proofs.

The [PaperLib follow-up](RQ-15-paperlib-frontier.md#backlog-and-related-approaches) maps downloaded source to T16, T21, T22 and T24. The T24 symbolic hardness theorem is a model for the reduction; R13 §4.2 still supplies the simultaneous all-base construction. The previous [Bluhm audit](RQ-15-paperlib-audit.md#t22-compatibility-checks) gives the T22 port interface.

| Row | Source and current draft | Work still needed before integrated acceptance |
| --- | --- | --- |
| T06 | Schmidt R51, Satz p. 299. [Exact spectrum theorem and checks](T06-source-map.md#7-december-2026--full-spectrum-theorem-verified). | Verified in the pinned root build and T06 axiom audit. |
| T12 | Davenport–Erdős R08, Theorems 1–2. [Full polynomial concatenation proof](T12-polynomial-concatenation.md) is verified. | Complete after the scoped integrated build and combined axiom audit. |
| T15 | Becher–Heiber–Slaman R15, Algorithm 3.8, Theorems 3.9 and 4.3, or Lutz–Mayordomo R26, Theorem 5.5 with a checked model bridge. [Effective output interface and 7 December drafts](T15-source-map.md#7-december-2026--shared-discrepancy-and-refinement-lemmas-cost-model-separated): binary-prefix and polynomial-time targets, all-base simple normality, and unbuilt shared lemmas (R15 Lemmas 3.1, 3.3, 3.4, Corollary 3.2, canonical binary output). | Build the shared modules; prove R15 Lemmas 2.4 (bridge), 2.5, 2.6, t-sequences and Theorem 3.9; then a `TM2ComputableInPolyTime` witness with separate bounds for mathematical operations, operand bit lengths and machine simulation. |
| T16 | Aistleitner–Becher–Scheerer–Slaman R16, Theorem 1. [Discrepancy draft](T16-source-map.md) proves adjacent time/space additivity and the square-root bound's implication for normality. | Formalize the quantitative lacunary probability estimate and simultaneous nested interval construction, including the explicit \(3433b/\sqrt N\) and base-dependent cutoff. |
| T18 | Becher–Heiber R14, Dai–Lathrop–Lutz–Mayordomo R21, and Bourke–Hitchcock–Vinodchandran R46. [Pinned R90 source port and compatibility proofs](T18-source-map.md) cover fixed-alphabet finite-state incompressibility and the binary dimension-one equivalence. | Verified in the [integrated batch](LEAN-03-batch-verification.md). |
| T19 | Agafonov R55 and the R90 port, [local compatibility proof](../../lean/Normality/FiniteStateSelection.lean). | Verified in the [integrated batch](LEAN-03-batch-verification.md). |
| T21 | Cassels R67, p. 95. [Simultaneous normality for the fair Cantor measure](T21-source-map.md#7-december-2026--cancellation-and-simultaneous-normality) is verified. | Complete after the pinned root build and axiom audit. |
| T22 | Becher–Heiber–Slaman R17, opening theorem. [Verified effective witness](../../lean/Normality/T22.lean) satisfies absolute normality, the Liouville property and computability of its canonical binary prefixes. | Complete. [Axioms](../checks/T22-final-axioms.txt) · [Build](../checks/T22-root-build.txt). |
| T23 | Adamczewski–Bugeaud R18, Theorems 1 and 5. The pinned R92 arithmetic dependency and local digit bridge prove the unconditional result. [Proof and checks](T23-source-map.md#7-december-2026--unconditional-theorem-verified) | Complete after the pinned root build and axiom audit. |
| T24 | Becher–Heiber–Slaman R13. [Lean upper bound](../../lean/Normality/AbsoluteNormalBorel.lean) constructs the $\Pi^0_3$ presentations. | Prove the continuous hardness reduction through the R13 §4.2 nested refinement, including simultaneous control of dependent and independent base classes. |
| T25 | R20, pp. 1–2. [Gauss ergodicity and pointwise word frequencies](T25-source-map.md) establish joint existence. | Verified in the pinned root build and T25 axiom audit. |
| T34 | Shiokawa R39, Theorem p. 273. [Integrated Lean proof](LEAN-03-shiokawa.md) constructs the increasing sequence, checks the inclusive real counting envelope, and proves nonnormality by a fixed all-zero word. | Verified in the [integrated batch](LEAN-03-batch-verification.md). |
| T37 | Nakai–Shiokawa R52, p. 272. [Full quadratic discrepancy proof](T37-quadratic-discrepancy.md) is verified. | Complete after the scoped integrated build and combined axiom audit. |
| T38 | Bailey–Crandall R11, Theorem 4.8. [Integrated Lean proof and scope review](LEAN-03-bailey-crandall.md). | Verified in the [integrated batch](LEAN-03-batch-verification.md). |

## T34 interval construction

For fixed $g\ge2$ and $0<\theta<1$, choose $g^\theta<C<g^2$.
For every integer $j$ from a sufficiently large starting band onward, put
$B_j=\lfloor C g^{j\theta}\rfloor$ and select the first $B_j-B_{j-1}$
integers from $[g^j,g^{j+1})$. The cumulative count at the end of each
selected interval is $B_j$ minus the fixed initial offset. For
$g^j\le x<g^{j+1}$ the upper bound follows from $B_j < g^2 g^{j\theta}$.
Before the end of the selected interval, the cutoff is at most
$g^j+O(g^{j\theta})$ and the previous cumulative count is asymptotic to
$C g^{(j-1)\theta}$. The inequality $C>g^\theta$ gives the lower bound
there. After the end of the selected interval, the current cumulative
count is asymptotic to $C g^{j\theta}$, which exceeds $x^\theta$ throughout
the rest of the band for all sufficiently large $j$.

Fix $\eta$ with $\theta<\eta<1$. Eventually all selected offsets from $g^j$
are less than $g^{\lfloor\eta j\rfloor}$. Each selected numeral then has
at least $j-\lfloor\eta j\rfloor$ zero digits between its initial one and
its suffix. The constant-run obstruction applies after proving the
boundary ratio and the positive share of these runs. The full statement and these steps compile in the pinned focused build.
See the [proof note](LEAN-03-shiokawa.md) for the review scope.
