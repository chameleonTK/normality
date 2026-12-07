# T23 · Factor complexity and repeated prefixes

Adamczewski and Bugeaud’s Theorem 1 states that the radix factor count
of an irrational algebraic real satisfies \(p(k)/k\to+\infty\).
Their proof uses Theorem 5, a transcendence criterion for repetitions
with bounded preperiod relative to period. For integer bases its
exceptional number field is \(\mathbb Q\). See R18, Theorems 1 and 5 and
the proof of Theorem 1. [Local source](../../library/Adamczewski%20and%20Bugeaud%20%282007%29.pdf)

[FactorComplexity.lean](../../lean/Normality/FactorComplexity.lean)
implements the combinatorial reduction for streams. If the count is at
most \(\kappa k\), pigeonhole among the first \(\kappa k+1\) length-\(k\)
starts gives a match separated by \(d>0\). For \(k\le 4d\) use that shift.
For \(4d<k\), use the largest multiple of \(d\) at most \(\lfloor k/2\rfloor\).
Its length is at least \(k/4\), and each equality used to propagate the
original match starts inside its length-\(k\) interval. Either choice
gives a shift \(p\) between \(k/4\) and \(\kappa k\), with a subsequent
matching segment of length \(\lfloor k/2\rfloor\).

On arbitrarily large low-complexity \(k\), this gives unbounded \(p\) and
a starting index at most \(4\kappa p\). The word of length \(p\) repeats
through at least \(\lceil p/(3\kappa)\rceil\) positions of its second copy.
Lean uses the integer inequality \(3\kappa t<p\) for this prefix of the
second copy. The focused pinned build passed with 9,048 jobs.

This repetition condition also holds for periodic examples. To derive
the ledger theorem, apply it to the canonical expansion and establish
the arithmetic criterion for irrational values. The needed Subspace
Theorem consequence (or an alternate argument of the same strength)
remains outside the current draft.

## 7 December 2026 · Canonical-digit bridge and conditional theorem

**Status: T23 stays open.** Lean now proves every step of R18's derivation of Theorem 1 except the integer-base transcendence criterion (R18 Theorem 5 with \(\beta=b\)). That criterion enters as the explicit hypothesis `StammeringTranscendenceCriterion b`. No axiom was added.

### Lean declarations

[AlgebraicComplexity.lean](../../lean/Normality/AlgebraicComplexity.lean) is imported by the root and reuses `exists_long_repeat_of_factorComplexity_le` and `exists_unbounded_repetitions_of_frequently_factorComplexity_le`.

| Declaration | Content |
|---|---|
| `tendsto_div_atTop_iff_forall_eventually_lt` | \(p(k)/k\to\infty\) in \(\mathbb R\) iff \(\kappa k<p(k)\) eventually, for every natural \(\kappa\). This matches R18's \(\liminf p(n)/n=+\infty\). |
| `exists_frequently_le_mul_of_not_tendsto` | Otherwise some \(\kappa\ge1\) has \(p(k)\le\kappa k\) for infinitely many \(k\). |
| `isAlgebraic_fract_iff`, `irrational_fract_iff`, `isAlgebraic_ofDigits_radixDigits_iff`, `irrational_ofDigits_radixDigits_iff` | Canonical-digit bridge. `radixDigits b x` is the canonical expansion of `Int.fract x`, numbered from the first fractional digit. Discarding the integer part changes neither algebraicity over \(\mathbb Q\) nor irrationality. |
| `radixFloor_eq_of_radixDigits_eq`, `abs_radixOrbit_sub_lt_of_radixDigits_eq`, `abs_pow_mul_sub_lt_of_radixDigits_eq` | Equal digit windows of length \(w\) at positions \(m,n\) give an integer \(M\) with \(\lvert(b^n-b^m)x-M\rvert<b^{-w}\). The integer part of \(x\) is absorbed into \(M\). |
| `exists_strictMono_repetitions_of_frequently_factorComplexity_le` | A cofinal bound \(p(k)\le\kappa k\) gives strictly increasing positive periods \(p_n\), preperiods \(r_n\le4\kappa p_n\), and equal digits at \(r_n+t\) and \(r_n+p_n+t\) whenever \(3\kappa t<p_n\). |
| `forall_periodic_of_repeat` | The same repetition is periodicity on \([r,r+\lceil(1+1/(3\kappa))p\rceil)\): Condition \((\ast)_w\) with \(w=1+1/(3\kappa)\). |
| `exists_small_linear_forms_of_frequently_factorComplexity_le` | The resulting approximations \(\lvert b^{r_n}(b^{p_n}-1)x-M_n\rvert<b^{-w_n}\) with \(r_n\le4\kappa p_n\) and \(p_n\le3\kappa w_n\). These are R18's inequality (3) with an explicit constant. |
| `StammeringTranscendenceCriterion b` (definition) | R18 Theorem 5 at \(\beta=b\) in working form: an irrational \(\xi=\sum a_k b^{-(k+1)}\) whose digits have strictly increasing periods \(s_k\) on \([r_k,r_k+\lceil ws_k\rceil)\) with \(r_k\le Cs_k\), \(w>1\), \(C\ge0\), is transcendental. |
| `RepetitionTranscendence b x` (definition) | The weakest input actually used: the previous statement only for \(w=1+1/(3\kappa)\), \(C=4\kappa\) and the canonical digits of one real \(x\). |
| `repetitionTranscendence_of_criterion` | The criterion implies the weaker input for every irrational \(x\). |
| `tendsto_factorComplexity_div_of_repetitionTranscendence` | Algebraic \(x\) plus the weaker input give \(p(k)/k\to\infty\). |
| `tendsto_factorComplexity_div_of_stammeringCriterion` | **Conditional T23.** For \(b\ge2\), assuming the criterion, every irrational algebraic \(x\) has `factorComplexity (radixDigits b x) k / k → ∞`. |

### Source check and hypothesis matching

- **R18, local PDF.** Theorem 1 states \(\liminf p(n)/n=+\infty\) for every irrational algebraic number and integer base \(b\ge2\). Condition \((\ast)_w\) requires prefixes \(U_nV_n^w\), bounded \(\lvert U_n\rvert/\lvert V_n\rvert\) and increasing \(\lvert V_n\rvert\). Theorem 5 concludes "in \(\mathbb Q(\beta)\) or transcendental"; for \(\beta=b\) the irrationality hypothesis removes the rational case. Its proof truncates the expansion, completes it periodically, and applies Schlickewei's p-adic Subspace Theorem to \((b^{r+s},-b^r,-P)\) at the infinite place and the primes dividing \(b\).
- **Proof of Theorem 1.** R18 uses pigeonhole in the prefix of length \((\kappa+1)n_k\) and three cases, obtaining \(\lvert U_k\rvert\le\kappa n_k\), \(\lvert V_k\rvert\ge n_k/4\) and \(w\ge1+1/\kappa\). The local repetition lemma reaches a weaker overlap \(1+1/(3\kappa)\) and preperiod at most \(4\kappa\) periods. Both still satisfy \(w>1\) and bounded preperiod ratio, which is all Theorem 5 needs.
- **Checked conventions.** Digits are canonical, with no terminal run of \(b-1\) (`Real.digits`), and indexed from the first fractional digit. `Real.ofDigits (radixDigits b x) = Int.fract x`, so the integer part is discarded. Periods are made strictly increasing by iterating the unbounded-period lemma. Irrationality of \(x\) is equivalent to irrationality of the digit value.
- **R65.** Bugeaud–Evertse Theorem 2.1 strengthens the conclusion to \(\limsup p(n)/(n(\log n)^\eta)=+\infty\) for \(\eta<1/11\) by a quantitative Subspace Theorem. It is context only and is not used.

### The missing arithmetic statement

For fixed \(b\ge2\) and irrational real \(x\): if for some \(\kappa\ge1\) there are strictly increasing \(p_n\), preperiods \(r_n\le4\kappa p_n\), and canonical digits with \(d_{r_n+t}=d_{r_n+p_n+t}\) whenever \(3\kappa t<p_n\), then \(x\) is transcendental (`RepetitionTranscendence b x`). It follows from R18 Theorem 5 at \(\beta=b\), hence from the p-adic Subspace Theorem. Mathlib v4.35.0 contains Liouville's theorem but no Roth, Ridout or Subspace Theorem.

### External Lean source (externally reported, not imported)

- **Source.** Ralf Stephan, *Subspace-Theorems*, revision `2fc7bea12d398fbc8ea758ecb8516efe8e3ef33d` (6 November 2026), Apache-2.0. [Repository](https://github.com/rwst/Subspace-Theorems). It was found through arXiv:2610.30937, Appendix A, and arXiv:2611.16536, which report the Subspace Theorem formalization. Toolchain: Lean v4.35.0-rc3, Mathlib master `5e0c4e5239cb0a2d86d68a884bf52cfd963fce22` (25 September 2026). That commit is an ancestor of the pinned Mathlib v4.35.0, 438 commits earlier.
- **Matching declarations.** `Real.transcendental_ofDigits_of_forall_periodic` in `DiophantineApproximation/TranscendenceCriterion.lean` has exactly the hypotheses of `StammeringTranscendenceCriterion b`. It uses Mathlib's `Real.ofDigits`, the same function as the local digit bridge. `Real.tendsto_complexity_div_atTop` in `DiophantineApproximation/ComplexityTranscendence.lean` states T23 for `Function.complexity`, the `ncard` of the set of `List` factors.
- **What was checked.** The import closure of `ComplexityTranscendence` has 145 modules (47 `ArithmeticHeights`, 98 `DiophantineApproximation`, about 62,600 lines). A text scan found no `sorry`, `admit`, `axiom` declaration, `native_decide`, `implemented_by` or `@[extern]` outside line comments. The README reports only the three standard axioms. **This is an external report, not an axiom audit.**
- **What was not done.** Compiling the closure in the pinned environment was refused by the session's automatic safety check, which treats building externally downloaded code as outside the authorized scope. The temporary copy was removed. No external module was built, vendored or imported, and the project's Lean tree contains none of it.
- **Steps to close T23 with this source**, once authorized: vendor the 145 modules with the license at the pinned revision; adapt them to Mathlib v4.35.0 if needed; build and run `#print axioms` on `Real.transcendental_ofDigits_of_forall_periodic` and inspect its dependency graph; discharge `StammeringTranscendenceCriterion b` with it (the statements match). Optionally prove `Function.complexity s k = factorComplexity s k` and compare with the external Theorem 1. The 62,600-line build likely needs the Mac host: this session's VM has 3.9 GB of RAM, a 180-second limit per shell call, and no persistent background processes.

### Falsification controls

- **Rational:** \(1/3\) in base 2 has digits \(0101\ldots\) and \(p(k)=2\), so \(p(k)/k\to0\). It is algebraic, and its repetitions satisfy every combinatorial hypothesis, so `RepetitionTranscendence b (1/3)` is false. The conditional theorem therefore cannot drop irrationality, and it uses irrationality only to apply the criterion. `StammeringTranscendenceCriterion` itself assumes irrationality.
- **Sturmian (\(p(k)=k+1\)) and automatic numbers:** bounded \(p(k)/k\); R18 shows they are transcendental, consistent with the theorem. **Champernowne:** \(p(k)=b^k\), consistent.
- **Divergence without a rate:** the theorem gives no bound at any fixed \(k\). The Morse–Hedlund floor \(p(k)\ge k+1\) holds for every irrational and is not formalized here.

### Verification

- Lean 4.35.0 (aarch64 Linux build of the same release) and Mathlib v4.35.0 at `56a005855ea17e0b0958f73ec801ae140b0a1679`. The build ran in a VM copy of `lean/` whose sources match the project folder (`diff -r` clean), reading the project's pinned `.lake/packages` artifacts through a VM-local mirror. The shared-folder mount allows only about 1,000 open files per process, which a full Mathlib import exceeds.
- **Focused build:** `lake build Normality.AlgebraicComplexity` passed 9,050 jobs. [Log](../checks/T23-focused-build.txt)
- **Root check:** `lake build --no-build` replayed all 9,264 dependency jobs; the only remaining target was the root module. Compiling that module with Lake's generated command and setup file then succeeded (exit 0, 2 min 33 s, no warnings). A single `lake build` could not finish inside one 180-second call. [Record](../checks/T23-root-build.txt)
- **Axioms:** 15 new public theorems and the two reused repetition theorems depend only on `propext`, `Classical.choice` and `Quot.sound`. The module contains no `sorry`, `admit`, `axiom` or `native_decide`. [Script](../checks/T23-axioms.lean) · [Output](../checks/T23-axioms.txt)

## 7 December 2026 · Unconditional theorem verified

[AlgebraicComplexityVerified.lean](../../lean/Normality/AlgebraicComplexityVerified.lean)
proves `tendsto_factorComplexity_div_of_irrational_algebraic` for
every fixed integer base (b\ge2) and every irrational algebraic real.
The local canonical digits represent the fractional part. The previously
checked integer-part bridge preserves irrationality and algebraicity.
The final theorem has no stammering premise.

The first archive request failed to resolve GitHub's archive host.
A retry retrieved the pinned revision. The [source record](../../lean/R92/SOURCE.md)
lists the archive hash, Apache 2.0 license and four compatibility edits.
The port contains the 143 transitive Lean modules of the integer-base
criterion. The upstream Lake configuration and comparator were outside
the imported closure. A scan of the imported Lean files found no
proof placeholders or additional axiom declarations.

The binding `stammeringTranscendenceCriterion_of_two_le` checks
the identical Mathlib digit value, strictly increasing periods,
bound on the preperiod, and the half-open interval ending at
(r+\lceil wsceil). A separate AI-assisted scope review compared
the binding and final result with R18 Theorems 1 and 5 and R92's
working form. In particular, irrationality excludes the rational
exception for an integer base.

Lean 4.35.0 and Mathlib v4.35.0
(`56a005855ea17e0b0958f73ec801ae140b0a1679`) passed
`lake build Normality.AlgebraicComplexityVerified` (9,194 jobs)
and the integrated `lake build` (9,449 jobs).
`lake env lean ../research/checks/T23-r92-axioms.lean` checked
the finite-subspace intermediate result, the imported period
criterion, the compatibility theorem, and the unconditional T23
theorem. Each lists only `propext`, `Classical.choice` and `Quot.sound`,
including transitive dependencies.
[Focused build](../checks/T23-r92-focused-build.txt) ·
[Root build](../checks/T23-r92-root-build.txt) ·
[Axiom output](../checks/T23-r92-axioms.txt)
