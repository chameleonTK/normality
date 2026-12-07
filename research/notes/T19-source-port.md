# T19 · Finite-state prefix selection

## Source and statement

The source proof is Xiang Huang's Agafonov development ([R90](../../library/REFERENCES.md)),
pinned at revision `9b72ace84798af53333c64df723887e5659356ca`. The [vendored source
record](../../lean/Agafonov/README.md) identifies the license, local archive,
archive checksum and 23-module transitive closure.

The [local Lean interface](../../lean/Normality/FiniteStateSelection.lean)
fixes a base `b ≥ 2` and a deterministic selector with states `Fin q`.
If the input is symbolically normal, selection has unbounded output lengths,
and each finite input prefix selects the corresponding prefix of the proposed
output, then the output is symbolically normal. A companion theorem constructs
the unique output stream under the same infinitude condition.

The original binary theorem ([R55](../../library/REFERENCES.md), §§1–3,
p. 324) starts with a Bernoulli parameter `0 < p < 1` and proves a
collective property for finite-automaton strategies. Here the alphabet has
uniform symbol probabilities, giving the fair binary case at `b = 2`.
[R47](../../library/REFERENCES.md), §2 and Theorem 5, explicitly states
the binary normal-output formulation and describes selection of a symbol
using the prefix that precedes it. Separate AI-assisted review confirmed
that R55 uses aligned blocks and that R47 describes occurrences inside
the finite prefix. For a fixed positive word length \(k\), restricting
starts so the whole word stays in the prefix removes at most \(k-1\)
starts. The R90 and local counts coincide exactly under their shared
all-starts convention. The imported proof verifies the
deterministic uniform-alphabet preservation statement for every fixed
`b ≥ 2`.

## Scope and definition checks

- `Agafonov.Selector.select` uses `keep q` before processing the current
  letter, then advances by `step q a` whether or not the letter was selected.
  `Normality.finiteStateSelection_prefix_succ` expresses the same rule for
  truncations at consecutive input lengths, including the initial empty prefix.
- `Agafonov.Selector.InfiniteOutput` is unboundedness of finite output
  lengths and `Produces` is finite-prefix consistency at every input length.
  Neither premise supplies a positive-density bound. The imported proof
  obtains its needed bound from normality and infinite selection.
- `Agafonov.blockCount` and `Normality.occurrenceCount` both count the
  overlapping starts `0 ≤ i < N` on an infinite stream. Their equality holds
  at every `N`, including `N = 0`. Windows may extend beyond position `N - 1`.
- The imported definition quantifies over all list words, including the empty
  word. Its count is `N`, so its frequency is identically one for positive
  `N`. The local definition requires only positive word lengths. The bridge
  uses `List.ofFn` and `List.get` for the remaining words, and the imported
  real frequency equivalence to translate the integer discrepancy definition.
  Base and word are fixed before the limit in `N`.

The T19 interface concerns deterministic symbol selection by the preceding
prefix. Biased Bernoulli measures, probabilistic selectors, arbitrary
transducers and pointwise normality of a given constant are outside this scope.

## Proof in the imported source

An infinite selection on normal input eventually runs in a recurrent part of
the automaton with a finite word that forces a selection. The input contains
this word with positive limiting frequency. An output position can account
for at most the word length many occurrences, which gives a positive lower
bound for the output length divided by the input length.

A fair finite-state gambler on the output lifts to a fair gambler on the
input by leaving the output gambler's state and capital unchanged whenever
the selector skips a symbol. On normal input, sliding-window averages bound
the upper exponential growth rate of each fair gambler by zero. The density
bound and finite-prefix consistency transfer this bound to arbitrary output
prefixes. Conversely, failure of normality gives a fixed context whose next
symbol occurs too often along arbitrarily long prefixes. A fair gambler
tilted toward that symbol at the context has positive exponential growth
along those prefixes. This contradiction proves preservation of normality.

## Toolchain and verification

Upstream pins Lean `v4.31.0-rc2` and Mathlib
`96fd0fff3b8837985ae21dd02e712cb5df72ec05`. The local port uses Lean
`v4.35.0` and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
The bridge uses legacy imports so the upstream proof files can be copied
without edits. The focused build target is `lake build Normality.FiniteStateSelection`.
The vendored files all compile with their existing legacy-import and
deprecation warnings. A Lean declaration audit using `collectAxioms`
examined 305 declarations originating in the imported `Agafonov` modules
and found only `propext`, `Classical.choice`, and `Quot.sound`. The individual
`#print axioms` checks on `Agafonov.agafonov`,
`Agafonov.existsUnique_normal_output`, and
`Agafonov.isNormal_iff_blockFrequency_tendsto` each report these three.

The pinned integrated root build passed 9,239 jobs. The public bridge
checks and complete vendored dependency audit passed under the same pin.
[Combined evidence](LEAN-03-batch-verification.md)
