# T15 · Polynomial-time digit prefixes

Becher, Heiber and Slaman’s R15 Algorithm 3.8 produces an absolutely
normal number. Theorem 4.3 gives \(O(f(i)i)\) mathematical operations and
\(O(f(i)i^2)\) elementary operations for the first \(i\) digits in a
fixed base, for a computable nondecreasing unbounded \(f\). Section 4
distinguishes the two operation counts. The binary-prefix polynomial
time claim can use a concrete polynomial choice for \(f\).
[Local source](../../library/Becher%20et%20al%20-%20Polynomial%20time%20%282013%29.pdf)

The [Lean interface](../../lean/Normality/EffectiveNormality.lean)
defines the exact canonical binary prefix and its unary-length request
in Mathlib’s Turing-machine target. It proves prefix length and the
equivalence between all-base simple normality and absolute normality
used by the paper. It also shows how a witness in that model gives
computable digit prefixes without a time bound. The pinned focused
build passed with 9,061 jobs. The eventual implementation must supply a machine
or an explicit simulation from the source’s operations to the chosen
machine. An arithmetic-operation count alone cannot fill this gate.

Remaining work includes the effective interval refinement and its
simultaneous discrepancy proof, explicit output correctness, and the
bit-cost bound or a checked alternative in the pinned computation model.

## 7 December 2026 · Shared discrepancy and refinement lemmas; cost model separated

**Status: T15 stays open. New Lean was written without compilation at the user's request. Build and axiom checks are pending, to be run by another model.** [Axiom script](../checks/T22-T15-axioms.lean)

### Source structure (R15, local PDF)

- **§2.** Definition 2.3: simple discrepancy \(D(u,b)=\max_d\lvert\mathrm{occ}(u,d)/\lvert u\rvert-1/b\rvert\). Lemma 2.4: simple normality iff the prefix discrepancy tends to zero. Lemma 2.5 (Hardy–Wright shift argument): each tail sum of \(p_b(k,i)=\binom ki(b-1)^{k-i}\) is at most \(b^ke^{-b\varepsilon^2k/6}\) for \(6/k\le\varepsilon\le1/b\). Lemma 2.6: the explicit block length \(k\) beyond which fewer than a \(\delta\) fraction of blocks in each base \(b\le t\) have discrepancy above \(\varepsilon\).
- **§3.** Lemma 3.1 and Corollary 3.2: appending short low-discrepancy blocks keeps every intermediate prefix within \(2\varepsilon\). Lemma 3.3. Lemma 3.4: a \(b\)-adic subinterval of length at least \(\mu(I)/(2b)\). Definition 3.5 and Corollary 3.6: \(t\)-sequences. Algorithm 3.8, with its existence argument by comparing \(\mu(S)\) and \(\mu(N)\). Theorem 3.9: absolute normality when \(t_i\to\infty\), \(\varepsilon_i\to0\) and \(\lvert u_{i+1,b}\rvert/\lvert x_{i,b}\rvert<\varepsilon_{i+1}\).
- **§4.** Mathematical operations (\(+,-\), comparison, \(\times,\div\), \(\log\)) are distinguished from elementary operations. Values have \(O(-\log\mu(I))\) digits. Expensive operations (\(\times,\div\) with two non-small operands) cost \(O((-\log\mu(I))^2)\) elementary operations, the others \(O(g(x)(-\log\mu(I)))\). Intervals are stored as integer quadruples \(\langle a,b,m,b^m\rangle\). Lemma 4.1 (finding a \(b_2\)-adic subinterval), Lemma 4.2 (one stage in \(h(t,\varepsilon)\) times operations). Theorem 4.3: \(O(f(i)\,i)\) mathematical operations or \(O(f(i)\,i^2)\) elementary operations for the first \(i\) digits in any base, for any computable non-decreasing unbounded \(f\), by slowing the growth of \(t_i\) and \(1/\varepsilon_i\) through a clock on \(f\).

### Lean written this session (unbuilt, shared with T22)

| Declaration | File | Content |
|---|---|---|
| `SmallDiscrepancy`, `SmallDiscrepancy.mono`, `abs_count_sub_length_div_le` | [BlockDiscrepancy.lean](../../lean/Normality/BlockDiscrepancy.lean) | Definition 2.3 in multiplied-out, non-strict form \(\lvert\mathrm{occ}(u,d)-\lvert u\rvert/b\rvert\le\varepsilon\lvert u\rvert\), valid for the empty block. |
| `SmallDiscrepancy.append` | same | The concatenation observation before Corollary 3.2. |
| `SmallDiscrepancy.append_take` | same | Lemma 3.1, with \(\lvert u\rvert\le\varepsilon\lvert x\rvert\). |
| `SmallDiscrepancy.prepend` | same | Lemma 3.3. |
| `GoodExtension`, `SmallDiscrepancy.flatten_take` | same | Corollary 3.2 for an arbitrary finite list of appended blocks, each short relative to everything before it. |
| `exists_radixInterval_subset` | [RadixIntervalRefinement.lean](../../lean/Normality/RadixIntervalRefinement.lean) | Lemma 3.4 for intervals of length at most one, with the strict bound \(>L/(2b)\). |
| `binaryNormalityPrefix_eq_of_mem_Icc_of_irrational` and supporting lemmas | same | **Output correctness interface.** For irrational \(x\in[0,1)\) in \([k/2^n,(k+1)/2^n]\), `binaryNormalityPrefix x n` is the \(n\)-bit numeral of \(k\). The algorithm's stage interval is \(2\)-adic in the first coordinate of each \(t\)-sequence, so the output prefix is read from its left endpoint once its exponent is at least \(n\). |

### Exact remaining obligations

**Mathematics (independent of the machine).**

1. Lemma 2.5 (binomial tail bound) and Lemma 2.6 (block fraction), with the stated explicit \(k\).
2. Lemma 2.4 bridge: `SmallDiscrepancy` of the canonical prefix blocks `List.ofFn (radixDigits b x ·)` for all large \(n\) and every \(\varepsilon\) implies `isSimplyNormalReal b x`. This needs `occurrenceCount s (fun _ : Fin 1 => d) N = (List.ofFn (s ·)).count d`.
3. \(t\)-sequences (Definition 3.5, Corollary 3.6) and the existence step of Algorithm 3.8 (\(\mu(N)<\mu(S)\)).
4. Theorem 3.9 assembly with `isAbsolutelyNormal_iff_simplyNormal_in_all_bases`, using `SmallDiscrepancy.flatten_take`.
5. A concrete choice of \(t_i\), \(\varepsilon_i\) satisfying Theorem 3.9's ratio condition, with \(f\) a fixed polynomial.

**Cost model (tracked separately, as required).**

6. **Arithmetic operations:** count the mathematical operations per stage (Lemmas 4.1–4.2) as functions of \(t_i\), \(\varepsilon_i\) and the stage. Theorem 4.3 gives \(O(f(i)\,i)\) for \(i\) digits.
7. **Operand bit lengths:** prove every integer manipulated at stage \(i\) has \(O(-\log\mu(I_{i,t_i}))\) bits and that \(-\log\mu\) grows polynomially in the number of output digits. Bound expensive and non-expensive operations by \(O(\ell^2)\) and \(O(g\,\ell)\) bit operations, where \(\ell\) is that bit length.
8. **Machine simulation:** construct a `Turing.TM2ComputableInPolyTime` witness with input `List.replicate n true` and output `binaryNormalityPrefix x n`. This means implementing (or simulating) binary integer arithmetic, the \(t\)-sequence search and the discrepancy tests on Mathlib's TM2 model, with a polynomial bound on the total step count. That bound combines items 6 and 7 with the per-operation simulation overhead. Mathlib v4.35.0 offers no compiler from `Computable`, `Primrec` or `Partrec` to `TM2ComputableInPolyTime`, and as far as checked none to `TM2Computable` with this unary encoding. A direct machine or a verified simulation layer is therefore required.
9. **R26 alternative** (Lutz–Mayordomo): usable only after checking its computation model against item 8.

Computable output alone does not close T15. The T22 computability gate (`hasComputableBinaryPrefixes`) is a different, weaker obligation for a different real.

### Review

A separate AI-assisted proof-scope review (read-only, nothing compiled) confirmed the block-discrepancy lemmas match R15 in non-strict form; the non-strict versions imply R15's strict ones. It noted that Lemma 3.4's output range \(0\le k<b^m\) must be added for Definition 3.5. It also noted that Mathlib has almost no infrastructure for composing polynomial-time TM2 programs, so item 8 is the dominant engineering obligation. The output must have length exactly \(n\). The flagged compile issues were fixed before the files were placed on disk.
