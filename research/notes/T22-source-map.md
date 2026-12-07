# T22 · Computable absolutely normal Liouville number

R17’s opening theorem constructs a real that is simultaneously
computable, absolutely normal and Liouville. Its algorithm refines
dyadic intervals while improving the Liouville exponent and
controlling discrepancies in more bases. Its measure argument is
localized to the current interval. [Local source](../../library/Becher%20et%20al%20-%20Liouville%20%282015%29.pdf)

[LiouvilleApproximation.lean](../../lean/Normality/LiouvilleApproximation.lean)
proves that the source’s integer-multiple approximation characterization
with irrationality agrees with Mathlib’s rational approximation
predicate. Multiplying a rational approximation by its denominator shifts
the exponent by one. It also proves existence and uniqueness of the
point of nested nonempty closed intervals with lengths tending to zero.
The pinned focused build passed with 2,305 jobs.

For the effective refinement, the remaining obligations include the
localized Fourier estimates in R17 §§2–3, the existence of a successful
candidate subinterval at each stage, and the quantitative discrepancy
transfer to every prefix. The endpoint conventions and effective search
must be sufficient to output canonical digits of the limit. A nested
interval sequence and a measure-one normality theorem alone do not
establish the construction.

## 7 December 2026 · Assembly, shared refinement lemmas and the Bluhm dependency

**Status: T22 stays open. New Lean was written without compilation at the user's request. Build and axiom checks are pending, to be run by another model.** [Axiom script](../checks/T22-T15-axioms.lean)

### Source structure (R17, local PDF)

- **Opening theorem.** There is a computable absolutely normal Liouville number.
- **§2.** Bluhm-type bump functions \(F_I\) supported in an interval \(I\) (Definitions 1–2). The set \(E(m,k)=\bigcup_{m\le q<2m,\ q\text{ prime}}\{x:\lVert qx\rVert\le q^{-1-k}\}\) (Definition 3). **Lemma 4**, cited from Bluhm (1998), Lemma 3.2: C² densities \(g_{m,k}\) supported in \(E(m,k)\) with \(\widehat{\Psi g_{m,k}}\) uniformly close to \(\hat\Psi\) at rate \((1+\lvert x\rvert)^{-1/(2+k)}\log\log\). The measures \(\nu_{I,m,k}\) (Definition 5) have total mass one for large \(m\) (Lemma 6).
- **§3.** Lemma 7 (Becher–Slaman, via LeVeque's inequality): small Weyl sums at finitely many frequencies give small discrepancy. Lemmas 8–10: \(\nu_{I,m,k}\)-most points of \(I\) have small discrepancy for blocks of \(\{s^jx\}\). Lemma 11: simultaneously for a finite set of bases. Lemma 12: closeness of two reals transfers interval discrepancy to a slightly larger interval for \(\langle\ell;s\rangle=\lceil\ell/\log_2s\rceil\) terms. Lemma 13: appending a short sequence at most doubles discrepancy.
- **§4.** Definition 14 (the Liouville condition for an interval). Algorithm 4.1: least-length, then leftmost, dyadic refinement subject to six conditions. Verification 4.2: Lemma 11 at \(\nu_{I,m,n+1}\) gives a set \(Y\) of measure at least \(1/2\) whose subinterval meets every condition, so the search succeeds at each stage. The limit's discrepancy then tends to zero in every base.

### Lean written this session (unbuilt)

| Declaration | File | Content |
|---|---|---|
| `MeetsLiouvilleCondition` | [LiouvilleAssembly.lean](../../lean/Normality/LiouvilleAssembly.lean) | R17 Definition 14 with an explicit integer numerator. |
| `irrational_of_isAbsolutelyNormal` | same | Absolute normality implies irrationality, via T01 in base 2. |
| `liouville_of_forall_meetsLiouvilleCondition` | same | Irrationality plus a Definition 14 interval for every exponent gives Mathlib's `Liouville`, through `liouville_iff_integerMultiple`. |
| `existsUnique_absolutelyNormal_liouville_of_intervals` | same | Nested closed intervals with vanishing length and Liouville stage conditions, whose common point is absolutely normal, give a unique absolutely normal Liouville point. Normality of that point is a hypothesis. |
| `pow_card_primes_ge_dvd_le` | same | Bluhm (1998), inequality (8): \(M^{\#\{p\ge M\text{ prime}: p\mid k\}}\le k\). |
| `exists_radixInterval_subset` | [RadixIntervalRefinement.lean](../../lean/Normality/RadixIntervalRefinement.lean) (shared with T15) | R15 Lemma 3.4: an interval of length \(L\le1\) contains a \(b\)-adic interval of length \(>L/(2b)\). Used for dyadic refinements of the current interval. |
| `floor_pow_mul_eq_of_mem_Icc_of_irrational`, `radixDigits_val_eq_of_mem_Icc_of_irrational`, `binaryNormalityPrefix_eq_of_mem_Icc_of_irrational` | same | **Endpoint handling.** An irrational point of the closed interval \([k/b^n,(k+1)/b^n]\) has \(\lfloor b^nx\rfloor=k\), so its first \(n\) canonical digits are the \(n\)-digit numeral of \(k\). R17's intervals are closed for Definition 14 and half-open for digits; irrationality of the limit makes the two agree. |
| `SmallDiscrepancy.append` | [BlockDiscrepancy.lean](../../lean/Normality/BlockDiscrepancy.lean) (shared) | Concatenation preserves a simple-discrepancy bound: the block-level form of R17 Lemma 13's mechanism. R17 uses interval discrepancy of orbit points, so a general interval version is still needed. |

### Bluhm source (received 7 December 2026)

The user added Bluhm (1998) and Bluhm (2000) to `library/` (R93, R94). Lemma 3.2 (= R17 Lemma 4) is proved in Bluhm §4 in three steps:

1. **Step 1:** \(\lvert\hat g_M(k)\rvert\le AM^{-1}\log M\) for all \(k\ne0\), and \(\le A\lvert k\rvert^{-1/(2+\alpha)}\log\lvert k\rvert\) for \(\lvert k\rvert>4MR^{-1}\). This uses inequality (8) (now drafted), the coefficient bounds (4) of the bump \(F_M\), and Condition 2.1, \(\#P_M\ge M/(2\log M)\), a prime-number-theorem lower bound.
2. **Step 2:** \(\lvert\widehat{\psi g_M}(x)-\hat\psi(x)\rvert\le BM^{-1}\log M\), from the Fourier-series expansion \(\widehat{\psi g_M}(x)=\sum_k\hat g_M(k)\hat\psi(x-k)\) and the \((1+\lvert x\rvert)^{-2}\) decay of \(\hat\psi\) for C² compactly supported \(\psi\).
3. **Step 3:** split the sum at \(\lvert x-k\rvert\ge\lvert x\rvert/2\).

R17's \(g_{m,k}\) uses parameter \(\alpha=k\) and primes in \([m,2m)\); Bluhm's \(\vartheta(x)=(1+\lvert x\rvert)^{1/(2+\alpha)}\cdots\) matches R17's rate.

### Exact remaining obligations

1. **Bluhm Lemma 3.2 in Lean:** the bump's Fourier coefficients (4), with \(c_0=1\), \(\lvert c_n\rvert\le1\) and \(\lvert c_n\rvert\le n^{-2}R^{-2}\); Condition 2.1 (Chebyshev-type lower bound for primes in \([M,2M)\), not found in Mathlib v4.35.0); the Fourier transform of (C² compactly supported) × (C² periodic) as a convolution with Fourier coefficients; the \((1+\lvert x\rvert)^{-2}\) decay; Steps 1–3.
2. **R17 Lemmas 6–11:** mass one of \(\nu_{I,m,k}\); Lemma 7 (LeVeque's inequality, Kuipers–Niederreiter Theorem 2.4); the second-moment Weyl-sum bounds under \(\nu_{I,m,k}\) (Lemmas 8–10); the finite-base union (Lemma 11). These are the localized Fourier estimates.
3. **R17 Lemmas 12–13** in interval-discrepancy form for orbit points, with the constants \(8\epsilon\) and \(2\epsilon\).
4. **Search validity (§4.2):** a positive-\(\nu\)-measure good set contains a dyadic interval meeting all six conditions of Algorithm 4.1. A dyadic interval of the required length inside \(E(m,n+1)\cap Y\) must be extracted from the support of \(\nu\).
5. **Limit properties:** discrepancy below \(128\epsilon_n\) on every prefix between stages implies normality in every base \(s\) (prefix limit with \(s\) fixed). Combined with `existsUnique_absolutelyNormal_liouville_of_intervals` this gives absolute normality and the Liouville property.
6. **Computability gate (separate from T15):** a `Turing.TM2Computable` witness for `binaryNormalityPrefix x` from unary input. The search compares finitely many rational discrepancy values and tests Definition 14 on dyadic intervals with explicit prime denominators. `binaryNormalityPrefix_eq_of_mem_Icc_of_irrational` then reduces output correctness to the \(n\)-bit numeral of a dyadic left endpoint at a stage with \(a_j\ge n\). Mathlib provides no general compiler from `Computable`/`Partrec` functions to `TM2Computable` with this encoding, so either such a simulation or a direct machine is required.

7. **Decidable Liouville certificate.** Definition 14 quantifies over every point of an interval, so it is only semi-decidable, yet Algorithm 4.1 takes a minimum over candidate intervals. The effective version must test a decidable certificate: one prime \(q\) and integer \(p\) with the whole dyadic interval inside \(\{x:\lvert qx-p\rvert<q^{-k}\}\), checked by rational arithmetic, as §4.2 constructs.
8. **Small bookkeeping:** stage 0 meets exponent 0 (take \(q=2\)); \(a_n\to\infty\); the limit lies in \([0,1)\); every prefix length \(n\) is reached by some stage with \(a_N\ge n\); `L11` and `L12` are explicit computable functions.

### Review

A separate AI-assisted proof-scope review (read-only, nothing compiled) found the statements faithful to R15 Lemmas 3.1, 3.3, 3.4 and Corollary 3.2, to R17 Definition 14 and to the endpoint convention. It found no claim that T22 or T15 is closed. It flagged one definite compile issue (an undetermined `k` in the binary-prefix rewrite), several fragile spots and two over-strong wordings ("underlies R17 Lemma 13", "inequality (8)"). All were fixed in the files before they were placed on disk. It added items 7–8 above. Nothing here establishes normality of any constructed real or computability.

## 7 December 2026 (continued) · Limit transfer and the T22 reduction

**Status: T22 stays open. Written without compilation; build and axiom checks pending.**

[R17LimitTransfer.lean](../../lean/Normality/R17LimitTransfer.lean) (imported by the root) formalizes the part of R17 §4.2 after the stages exist:

| Declaration | Content |
|---|---|
| `isUniformlyDistributed_of_grid`, `isNormalReal_of_grid` | If grid-interval count errors (endpoints \(p/m\), arbitrarily fine \(m\)) are eventually at most \(\varepsilon N\) for every \(\varepsilon\), the sequence is uniformly distributed. For the radix orbit this gives normality through Wall's theorem (T03). Outer and inner grid intervals sandwich \([u,v)\) with error \(2/m\). |
| `abs_fract_sub_le_of_mem`, `card_filter_fract_le_of_close`, `card_filter_fract_ge_of_close` | The counting core of R17 Lemma 12. If \(\lvert X_j-Y_j\rvert\le\eta\) except at \(E\) indices, visits of \(\{Y_j\}\) to \([u,v)\) lie between visits of \(\{X_j\}\) to \([u+\eta,v-\eta)\) minus \(E\) and visits to \([u-\eta,v+\eta)\) plus \(E\). The interval must stay \(\eta\) away from 0 and 1, which excludes wrap-around (R17's \(2\epsilon<u\), \(2\epsilon<1-v\)). |
| `card_filter_not_close_le_of_tail`, `abs_pow_mul_sub_pow_mul_le` | The exceptional indices of Lemma 12 are the last \(c\) positions, where \(s^j\lvert x-y\rvert\) may exceed \(\eta\). |
| `abs_intervalCountError_append_le` | R17 Lemma 13 in count form. |
| `existsUnique_absolutelyNormal_liouville_of_grid` | **T22 reduction.** Nested closed intervals with vanishing length, Liouville stage conditions, and grid control of every base's orbit of the common point give a unique absolutely normal Liouville number. |

R17 Lemma 7 is already verified as `finite_fourier_tests_control_arc` and `finite_fourier_tests_control_prefix` (FourierIntervalTests.lean). R17 states Lemma 7 with an explicit finite frequency set \(T\) and threshold \(\delta\); the verified form provides both.

**Remaining for T22 after this reduction:**

- **(A) Construction.** Nested dyadic intervals satisfying Algorithm 4.1, with stage existence from Lemma 11 (needs Lemmas 8–10 and Bluhm's Lemma 3.2), and the bookkeeping that instantiates the grid hypothesis of `existsUnique_absolutelyNormal_liouville_of_grid` from the stage conditions through Lemmas 12–13 as now drafted.
- **(B) Computability.** A decidable Liouville certificate and a `TM2Computable` witness.

**Condition 2.1 finding.** Mathlib's `Chebyshev.theta_ge` (\(\theta(n)\ge n\log2-\log(n+1)-2\sqrt n\log n\)) and `theta_le_log4_mul_x` (\(\theta(x)\le2\log2\cdot x\)) cannot give Bluhm's count of primes in \([M,2M]\): the leading terms cancel. They do give \(\theta(4M)-\theta(M)\ge2\log2\cdot M-o(M)\), hence at least \(cM/\log M\) primes in \((M,4M]\). The formalization should therefore use \(E(m,k)\) with primes in \([m,4m)\). Only the support of \(g_{m,k}\) and its Fourier decay are used downstream, so this changes no later statement. This is a recorded deviation from R17 Definition 3 and Bluhm Condition 2.1, not a change of theorem.

### Bluhm primes and support (7 December 2026, unbuilt)

[BluhmPrimes.lean](../../lean/Normality/BluhmPrimes.lean) (imported by the root) adds three declarations:

- **`card_primes_Ioc_four_mul_mul_log_ge`:** the explicit bound \(2\log2\cdot M-\log(4M+1)-4\sqrt M\log(4M)\le\#\{p\text{ prime}:M<p\le4M\}\cdot\log(4M)\). It follows from Mathlib's `Chebyshev.theta_ge` and `theta_le_log4_mul_x`, using \(\theta(4M)-\theta(M)=\sum_{M<p\le4M}\log p\). This is the widened Condition 2.1. The eventual form \(\#P\ge cM/\log M\) still needs \(\log(4M+1)+4\sqrt M\log(4M)=o(M)\).
- **`bluhmSet m k`:** R17 Definition 3 with primes in \([m,4m)\).
- **`exists_liouville_approx_of_mem_bluhmSet`, `meetsLiouvilleCondition_of_subset_bluhmSet`:** points of `bluhmSet m k` satisfy \(\lvert qx-a\rvert<q^{-k}\). A stage interval inside the support of \(\nu_{I,m,k}\) therefore meets R17 Definition 14. This interval-level certificate (one prime \(q\) for the whole interval) is also the decidable form needed for computability.

**Next T22 steps on path (A):**

1. The eventual prime count.
2. The bump \(F_R\): \(\int F_R=1\), \(\lvert c_n\rvert\le1\), \(\lvert c_n\rvert\le n^{-2}R^{-2}\).
3. Bluhm (5) and (9), and Step 1.
4. The \((1+\lvert x\rvert)^{-2}\) Fourier decay for C² compactly supported functions, and Steps 2–3.
5. R17 Lemmas 6, 8–11.

### Bluhm bump (7 December 2026, unbuilt)

[BluhmBump.lean](../../lean/Normality/BluhmBump.lean) (imported by the root) proves three facts about \(F_R(x)=\tfrac{15}{16}R^{-5}(R^2-x^2)^2\) on \([-R,R]\):

- **`integral_bluhmBumpPoly`:** \(\int_{-R}^{R}F_R=1\), from an explicit primitive.
- **`bluhmBumpCoeff_zero`:** the zeroth Fourier coefficient is 1 (Bluhm (4), \(a_0=1\)).
- **`norm_bluhmBumpCoeff_le_one`:** every coefficient has \(\lvert c_n\rvert\le1\).

For \(R<1/2\) these are the coefficients of the 1-periodic extension.

**Correction to Bluhm (and R17 §2.1):** \(F_R\) is \(C^1\) but not \(C^2\): \(F_R''(\pm R)=\tfrac{15}{2}R^{-3}\ne0\). The decay bound in Bluhm (4) still holds, by two integrations by parts on \([-R,R]\) with \(\int\lvert F_R''\rvert=(10/\sqrt3)R^{-2}\), which gives \(\lvert c_n\rvert\le(10/\sqrt3)(4\pi^2)^{-1}n^{-2}R^{-2}<n^{-2}R^{-2}\). This is the next obligation. Mathlib's `Real.fourierIntegral_deriv` needs global differentiability of \(F_R'\), so the interval version (`intervalIntegral.integral_mul_deriv_eq_deriv_mul`) is the route. Bluhm's Step 2 uses \(\psi\in C^2_c\) only for the test function \(\psi\), not for \(F_R\), so the correction does not affect the lemma.

### Bump decay and Bluhm Step 1 (7 December 2026, unbuilt)

**External proof candidate.** PaperLib R95 supplies a source-checked periodic kernel, prime count, Fourier series and uniform approximation estimate. The [PaperLib audit](RQ-15-paperlib-audit.md#t22-compatibility-checks) records the remaining adaptation for support, normalization and the logarithmic envelope. The local drafts and acceptance status are preserved.

- **[BluhmBumpDecay.lean](../../lean/Normality/BluhmBumpDecay.lean):** two interval integrations by parts (`integral_mul_bluhmPhase_ibp`), with \(F_R(\pm R)=F_R'(\pm R)=0\) and \(\lvert F_R''\rvert\le\tfrac{15}{2}R^{-3}\) on the support, give `norm_bluhmBumpCoeff_le`, \(\lVert c_n\rVert\le15/(4\pi^2n^2R^2)\), and `norm_bluhmBumpCoeff_le_inv_sq`, Bluhm's \(\lVert c_n\rVert\le1/(n^2R^2)\), for \(n\ne0\).
- **[BluhmStepOne.lean](../../lean/Normality/BluhmStepOne.lean):** `bluhmPrimes M` (primes in \([M,4M)\)) and `bluhmGCoeff`, Bluhm (5) taken as the definition of \(\hat g_M(k)\). It proves:
  - `norm_bluhmGCoeff_le_count`: \(\lVert\hat g_M(k)\rVert\le\#\{p\mid k\}/\#P_M\);
  - `pow_card_bluhmPrimes_dvd_le`: Bluhm (8), \(M^{\#\{p\mid k\}}\le\lvert k\rvert\);
  - `norm_bluhmGCoeff_le_decay`: Bluhm (9) with \(16M^2\) in place of \(4M^2\).

  With `card_primes_Ioc_four_mul_mul_log_ge` these give both cases of Step 1 once the eventual prime count is in place.

**Remaining for Bluhm Lemma 3.2:**

1. **Coefficient identification:** \(\hat g_M\) are the Fourier coefficients of the 1-periodic \(g_M(x)=(\#P_M)^{-1}\sum_pF_R(\{px\})\). This needs the periodic extension of \(F_R\) and the coefficient computation for \(x\mapsto F(px)\).
2. **The eventual prime count** (\(\#P_M\ge cM/\log M\)).
3. **Step 2:** \(\widehat{\psi g_M}(x)=\sum_k\hat g_M(k)\hat\psi(x-k)\) for \(\psi\in C^2_c\). This needs absolute convergence of the coefficient series, from Step 1's decay, and \(\lvert\hat\psi(\xi)\rvert\le B(1+\lvert\xi\rvert)^{-2}\).
4. **Step 3:** the split sum at \(\lvert x-k\rvert\ge\lvert x\rvert/2\).

After that come R17 Lemmas 6 and 8–11, then the construction bookkeeping and computability.

## 7 December 2026 (evening) · Drafts built; R17 Lemma 4 ported from PaperLib

**Status: T22 stays open.** The target is one witness with `isAbsolutelyNormal x ∧ Liouville x ∧ hasComputableBinaryPrefixes x`.

### Step 1 · The eight drafts build

All eight T22/T15 drafts now build in the pinned Lean 4.35.0 / Mathlib v4.35.0 environment: `BlockDiscrepancy`, `RadixIntervalRefinement`, `LiouvilleAssembly`, `R17LimitTransfer`, `BluhmPrimes`, `BluhmBump`, `BluhmBumpDecay` and `BluhmStepOne`. The fixes needed were:

- explicit exponent rewrites and `Pi.add_apply` in the derivative proofs;
- one goal split in `hasDerivAt_bluhmPhase`;
- `p : ℕ` binder annotations in `BluhmStepOne`.

All 42 public theorems in [the audit script](../checks/T22-T15-axioms.lean) depend only on `propext`, `Classical.choice` and `Quot.sound`. [Builds](../checks/T22-T15-focused-builds.txt) · [Axioms](../checks/T22-T15-axioms.txt)

### Step 2 · Bluhm estimate: PaperLib route chosen

The selective port compiled with only import changes. It is much shorter than finishing the local drafts, whose remaining items were the coefficient identification, the eventual prime count and Bluhm's Steps 2–3. [lean/PaperLib](../../lean/PaperLib/README.md) contains four files:

- `TakagiFunction`: unchanged;
- `BluhmGenerator`, `BluhmPrimeKernel`, `BluhmApproximation`: PaperLib `91adefe…`, with the TauCeti imports redirected;
- `Port/TauCetiFourier`: a 270-line selection replacing TauCeti's 52-module, 12,536-line closure. It keeps four decay lemmas and the derivative identity verbatim, and re-proves the two real-valuedness lemmas.

The `PaperLib` library is added to `lean/lakefile.toml`. Pinned builds pass. `Fourier.norm_fourier_mul_bluhmPrimeKernel_sub_le` (R17 Lemma 4), the kernel's normalization, its open and closed support localization, nonnegativity, periodicity and the eventual prime count all use only the three standard axioms. [Port evidence](../checks/T22-paperlib-port-axioms.txt)

**Compatibility with R17 (checked against the statements):**

| Aspect | PaperLib | Consequence for R17 |
|---|---|---|
| Prime window | Primes in \((M,2M]\). | Inside the local \([M,4M)\) window, and the same shape as R17 Definition 3. |
| Fourier convention | `𝓕 f ξ = ∫ e^{-2πixξ} f(x) dx`. | Agrees with R17's \(\hat f(x)=\int f(t)e(-2\pi ixt)\,dt\). |
| Support | Open: `distToInt (p x) < p^{-(1+k)}`. | Gives a strict distance bound, so Definition 14 can be certified by strict inequalities at both endpoints of a closed dyadic interval chosen inside one component. |
| Normalization | \(\int_0^1g=1\); no localized mass identity. | For a test density \(\psi\) with \(\int\psi=1\), the Lemma 4 estimate at \(\xi=0\) gives \(\int\psi g\ge1-\delta\,\theta_k(0)>0\). This replaces R17 Lemma 6's equality with a positive-mass bound, which is all §4.2 uses. |
| Envelope | Adds \(e\) inside the outer logarithm. | Only enlarges R17's envelope. Every upper bound R17 derives from \((1+\lvert\xi\rvert)^{-1/(2+k)}\) times logarithmic factors still holds, because the factors stay \(\le C_\epsilon(1+\lvert\xi\rvert)^{\epsilon}\). |

The local Bluhm drafts stay as independently verified supporting lemmas, but they are no longer on the critical path.

### Exact remaining obligations

1. **Second moment (R17 Lemmas 8–10)**, against \(\nu=\psi\,g_{M,k}\,dx\). The quantity \(\int\lvert L^{-1}\sum_{j<L}e(ts^jy)\rvert^2\,d\nu\) equals \(L^{-2}\sum_{j,j'}\widehat{\psi g}(t(s^{j'}-s^j))\). It is bounded by the ported estimate together with the decay \(\lvert\hat\psi(\xi)\rvert\le C(1+\lvert\xi\rvert)^{-2}\) (ported `one_add_norm_pow_mul_norm_fourier_le_of_tsupport_subset`). Off-diagonal frequencies satisfy \(\lvert t(s^{j'}-s^j)\rvert\ge s^{\max(j,j')-1}\).
2. **Lemma 7 and Lemma 11:** finite Fourier tests to interval discrepancy via the verified `finite_fourier_tests_control_prefix`. Then Markov's inequality over finitely many bases, frequencies and block lengths gives a good set of positive \(\nu\)-mass.
3. **Search validity and termination (§4.1–4.2):** a good point in the support yields a closed dyadic interval meeting all six stage conditions. The Liouville certificate is one prime \(q\) and integer \(p\) with strict inequalities at both endpoints. Each test is a decidable comparison of rationals, so the least-length, leftmost search terminates.
4. **Limit:** instantiate `existsUnique_absolutelyNormal_liouville_of_grid` (built) using `card_filter_fract_le_of_close`, `card_filter_fract_ge_of_close` and `abs_intervalCountError_append_le` (Lemmas 12–13, built), with each base fixed before the prefix limit.
5. **Computability:** a `Turing.TM2Computable` witness for `binaryNormalityPrefix x`. Output correctness is reduced by `binaryNormalityPrefix_eq_of_mem_Icc_of_irrational` (built) to the \(n\)-bit numeral of a dyadic left endpoint. The machine or a checked simulation of the rational search is still entirely open. Mathlib v4.35.0 has no compiler from `Computable` to `TM2Computable`.

## 7 December 2026 (late evening) · Non-effective R17 construction complete

**Status: T22 stays open.** Two of the three properties now hold for one explicit, non-effective witness. Computability of its binary prefixes is not proved.

**New theorem.** `Normality.exists_absolutelyNormal_liouville : ∃ x : ℝ, isAbsolutelyNormal x ∧ Liouville x` (Bugeaud's theorem, via R17's interval scheme). The witness is the common point of the nested dyadic intervals `stI σ`, as stated in `exists_absolutelyNormal_liouville_stI`. Every audited theorem uses only `propext`, `Classical.choice` and `Quot.sound`. [Axioms](../checks/T22-bugeaud-axioms.txt) · [script](../checks/T22-bugeaud-axioms.lean)

| Module | R17 role | Main results |
|---|---|---|
| `R17SecondMoment` | Lemmas 8–9: second moment | `integral_mul_norm_sum_sq_le`: \(\int f\,\lvert\sum c_je(\xi_jy)\rvert^2\le\sum_{j,j'}\lvert\hat f(\xi_{j'}-\xi_j)\rvert\) |
| `R17GoodPoint` | Lemmas 10–11 | Markov selection `exists_pos_forall_lt_one_of_sum_lt`; \(\theta_k\le A(1+\lvert\xi\rvert)^{-1/(2(2+k))}\); sums over dyadically separated frequencies; `exists_bluhmDensity_bounds`: \(\varphi g_{M,k}\) keeps half the mass of \(\varphi\), and every separated sum has mean square \(\le L\cdot\text{mass}+K\) |
| `R17Stage` | One step of Algorithm 4.1 | `exists_stage_interval`: from \(I=[a/2^m,(a+1)/2^m]\), a dyadic \(J\subseteq I\) of any large depth. \(J\) meets Definition 14 for \(k'\) (prime \(P\), denominator \(2^mP\), strict bounds) and every window sum at every point of \(J\) is below its threshold plus a transfer error. |
| `R17Construction` | §4.2 verification | Cube blocks \([n^3,(n+1)^3)\); stage windows and the union-bound budget `stage_budget`; the recursion `stState`; `stI_block_bound`; `isNormalReal_of_mem_stI` through the verified `schmidt_isNormalReal_of_stages`; the final theorem. |

**Changes from R17.**
- One fixed bump on \((3/8,5/8)\) is used throughout, with the affine chart \(y\mapsto(a+y)/2^m\), so the constants never depend on the stage interval.
- The Bluhm exponent is \(k'+1\) and the prime window satisfies \(M>2^{mk'}\), so the denominator \(2^mP\) certifies exponent \(k'\).
- Window ends stop at `wstart b D`. The transfer error to the whole of \(J\) is then at most \(2\pi t b^2\), so no junk digits occur between stages.
- Measure statements are replaced by integrals of nonnegative continuous densities.

**What is still missing for T22, stated exactly.**
1. *Effective witness:* `∃ x : ℝ, isAbsolutelyNormal x ∧ Liouville x ∧ Computable (binaryNormalityPrefix x)`, or equivalently with a primitive recursive digit function. `stState` uses `Classical.choose`, and its minimal depth `Dmin` involves the non-explicit constant `stageK`, so this sequence is not computable as defined.
2. *Bridge to the repository's machine model:* `∀ x, Computable (binaryNormalityPrefix x) → hasComputableBinaryPrefixes x`. Mathlib's `Turing.PartrecToTM2` compiles `ToPartrec.Code` to TM2. A bridge still needs three pieces: a finite-support `FinTM2` restriction, conversion from unary input to `trList`, and output decoding to `List Bool` with empty auxiliary stacks at halt.

**Plan for item 1 (next actionable step).** Keep the analytic layer as built and change only the selection rule:
- *Decidable stage test:* the dyadic containment and depth growth; the Liouville certificate as a bounded search over \(q\) with strict inequalities at both endpoints; and block-wise digit-interval counts at the left endpoint \(c/2^D\) on an explicit grid, with explicit tolerance and slack. Window bounds imply these counts for every point of \(J\) via `finite_fourier_tests_control_prefix`. The counts transfer from the left endpoint to all of \(J\) via `card_filter_fract_le_of_close` / `_ge_of_close`.
- *Unknown constants:* the parameter level \(p\) (Liouville exponent, bases, frequencies, tolerance) increases only when the least index meeting the level-\((p+1)\) test lies below a threshold \(T(m)\). Otherwise the search takes the least index at least \(T(m)\) meeting the level-\(p\) test. Stage existence at level \(p\) is monotone in the input depth \(m\) because the budget only needs \(m\) large. Hence the search always terminates, and the level increases infinitely often because \(m\) grows.
- *First sub-step:* expose an explicit upper bound on the depth produced by `exists_stage_interval` in terms of \(m\) and \(M_0\), and prove monotonicity of level-\(p\) existence in \(m\).

## 7 December 2026 (night) · Effective witness: normal, Liouville, explicit prefixes

**Status: T22 stays open.** Only the formal computability interface is missing.

**New theorems** (all with the standard axioms only; [axioms](../checks/T22-effective-axioms.txt) · [script](../checks/T22-effective-axioms.lean)):
- `effX_isAbsolutelyNormal : isAbsolutelyNormal effX` and `effX_liouville : Liouville effX`.
- `binaryNormalityPrefix_effX : binaryNormalityPrefix effX n = effPrefix n`. `effPrefix` is an ordinary executable Lean function: no `noncomputable`, no choice.
- `t22_of_computable_bridge`: if `effPrefix` is `Computable`, and if `Computable` functions \(\mathbb N\to\) `List Bool` have `TM2Computable` witnesses in the repository encoding, then the T22 target holds.

**Selection rule** (`R17Effective`):
- The state is \(((c,m),p)\): dyadic numerator, depth and level.
- Each stage searches a finite candidate list (depth at most `bnd p m`, numerator below \(2^D\)) for the highest level \(q\le p+1\) whose decidable `Test` passes. Level 0 always passes, so the search is total.
- `Test` has four parts:
  - containment;
  - depth growth \((q+6)(2m+2)\le D\) and \((q+2)^{10}\le D\);
  - one Liouville certificate \((q_0,A)\) with integer strict inequalities at both endpoints;
  - for every base \(b\le q+1\), digit \(d\) and cube-block piece, a lower bound on the left endpoint's count of positions in the digit interval shrunk by \(1/(4(q+1)^2)\).

**Proof structure:**
- `level_achievable`: every level is available once \(m\) is large. It combines the analytic stage `exists_stage_interval_strong` (explicit certificate and depth bound), the Fourier-count link `exists_count_of_window_bounds` (R17 Lemma 7) and the non-explicit constants of `level_constants`.
- `ep_eventually_ge`: levels tend to infinity. Once \(m\) exceeds all thresholds up to \(P\), the level rises by one per stage until it reaches \(P\), and never drops below \(P\) again.
- `dcnt_piece_bound`: the test controls every point of the interval. Positions near the end of a stage range are excluded, at most \(4(q+1)^2+2\) of them, and the upper bound follows from the lower bounds for the complementary digits.
- `effX_simplyNormal`: simple normality in every base, through `schmidt_prefix_littleO_of_stages`. Absolute normality then follows from `isAbsolutelyNormal_iff_simplyNormal_in_all_bases`.

**Exact remaining statements:**
1. `Computable effPrefix`. Plan: `Primrec effState` via `Primrec.nat_iterate`; each `Test` component rewritten with `List.all`/`List.any`/`List.foldr`. `Nat.clog`, used by `wstart`, needs a primrec replacement by bounded search. The pieces `nat_pow`, `nat_div`, `nat_mod`, `list_range`, `list_flatMap`, `list_findIdx` and `option_getD` all exist in Mathlib.
2. Bridge `Computable f → TM2Computable (unary) id f` for `f : ℕ → List Bool`. Plan:
   - `Nat.Partrec'`, then `ToPartrec.Code.exists_code`, then `PartrecToTM2.tr`;
   - restrict to the finite support `codeSupp` to obtain a `FinTM2`;
   - a preprocessing loop turning the unary input into `trList [n]` with `Λ'.succ`;
   - a postprocessing loop decoding one natural (the bits plus a leading 1) onto a Bool-alphabet output stack, leaving all other stacks empty.

## 7 December 2026 (late night) · `Computable` proved; only the TM2 bridge remains

`R17EffectivePrimrec` proves `primrec_effState`, `computable_effPrefix` and `computable_binaryNormalityPrefix_effX : Computable (binaryNormalityPrefix effX)`, with the standard axioms only. The pieces:
- a Boolean version `testB` of `Test`, with `testB_eq`;
- primrec combinators for `List.all`, `List.any` and `List.countP`;
- `wstartB`, a bounded-search replacement for `Nat.clog`;
- `find?` expressed through `findIdx`;
- `tryLevels` as a `Nat.rec`;
- `effState` as an iterate of `effStep`.

`t22_of_bridge` now reduces T22 to a single statement:

```lean
∀ f : ℕ → List Bool, Computable f →
  Nonempty (Turing.TM2Computable (fun n : ℕ => List.replicate n true) (id : List Bool → List Bool) f)
```

**Plan for the bridge** (Mathlib v4.35.0, `Mathlib/Computability/TuringMachine/ToPartrec.lean`):
1. Encode the output as one natural, \(2^n+\sum_i b_i2^{n-1-i}\), which is `Computable`. Pass through `Nat.Partrec'` to get a code `c` with `c.eval [n] = pure [k]` (`ToPartrec.Code.exists_code`).
2. Run `PartrecToTM2.tr` restricted to `codeSupp c Cont'.halt`; the finite support follows from `tr_supports`. This yields a `FinTM2` with four `Γ'` stacks.
3. Add a Bool input stack `k₀` and a Bool output stack `k₁`.
   - Preprocessing: pop `true` repeatedly and apply `Λ'.succ` to `trList [n]` on `main`, starting from `trList [0]`.
   - Postprocessing: pop `trNat k` LSB-first. Push `bit0`/`bit1` as `false`/`true` onto `k₁`, stopping at the leading `bit1` followed by `cons`, then clear `main`.
   - At halt the state must be `initialState` and every other stack empty, as `haltList` requires.
4. Correctness: `tr_eval` for the core, plus simulation lemmas for the two loops.

## 7 December 2026 (final) · T22 complete

**Status: complete.** `Normality.effX_t22 : isAbsolutelyNormal effX ∧ Liouville effX ∧ hasComputableBinaryPrefixes effX` holds for one witness, and so does `t22_computable_absolutelyNormal_liouville`. Both use only the standard axioms ([axioms](../checks/T22-final-axioms.txt)). The root file elaborates ([root build](../checks/T22-root-build.txt)).

**The bridge** (`TM2BridgeCode`, `TM2Bridge`), for any `Computable f : ℕ → List Bool`:
1. **Code.** `exists_code_unary` builds a `ToPartrec.Code` sending `List.replicate n 1` to `[encodeBits (f n)]`. It composes `lenCode` (a `fix` loop computing the length of a list of ones) with `Code.exists_code`.
2. **Machine.** `machine C : FinTM2` has:
   - stacks `Option (Option K')`: a Bool input stack, a Bool output stack and the four core stacks;
   - labels `pre | post | peek | core q`, with `q` ranging over the finite set `codeSupp C Cont'.halt`.
   The core program is `PartrecToTM2.tr`, relabelled by `mapStmt`, with `halt` turned into a jump to `post`.
3. **Proofs.**
   - `pre_reaches`: the unary input becomes `trList (replicate n 1)`.
   - `stepAux_mapStmt` and `reaches_lift`: core steps are simulated, staying in the support by `tr_supports` and `step_supports`.
   - `core_reaches`: the core run itself, via `tr_eval`.
   - `post_reaches`: `trNat (encodeBits L)` is decoded onto the output stack.
   - `machine_reaches`: the three phases joined end to end, then converted to `EvalsTo`.
