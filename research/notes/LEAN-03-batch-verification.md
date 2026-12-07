# LEAN-03 · Integrated verification of the current batch

**7 December 2026.** The root imports all 24 new proof modules, using
transitive imports for supporting modules. The pinned root build
completed successfully with **9,239 jobs**. Lean is 4.35.0 at
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc` and the checked-out
Mathlib revision is `56a005855ea17e0b0958f73ec801ae140b0a1679`.
The build emits upstream compatibility and deprecation warnings.
[Full build output](../checks/LEAN-03-batch-root-build.txt)

The combined audit prints the dependencies of **126 public theorems**:
all public theorems in the 24 new modules, declarations from the
changed shared modules, earlier T13 declarations and five imported
entry points. Its additional graph check traverses the transitive
axiom sets of **4,492 declarations** in the loaded project and vendored
modules. The only permitted axioms are `propext`, `Classical.choice`
and `Quot.sound`. The command succeeded with no `sorryAx` or other
unexpected dependencies.
[Check source](../checks/LEAN-03-batch-axioms.lean) · [Axiom output](../checks/LEAN-03-batch-axioms.txt)

| Row | Accepted result | Scope and review |
| --- | --- | --- |
| T18 | Finite-state incompressibility and binary finite-state dimension one | Pinned source plus local machine and rate bridges. Separate AI-assisted scope review. [Proof](T18-source-map.md) |
| T19 | Infinite deterministic finite-state prefix selection preserves normality | Uniform alphabet, all overlapping starts, preceding-prefix decision and unbounded output. Separate AI-assisted scope review. [Proof](T19-source-port.md) |
| T34 | Shiokawa’s nonnormal concatenation with both strict counting bounds | Inclusive real cutoff, fixed base and exponent, and one fixed violating word. Separate AI-assisted scope review. [Proof](LEAN-03-shiokawa.md) |
| T38 | Bailey–Crandall exponent-gap normality in its construction base | The source’s strong increment condition can be replaced by strict increase of the denominator exponents. Separate AI-assisted scope review. [Proof](LEAN-03-bailey-crandall.md) |

The ledger now has 45 accepted rows. T06, T12, T15, T16, T21, T22,
T23, T24, T25 and T37 have checked supporting declarations, with
the precise remaining premises and proof obligations in the
[draft queue](LEAN-DRAFT-QUEUE.md). Reviews here are AI-assisted
scope reviews. The claims about pointwise cancellation for π
and exact RQ-15.03 source reproduction remain open.
