# Learning foundations — separate continuation reviews

**Date:** 6 December 2026 (Asia/Bangkok). This record continues the separate reviews after [LEARN-20261206-review.md](LEARN-20261206-review.md). Reviews are language-model aids, not expert certification or formal proof verification. The reviewer owns only this record and preserves other agents' files.

## FND-09 — counting errors

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-09-counting-errors.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-09-counting-errors.md) drafts, [shared table illustration](../../learning/_includes/illustrations/counting-errors.svg), new `counting-errors` mascot case, relevant learning-log entries and the existing local full R89 PDF. Only this record was written by the reviewer.

### Findings and requested wording corrections

**No mathematical proof blocker found.** The definitions, independent counting bounds and checkpoints are correct. Two small public-wording corrections were requested before readiness:

1. **Precision, English worked example:** the sentence saying a bounded error is “after division by N” little-o of N blurs the distinction between the error function and its normalized value. State the step explicitly: `|E₁(N)|/N ≤ 2/(3N) → 0`, hence `E₁(N)=o(N)`. The existing `O(1)` bound already proves this; the request clarifies the scale rather than adding a lemma.
2. **Low-severity caption, Thai:** the figure is a table of finite values, not a plotted graph. Replace `จุดที่วาด` with `ค่าที่แสดง` or equivalent wording. Its values and mathematical caption claim are otherwise correct.

These requests were sent to the main agent. The reviewer did not edit either post. Final confirmation of the corrections belongs in an addendum below after integration.

### Mathematical audit

- **Signed Big-O:** the domain is positive integer cutoffs; `g(N)>0` is fixed. There must exist one constant `K>0` and positive integer threshold such that every later cutoff has `|E(N)|≤K g(N)`. Signed errors are correctly bounded in magnitude, finite initial exceptions are allowed, and the constant is not reselected at every `N`.
- **Little-o:** `|E(N)|/g(N)→0` is equivalent to every strict positive tolerance eventually bounding that ratio at every later cutoff. The threshold may depend on the tolerance. It is not enough to have one constant, selected cutoffs, a negative sign or an absolutely small error at a few points.
- **Scale distinctions:** `√N=o(N)` although the absolute error grows. `N/4=O(N)` but not `o(N)`. A constant error is `o(N)`. The examples `1+(-1)^N` and the alternating-zero counting error are bounded but do not converge as absolute error functions, correctly showing that Big-O alone does not require convergence. Choosing tolerance one correctly proves little-o implies Big-O; its converse fails.
- **Fixed word reformulation:** for fixed base, stream, nonempty word, target `q∈[0,1]` and one fixed all-starts counting convention, `E_w(N)=C_w(N)−qN` gives `C_w(N)/N−q=E_w(N)/N`. Thus the desired frequency limit is equivalent to `E_w=o(N)`. Both posts explicitly call this a reformulation and require an independent error argument, preventing a circular proof of a sufficient criterion.
- **Parameters:** constants and thresholds may depend on the fixed base, word/length, stream and other fixed data. Neither version claims uniformity over bases or word lengths that grow with the cutoff.
- **English independent bound:** in repeated `001`, writing `N=3m+r`, `r∈{0,1,2}`, gives exactly `m` ones and signed error `−r/3`, with magnitude at most `2/3`. Dividing this established bound by `N` proves the claimed little-o error and frequency.
- **Thai independent bound:** zeros in `010101…` give signed error zero at even lengths and `1/2` at odd lengths relative to `N/2`. Its magnitude is bounded by `1/2`, so the normalized error is at most `1/(2N)→0`. The “half occurrence” explanation correctly describes a difference from a possibly noninteger target, not a fractional digit count.

### Source inspection and exact controls

**Source-checked:** opened the existing complete 14-page local PDF, [MIT Lecture 06: Asymptotics](../../library/MIT%206.1200J%20-%20Asymptotics%20%282024%29.pdf), and read Definition 6 on p. 7, Definition 7 and Theorem 3 on p. 9. Its header names Z. Abel, B. Chapman and E. Demaine, Spring 2024, with revision 24 January 2024. The citations and R89 bibliography entry match those passages.

The source permits a signed real-valued function and positive comparison function on positive integers. Its strict `x>M` cutoff becomes `N≥N₀` by increasing the integer threshold by one. Its signed-ratio little-o definition and absolute-value tolerance formulation agree with the posts because convergence to zero is equivalent for a signed ratio and its magnitude. Requiring a positive Big-O multiplier is equivalent to the source convention: one may increase any usable multiplier to a positive one. No unrelated lecture theorem is imported.

**Verified here:** independently checked **140,000** exact periodic-error and elementary Big-O/linear-ratio identities over positive cutoffs `1,…,20000`. Checked both strict checkpoint thresholds through exact integer-square comparisons, avoiding floating-point boundary assumptions. These controls support the explicit algebra and limit arguments rather than substitute for them.

- **English checkpoint:** `3/N→0` and `1/√N→0`; `(N/4)/N=1/4` does not. Since `10001>100²`, every `N≥10001` has `1/√N<1/100`. The strict threshold is valid.
- **Thai checkpoint:** `|5√N|/N=5/√N→0`, whereas `|−2N|/N=2`. Since `250001>500²`, every `N≥250001` has `5/√N<1/100`. The negative linear error remains `O(N)` and fails little-o as stated.
- **Table illustration:** parsed its SVG labels. At `N=4,16,64`, the row `1/√N` is exactly `1/2,1/4,1/8`; the `1/4` row remains `1/4` in every column. The shared figure makes no claim about a limit from its finite entries. Both posts select the same distinct pose. This is source-level figure review, not browser rendering.

### Editorial/pairing gate and limits

Metadata matches `FND-09`/`fnd-09`, edition `rewritten`, order 90, explicit 2026-12-06 date, prerequisite `[FND-07]`, language counterparts and solved checkpoints. Each version's anchors match its five-section outline. Their independently structured signed-error examples and checkpoints preserve the same mathematics; the learning log records separate writing passes, which this reviewer did not observe directly.

The pair passes the substantive mathematical/editorial review subject to the two requested wording clarifications. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity updates remain with the main agent. No browser/mobile/MathJax visual acceptance, Lean build, mathematical novelty, research-status change, extra agent, private-state access or remote action is claimed by this reviewer.

### FND-09 wording clearance

**Verified here:** re-read only the two corrected passages. English now explicitly gives `|E₁(N)|/N≤2/(3N)→0` as the reason `E₁(N)=o(N)`. Thai now calls the table's finite entries `ค่าที่แสดง`. Both requests are resolved; no mathematical/editorial finding remains open. Final required builds and artifact checks are still the main agent's next step. The main agent reports standalone raster inspection of the table; this reviewer makes no browser or new visual-inspection claim.

### FND-09 integration update

The main agent reports final root and `/normality` builds/checks passing with **22 pages and 586 internal links**, plus all **four lab tests**. These are main-agent integration results, not reviewer reruns; browser visual limitations remain unchanged.

## FND-10 — simple normality

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-10-simple-normality.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-10-simple-normality.md) drafts, [shared illustration](../../learning/_includes/illustrations/simple-normality.svg), and new `simple-normality` mascot case. Also rendered and visually read the exact definition passages in both existing primary scans. Only this review record was modified.

**No mathematical/editorial blocker found.** Both posts define the fixed-base, every-single-digit condition, give independently structured periodic examples with all-prefix estimates, distinguish occurrence from the specified limiting frequency, and avoid inference from finite balance or an almost-everywhere theorem.

### Definition, examples and checkpoints

- The base is a fixed integer `b≥2`; digit values range from zero to `b−1`; `N` is a positive integer. Simple normality requires the limit `D_a(N)/N→1/b` for every digit, not merely existence of some limit. The tolerance formulation covers every sufficiently long prefix for each fixed digit. No simultaneous assertion about another base is made.
- The definition is first given for streams; application to a real number uses its canonical fractional digits, selecting the zero tail at a terminating ambiguity. The examples specify whole infinite streams, all of which fit their declared digit alphabets.
- **English positive example:** alternating binary `01` has equal counts at even lengths and a count imbalance of one at odd lengths. For each digit the normalized error is at most `1/(2N)` for every positive cutoff, proving simple normality without unpredictability.
- **English negative controls:** repeated `001` has `m` ones when `N=3m+r`, so its one share tends to `1/3` and zero share to `2/3`. Both occur infinitely often but fail the prescribed binary value `1/2`. The all-zero stream fails for the same explicit frequency reason. Appending zeros to a finite balanced sample correctly gives limiting zero share one.
- **English checkpoint:** repeated `0011` has count `2m+t` per digit at `N=4m+r`, `0≤r≤3`, with `0≤t≤r`. The signed difference from `N/2` is `t−r/2`. The answer's bound of three is loose but valid at every prefix and proves convergence after division by `N`. Repeated `0001` instead has limiting shares `3/4` and `1/4`; full-period/remainder counting controls its incomplete periods too.
- **Thai positive example:** in base three, the three `N=3m+r` rows for repeated `012` are correct. Every digit's count differs from `N/3` by at most `2/3`, giving normalized error at most `2/(3N)` at every positive cutoff.
- **Thai negative control:** in repeated `0012`, zero share equals `1/2` at every `N=4m`, `m≥1`. This sequence of arbitrarily large cutoffs suffices to disprove convergence to `1/3`; a negative result does not require proving an all-prefix positive criterion. For example, tolerance `1/12` fails at all such cutoffs because the error is `1/6`. No unproved inference from selected good cutoffs is used.
- **Thai checkpoint:** repeated `001122` has each count `2m+t` at `N=6m+r`, `0≤r≤5`, with `0≤t≤r`. The error from `N/3` is `t−r/3`; the stated magnitude bound of five is valid and yields `5/N→0` for every digit and every positive cutoff. Thus it is simply normal in base three.

### Independent controls and source inspection

**Verified here:** independent exact checks passed **190,000** per-digit prefix cases over `N=1,…,10000` for eight streams: binary `01`, `001`, all zeros, `0011`, `0001`, and ternary `012`, `0012`, `001122`. The exact full-period/remainder counts, both main error bounds, checkpoint bounds and negative multiple-of-four controls all agree. The displayed general counting arguments, not these finite tests, establish or refute the infinite properties.

**Source-checked visually:** rendered and read [Borel (1909)](../../library/Borel%20%281909%29.pdf), §11, printed p. 260 / PDF p. 14. It explicitly defines the per-prefix digit proportions and decimal simple normality through the limits `1/10` for all ten digits. Its neighboring probability-one assertions are present, but neither post invokes their proof or transfers a metric claim to a prescribed constant.

Also rendered and read [Niven–Zuckerman (1951)](../../library/ON%20THE%20DEFINITION%20OF%20NORMAL%20NUMBERS.pdf), §1, printed p. 103 / PDF p. 2. Its equation (1) gives limiting single-digit share `1/r` for every digit in a specified scale `r`. This supports the general-base definition, not an imported proof of the paper's later alignment or full-normality results. Source locators and attribution in both drafts are accurate. Existing local full scans suffice; no new reference or download is needed for this review.

### Figure, pairing and remaining gate

The shared figure labels binary `010101…` with zero/one shares `1/2` each. Both captions explicitly require an all-prefix proof rather than inference from the six visible digits. Parsed SVG labels agree; this is source-level inspection, not browser visual QA. The same include selects the same distinct pose in both languages.

Metadata agrees: `FND-10`/`fnd-10`, edition, order 100, explicit 2026-12-06 date, prerequisite `[FND-07]`, paired routes, solved checkpoints and five matching section anchors per version. The log records separate English/Thai writing passes, and the output preserves equivalent single-digit scope through intentionally different bases/examples. No claim about every longer word, absolute normality or a named constant follows from the lesson.

FND-10 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity updates remain with the main agent. The reviewer claims no browser/mobile/MathJax acceptance, Lean build, mathematical novelty, research-status change, additional agent, private-state access or remote action.

### FND-10 integration update

The main agent reports final root and `/normality` builds/checks with **24 pages and 646 internal links**, plus all **four lab tests**. These are reported main-session results rather than reviewer reruns; browser visual limits remain unchanged.

## FND-11 — normality in a fixed base

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-11-normality.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-11-normality.md) drafts, [shared target-frequency grid](../../learning/_includes/illustrations/normality.svg), and the `normality` mascot case. Read the exact Bugeaud Theorem 4.5 passage in the existing full local text; Niven–Zuckerman's equation (2) was visually read in the preceding source review. Only this review record was modified.

**No mathematical/editorial blocker found.** Both posts state normality through fixed-word overlapping frequencies, interpret the targets, distinguish finite counts from asymptotic requirements, and use a missing pair to disprove the converse from simple normality. Neither constructs a new normal number nor transfers an almost-everywhere claim to a prescribed constant.

### Definition, quantifiers and endpoint convention

- Fix an integer base `b≥2` and a specified stream over its `b` digit values. For each positive integer `k` and each fixed length-`k` word `w`, normality requires `C_w(N)/N→b^(−k)`. Both explicitly choose `k,w` before letting positive integer `N` tend to infinity. Tolerance thresholds may depend on the selected word and fixed data; no growing-word or uniform-in-base claim is made.
- `C_w(N)` counts the one-based starts `1,…,N`, testing `d_j,…,d_(j+k−1)`. Overlap remains allowed, and the last window can use digits through `N+k−1`. The denominator is the number of starts. Canonical fractional digits are selected when the terminology is applied to a real number.
- There are `b^k` words of length `k`; `b^(−k)` is the specified equal share, not an assumed probabilistic law. Leading zeros change length and therefore the target: the decimal examples `7/37/007` and `3/03/003` correctly have targets `1/10,1/100,1/1000` respectively.
- The contained-window source count differs from the chosen all-starts count by at most `k−1` for a fixed word. Dividing by `N` makes that discrepancy vanish at every sufficiently large cutoff. The posts correctly link the completed FND-06 proof and identify equal limiting conditions rather than equal finite counts.
- Setting `k=1` gives exactly simple normality. Alternating binary `01` omits `00` at every start, yielding limit zero instead of `1/4`. Repeated ternary `012` likewise omits `00`, yielding zero instead of `1/9`. Since the completed FND-10 examples prove simple normality, these controls rigorously disprove the converse without an unproved randomness or recurrence assumption.

### Finite examples and solved checkpoints

**Verified here:** the five binary windows of `001101` are `00,01,11,10,01`. Thus `01` has count two, while each other binary pair has count one. Their normalized counts sum to one because the five starts are partitioned by word type. The six-digit lookahead requirement is correct for `N=5,k=2`.

The five ternary windows of `012012` are `01,12,20,01,12`. The first two word types have count two each, `20` has count one, and the other six of the nine possible ternary pairs have count zero at this finite cutoff. The ratios sum to one. Specifying only this prefix is correctly distinguished from specifying the entire repeated stream.

- **English checkpoint:** word `10` occurs only at start four, giving count one and ratio `1/5`, against target `1/4`. A mismatch at one finite cutoff is not the negation of a limit, and does not certify the unspecified continuation either.
- **Thai checkpoint:** `0303` has the first three windows `03,30,03`, so `03` has count two and ratio `2/3`. Its decimal target is `1/100`, whereas the one-digit word `3` has target `1/10`. The text correctly refuses to infer an infinite failure or success from that one finite cutoff.

Independent finite calculations confirmed both complete window lists, multiplicities, ratio sums and checkpoints, and passed **6,000** missing-word/endpoint controls for the periodic binary/ternary examples at positive cutoffs through 1,000 and word lengths one through three. The general rule of the specified periodic stream proves the missing-pair statements; finite controls do not establish normality.

### Source and illustration audit

**Source-checked:** Bugeaud (2012), Theorem 4.5, printed p. 82 / PDF p. 100, states the equivalence between normality in fixed integer base `b≥2` and the equal frequencies `1/b^k` for all positive lengths and all words. Its count is the contained convention defined on p. 78. Niven–Zuckerman (1951), §1 equation (2), printed p. 103 / PDF p. 2, gives the standard block-frequency formulation and discusses its relation to historical definitions.

The posts accurately adopt the characterization as their definition and label the historical equivalence source-checked rather than reproved. No residue-class alignment theorem or probability-one proof is imported without reconstruction. The simple finite endpoint conversion is justified separately by FND-06, so source conventions are not silently conflated.

The shared SVG lists precisely the four binary two-digit words `00,01,10,11`, each with target `1/4`, under `b=2,k=2`. Its captions explicitly note that other positive lengths are also required. It is a grid of target conditions, not observed frequencies from a finite sample. Both posts use identical figure geometry and the same distinct pose. This source-level check is not a browser rendering audit.

### Pairing and remaining gate

Metadata agrees: `FND-11`/`fnd-11`, edition, order 110, date 2026-12-06, prerequisites `[FND-05,FND-07,FND-10]`, paired routes and solved checkpoints. Each language's five anchors match its outline. Independently structured binary and ternary examples preserve the same mathematical content; authorship sessions are recorded by the main agent, not independently observed by this reviewer. The topic remains the fixed-base normality condition and its interpretation.

FND-11 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity records remain with the main agent. No browser/mobile/MathJax acceptance, Lean build, mathematical novelty, research-status change, extra agent, private-state access or remote action is claimed by this reviewer.

### FND-11 integration update

The main agent reports final root and `/normality` builds/checks with **26 pages and 714 internal links**, plus all **four lab tests**. These are reported main-session results, not reviewer reruns; browser visual limits remain unchanged.

## FND-12 — quantifier order

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-12-quantifier-order.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-12-quantifier-order.md) drafts, [shared choice-order diagram](../../learning/_includes/illustrations/quantifier-order.svg), and new `quantifier-order` mascot case. Re-read Bugeaud Theorem 4.5 and the local RQ-08 §1 context. Only this review record was modified.

**No mathematical/editorial blocker found.** Both accurately unpack the fixed-base definition, track threshold dependence, prove finite-family synchronization, and illustrate the limitation of arbitrary fixed-index limits using expressly abstract arrays. They do not overstate that illustration as a digit-stream construction or a refutation of every uniform normality formulation.

### Logical form and bounds

- First fix the integer base `b≥2` and stream. The requirement is then `∀k≥1 ∀w∈A_b^k ∀ε>0 ∃N₀≥1 ∀N≥N₀`, with strict error `e_w(N)<ε`. Base, stream, length, word and tolerance may influence the threshold; later cutoff `N` may not require a fresh choice. The all-starts count and positive-cutoff error `|C_w(N)/N−b^(−k)|` are explicit.
- Selected good cutoffs alone do not supply the last universal quantifier. Both correctly require an argument controlling intervening lengths, without forbidding a valid subsequence-plus-interpolation proof.
- **English conditional estimate:** if an independently proved `e_w(N)≤K_w/√N` holds for every `N≥M_w`, choosing `N₀≥M_w` and `N₀>(K_w/ε)²` ensures strict tolerance at every later cutoff. With `K_w=3`, `M_w=100`, `ε=0.1`, threshold 901 is valid. The estimate is expressly hypothetical, not asserted for every stream.
- **Thai conditional estimate:** if `e_w(N)≤A_w/N` is independently known for every `N≥M_w`, `N₀≥M_w` and `N₀>A_w/ε` suffice. With `A_w=12`, `M_w=80`, `ε=0.02`, threshold 601 is valid. Constants and the first valid cutoff are fixed with the word/data.
- A finite family at one tolerance has a common threshold equal to the maximum of its individual thresholds. In fixed base there are finitely many words of any fixed length, and finitely many words of lengths at most fixed `K`; the argument therefore applies to those families. Existence of the maximum supplies no quantitative rate without estimates of its entries.

### Abstract diagonal controls and error scale

- **English:** `u_k(N)=1` when `N<2^k`, otherwise zero. Every fixed row is eventually zero, but the diagonal `k=N` is identically one since `N<2^N` for every positive integer `N`.
- **Thai:** `u_k(N)=1` when `N<k`, otherwise zero. Every fixed row is eventually zero, but `k=N+1` gives one forever.
- Both examples are correctly labelled abstract arrays, not realizable word counts from one stream. The texts explicitly acknowledge cross-length constraints on genuine counts and do not claim all stronger uniform absolute-error formulations of normality are false. Their conclusion is limited to the lack of a diagonal guarantee from an arbitrary collection of fixed-index limits.
- Absolute frequency error and target-relative error are correctly distinguished: the target `b^(−k)` shrinks as length grows, so absolute smallness alone does not promise smallness relative to that target. No unsupported equivalence or uniformity theorem is introduced.

### Checkpoints, exact controls and figure

**Verified here:** independent exact checks passed **46,000** threshold, abstract-array and finite-maximum controls. Strict square-root comparisons used rational-square inequalities rather than approximate roots. They corroborate the written general arguments; they are not claims that the conditional counting estimates hold in any new stream.

- English checkpoint: `2³/N=8/N<0.01` for all `N≥801`; `max(801,120,600)=801` supplies a common threshold for the stated finite family.
- Thai checkpoint: `3²/N=9/N<0.01` for all `N≥901`; combining thresholds 901, 300 and 1500 gives 1500.
- The two worked thresholds are strictly sufficient: `3/√901<0.1` and `12/601<0.02`, with their original validity thresholds also satisfied.
- Parsed SVG labels and arrow order agree with the prose: choose `k,w`, then `ε>0`, then `N₀`, then control every `N≥N₀`. Base/stream are already fixed in the text and need not be shown in the compact diagram. Both posts use the same diagram/pose; no browser rendering is certified.

### Sources, pairing and remaining gate

Bugeaud Theorem 4.5, printed p. 82 / PDF p. 100, explicitly places every fixed positive length and word before the frequency limit. The posts correctly label that formulation source-checked and supply their own elementary unpacking and examples. Local RQ-08 §1 reinforces fixed-parameter all-prefix scope but is not used to transfer an unproved rate or a normality theorem.

Metadata agrees: `FND-12`/`fnd-12`, edition, order 120, date 2026-12-06, prerequisite `[FND-11]`, paired routes, independent solved checkpoints and six matching section anchors per version. Separate writing passes are recorded by the main agent; the resulting English and Thai expositions have equivalent mathematical scope with intentionally different examples. No new stream's normality or uniform absolute-error theorem is claimed.

FND-12 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity updates remain with the main agent. The reviewer makes no browser/mobile/MathJax acceptance, Lean-build, novelty, research-status, extra-agent, private-state-access or remote-action claim.

### FND-12 integration update

The main agent reports final root and `/normality` builds/checks with **28 pages and 778 internal links**, plus all **four lab tests**. These are reported main-session results, not independent reviewer reruns; browser visual limitations remain unchanged.

## FND-13 — absolute normality

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-13-absolute-normality.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-13-absolute-normality.md) drafts, [shared all-base diagram](../../learning/_includes/illustrations/absolute-normality.svg), and `absolute-normality` mascot case. Rendered/visually read Borel's exact definition page and read Bugeaud Definition 5.1 in the existing local full text. Only this review record was modified.

**No mathematical/editorial blocker found.** Both introduce one fixed real value satisfying full normality in every integer base, explain allowed threshold dependence, use explicit rational failures without overstating them as base-separation examples, and distinguish a definition from an existence, metric or base-transfer theorem.

### Definition and logical scope

- One real number `x` remains fixed throughout every integer base `b≥2`. Each base supplies its own canonical fractional expansion and digit alphabet. For every fixed positive length `k` and word `w` in that base, the all-starts ratio must tend to `b^(−k)`. Base/length/word choices precede the positive-cutoff limit.
- Thresholds may depend on the fixed value, base, word and tolerance; the definition requires no single rate across all bases. The identical visible word `01` correctly has targets `1/4,1/9,1/100` in bases two, three and ten, on different expansions of the same value.
- Absolute normality implies normality in each selected base directly. A result for a finite list does not by itself cover the other bases; both correctly allow a separately justified transfer argument instead of claiming such transfer is impossible.
- Constructing different values for different bases is explicitly distinguished from constructing one value for every base. No existence proof or probability-one result is assumed by writing the property.

### Rational controls and checkpoints

- **English:** the binary alternating expansion of `1/3` is justified by the exact finite geometric sum `Σ(m=1,…,M)4^(−m)=(1/3)(1−4^(−M))`. It is canonical and simply normal, but omits `00`, so it is not fully normal in base two. Its ternary canonical expansion `0.1000…` has zero proportion `(N−1)/N→1`, failing even simple normality in base three. The alternative ternary maximal tail is correctly noted as unselected.
- **Thai:** binary `1/2=0.1000…` has limiting zero share one and fails simple normality. The exact sum `Σ(j=1,…,M)3^(−j)=(1/2)(1−3^(−M))` proves its all-one ternary expansion. Ternary digit one is not the maximal digit two, so that expansion is canonical; one has proportion one rather than `1/3`. Both bases fail simple normality.
- Both versions expressly state that these controls do **not** exhibit a value normal in one base and nonnormal in another. A differing digit string or single-digit behavior is not used as a substitute for that stronger separation theorem. Failure in just one base already excludes absolute normality.
- **English checkpoint:** bases two through 100 inclusive number exactly 99. They form a finite subset of the infinitely many required bases; the answer does not deny separately proved transfer results.
- **Thai checkpoint:** a proved limiting share zero for base-five word `00` differs from target `5^(−2)=1/25`, so it refutes base-five normality and therefore absolute normality. Merely seeing no such word in a finite sample does not justify that limiting premise; the answer explicitly preserves the distinction.

**Verified here:** independent exact checks passed **20,200** finite geometric-sum and digit-count identities, including 100 partial sums for each expansion and positive cutoffs through 10,000 for the terminating/all-one count controls. Both checkpoints, cross-base pair targets and figure labels were checked directly. The finite identities plus their justified limits support the examples; no empirical test establishes a normality claim.

### Sources and illustration

**Source-checked visually:** rendered and read Borel (1909), §13, printed p. 261 / local PDF p. 15. It names normality with respect to every base as absolute normality. The nearby probability-one assertion and historical construction discussion are present in the source but neither adopted nor presented as current conclusions of this post.

**Source-checked by text:** Bugeaud (2012), Definition 5.1, printed p. 102 / PDF p. 120, explicitly defines absolute normality as normality in every integer base `b≥2`. Both source locators and limits of attribution are accurate. No nearby construction theorem is imported; existing local full texts suffice without a new reference/download.

The SVG presents a fixed `x`, a base-two row with target `1/2^k`, a base-three row with target `1/3^k`, and continuation dots. These are target conditions, not observed finite frequencies or an assertion that two rows suffice. Both captions require all words in each base and all integer bases. Pair geometry/pose and XML labels agree; no browser rendering is claimed.

### Pairing and remaining gate

Metadata agrees: `FND-13`/`fnd-13`, edition, order 130, date 2026-12-06, prerequisite `[FND-11]`, language counterparts and independent solved checkpoints. Each version's four section anchors match its outline. The main agent records independent writing sessions; different rational examples preserve the same mathematics. The central subject stays with the all-base definition and its logical obligations.

FND-13 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity records remain with the main agent. The reviewer claims no browser/mobile/MathJax acceptance, Lean build, novelty, research-status change, extra agent, private-state access or remote action.

### FND-13 integration update

The main agent reports final root and `/normality` builds/checks with **30 pages and 834 internal links**, plus all **four lab tests**. These are reported main-session results, not reviewer reruns; browser visual limits remain unchanged.

## FND-14 — limsup

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-14-limsup.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-14-limsup.md) drafts, [shared abstract-sequence diagram](../../learning/_includes/illustrations/limsup.svg), and `limsup` mascot case. Read Bugeaud Theorem 4.6's exact upper-frequency passage in the existing local full text. Only this review record was modified.

**No mathematical/editorial blocker found.** Both define the limsup of a bounded real sequence from its tail suprema, prove the elementary properties used, distinguish an early spike from persistent upper behavior, and separate abstract oscillating arrays from genuine digit proportions. No one-sided normality criterion is silently adopted.

### Definition and proof checks

- Bounded real `f(N)`, integer `N≥1`, has nonempty bounded tails. Their suprema `S(M)` are finite, nonincreasing in positive `M` and bounded below. The infimum `L` of all tail suprema is therefore a finite real number.
- For every `ε>0`, some `M₀` has `S(M₀)<L+ε`; otherwise `L+ε` would be a lower bound larger than the infimum. For all `M≥M₀`, `L≤S(M)≤S(M₀)<L+ε`, proving the claimed tail-supremum limit directly rather than assuming monotone convergence without explanation.
- Eventually every `f(N)<L+ε`. Every tail also contains a value strictly greater than `L−ε`, since its supremum is at least `L` and otherwise would be at most `L−ε`. Thus the “arbitrarily far out” statement has the correct quantifier over every tail. Supremum need not be attained, correctly illustrated by `1−1/N`.
- Finitely many changes leave all sufficiently late tails identical, so they preserve limsup. If `f→p`, its late values lie within any positive tolerance of `p`; their tail suprema lie between the corresponding bounds, giving limsup `p`. The use of non-strict upper trapping for a supremum is sufficient. The converse is correctly refuted by recurring separated values.
- For a fixed digit/base/stream, proportions lie in `[0,1]`. If a fixed `δ>0` and arbitrarily large cutoffs have `f_a(N)≥p+δ`, every tail supremum is at least `p+δ`, hence so is their infimum/limit. Therefore convergence to `p` is impossible. Both explicitly require unbounded offending cutoffs; finitely many large observations do not suffice.

### Examples, checkpoints and independent controls

- English abstract `1,0.4,0.6,0.4,0.6,…` has initial tail supremum one, every tail from position two supremum `0.6`, limsup `0.6` and no full limit.
- Thai abstract `1,1/4,3/4,1/4,3/4,…` similarly has limsup `3/4` without convergence. Both are labelled abstract sequences rather than unverified consecutive digit proportions.
- The English genuine digit example, ones in repeated binary `001`, has count `floor(N/3)` and error `0≤1/3−f₁(N)<1/N` at all positive cutoffs. Its actual limit and limsup are both `1/3`.
- The Thai genuine example, zeros in alternating binary `01`, has absolute error at most `1/(2N)` at every positive cutoff. Its limit and limsup are both `1/2`.
- English checkpoint: after the initial one, the recurring values `1/5,4/5,1/2` give limsup `4/5` and no convergence. Changing the first hundred values does not affect this.
- Thai checkpoint: after the initial one, recurring `1/3,2/3` give limsup `2/3` and no convergence. Changing the first fifty values does not affect it.

**Verified here:** independent exact calculations passed **40,400** periodic-tail/checkpoint and all-prefix digit-frequency controls, including positive cutoffs through 20,000 for both genuine examples and exact maxima of the recurring finite periods after finite modifications. The explicit period rules and tail arguments justify the infinite statements; finite truncation maxima alone are not used as proof for an unspecified sequence.

The shared diagram's six circle heights match `y=240−150f` for values `1,0.4,0.6,0.4,0.6,0.4`; the horizontal `0.6` line is at `y=150`. Both captions clearly identify the sequence as abstract. Thai intentionally uses its own `1/4,3/4` example in the body while describing the shared `0.4,0.6` image correctly. Pair geometry/pose and XML labels agree; this is not browser rendering acceptance.

### Sources, pairing and remaining gate

**Source-checked:** Bugeaud Theorem 4.6, printed p. 83 / PDF p. 101, uses a limsup of word-count ratios in a normality criterion. It does not define limsup through tail suprema on that page. Both posts accurately label the passage only as context for upper limiting frequency, then provide their own bounded-sequence definition and elementary proof. The source's hot-spot criterion, common multiplier hypotheses and proof are not invoked or transferred.

Metadata agrees: `FND-14`/`fnd-14`, edition, order 140, date 2026-12-06, prerequisite `[FND-07]`, paired routes, independent solved checkpoints and five matching section anchors per version. The separate English/Thai writing sessions recorded by the main agent produce equivalent mathematics through different abstract and genuine examples. One central topic remains the upper limit of bounded sequences and its elementary frequency interpretation.

FND-14 passes this separate mathematical/editorial review. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity updates remain with the main agent. The reviewer claims no browser/mobile/MathJax acceptance, Lean build, novelty, research-status change, extra agent, private-state access or remote action.

### FND-14 integration update

The main agent reports final root and `/normality` builds/checks with **32 pages and 894 internal links**, plus all **four lab tests**. These are reported main-session results rather than reviewer reruns; browser visual limitations remain unchanged.

## FND-15 — disproving normality

**Revision scope:** reviewed the unpublished [English](../../learning/_posts/en/2026-12-06-fnd-15-disproving-normality.md) and [Thai](../../learning/_posts/th/2026-12-06-fnd-15-disproving-normality.md) drafts, [shared violating-cutoff diagram](../../learning/_includes/illustrations/disproving-normality.svg), and new `disproving-normality` mascot case. Only this review record was modified.

### Finding requiring a small checkpoint correction

**Substantive negation proof and periodic witnesses pass.** One feasibility clarification was requested for both checkpoint questions/answers before readiness: replace an actual fixed-word error stated as **exactly `1/j`** at every positive-index selected cutoff with an error **at most `1/j`**, or explicitly label it an abstract error sequence instead of a genuine count error.

As written at review time, `j=1` would demand frequency error one. For a nonempty word its target `p=b^(−k)` lies strictly between zero and one, while an observed ratio lies in `[0,1]`; therefore its absolute error is at most `max(p,1−p)<1`. Exact rational-count lattice constraints can also prevent the stated equalities at later selected cutoffs. Using an upper bound `≤1/j` avoids inventing unrealizable exact count values and preserves the intended lesson: those selected errors tend to zero, provide no fixed positive failure gap, and do not by themselves control intervening cutoffs. The request was sent to the main agent; the reviewer changed no post.

### Exact logical proof and controls

- Fix the integer base `b≥2` and stream first. Negating `∀k≥1 ∀w∈A_b^k ∀ε>0 ∃N₀≥1 ∀N≥N₀`, strict target error `<ε`, gives exactly `∃k≥1 ∃w∈A_b^k ∃ε>0 ∀M≥1 ∃N≥M` with error `≥ε`. Both versions fix the word, its length and the positive gap before requesting arbitrarily late cutoffs; none can vary with the requested threshold.
- Witness sufficiency is the direct contradiction obtained by asking the witness at the normality threshold for its chosen word/tolerance. Necessity follows from classical negation of the fixed-word limit condition. The non-strict error inequality correctly negates a strict limit tolerance.
- A strictly increasing positive-integer violation sequence is equivalent to arbitrarily late violations. Inductively request a new one at threshold `N_j+1`; conversely such a strictly increasing integer sequence is unbounded. The descriptions' choice of an initial violation past one is harmless because the witness works at every positive threshold.
- Selected failures with a fixed gap legitimately disprove convergence, unlike selected successful cutoffs that need not establish a full limit. A finite list of offending cutoffs has a maximum and cannot by itself supply the witness. Positive errors shrinking to zero, such as the expressly abstract `1/N`, are compatible with convergence.
- Finding a different word at each stage is not automatically the required fixed-word witness. Both correctly allow a further extraction/structural argument rather than claiming no such argument can ever work. Absolute errors cover either recurring upper or lower deviations; the linked limsup upper-bias argument is one sufficient route.
- **English witness:** binary repeated `001` has one proportion `floor(N/3)/N≤1/3` at every positive cutoff. Its gap from target `1/2` is at least `1/6>1/7`. Thus fixed word `1`, fixed tolerance `1/7` and `N=M` at every threshold give the desired witness.
- **Thai witness:** ternary repeated `012` has no `00`; error is exactly `1/9>1/10` at every positive cutoff. Fixed word `00`, tolerance `1/10` and `N=M` suffice. Both examples use the specified whole infinite rule rather than a finite observed prefix.
- **Checkpoint fixed-gap branches:** an error at least `0.02` along every cutoff `10^j`, or at least `0.03` along every cutoff `j²`, has an unbounded sequence of cutoffs and a fixed positive gap. Each therefore supplies a valid conditional failure certificate. The shrinking-error branches need only the small feasibility wording repair above.

**Verified here:** independent exact checks passed **41,509** periodic-gap, cutoff-growth and finite logical-negation controls. Positive cutoffs through 20,000 confirm the displayed periodic arithmetic; growth checks and exact finite De Morgan analogues support the quantifier audit. The general definitions and proof, rather than finite calculations, establish witness equivalence.

### Source, illustration, pairing and remaining gate

Bugeaud Theorem 4.5, printed p. 82 / PDF p. 100, supplies the fixed-word normality condition already source-checked in this review series. Both texts explicitly present its negation and witness proof as elementary derivations here, not as a separately printed theorem on that page. The local [EMP-03 formalization task](RQ-14-parallel-todos.md) remains unchecked; this editorial proof reconstruction does not complete its Lean obligation. The [finite-diagnostics record](RQ-11-experiments.md) likewise separates finite observations from infinite status. No unknown constant is declared nonnormal from finite evidence.

The shared diagram retains fixed `w,ε>0`, displays a threshold `M` and increasing violation cutoffs to its right, with error label `≥ε`. It is accurately captioned as a schematic requiring unbounded witnesses, not a sufficient finite list. Parsed labels and cutoff positions agree; no browser rendering was reviewed. Both posts use the same distinct pose.

Metadata agrees: `FND-15`/`fnd-15`, edition, order 150, date 2026-12-06, prerequisites `[FND-12,FND-14]`, paired routes and five matching section anchors. The main agent records independent writing passes; different periodic witnesses/checkpoints preserve the same logical scope. This reviewer assesses output rather than direct observation of the writing process.

FND-15 passes the substantive mathematical/editorial review subject to the checkpoint feasibility correction. Re-read corrected passages before clearing that finding. Final paired root/subpath builds, artifact/date/navigation checks, lab tests, readiness flags and continuity records remain with the main agent. No browser/mobile/MathJax acceptance, Lean build, novelty, research-status change, additional agent, private-state access or remote action is claimed by this reviewer.

### FND-15 checkpoint clearance

**Verified here:** re-read both corrected checkpoint questions and answers. English now uses errors **at most `1/j`** and says the error bound shrinks to zero. Thai likewise uses `ความคลาดเคลื่อนไม่เกิน 1/j` and explicitly refers to the shrinking bound. This removes the unrealizable exact-error demand while preserving the intended distinction between a fixed-gap failure witness and selected successful bounds. The feasibility finding is resolved; no mathematical/editorial finding remains open. Final required builds and integration remain with the main agent.
