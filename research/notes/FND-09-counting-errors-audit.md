# Proof/source record — FND-09 Big-O and little-o counting errors

- **Date/status:** 6 December 2026; established definitions **source-checked**, count/error equivalence and elementary examples **verified here**. No novelty or normality theorem claim.
- **Pair:** [English](../../learning/_posts/en/2026-12-06-fnd-09-counting-errors.md) · [Thai](../../learning/_posts/th/2026-12-06-fnd-09-counting-errors.md). Separate writing sessions; English uses periodic `001` and Thai uses alternating `01`. Prerequisite FND-07 complete.
- **Definitions:** positive integer domain $N\ge1$, real signed error $E(N)$ and positive comparison scale $g(N)$. Big-O requires one $K>0$ and one integer $N_0\ge1$ with $|E(N)|\le Kg(N)$ for every $N\ge N_0$. Little-o requires $|E(N)|/g(N)\to0$, equivalently for every $\varepsilon>0$ some threshold works for all later cutoffs with $|E(N)|<\varepsilon g(N)$.

## Source and access audit

First read local [RQ-01 conventions](RQ-01-proof-reconstructions.md#conventions) and counting-error uses, plus the existing Bugeaud notation/counting passages. These motivate the application, but no exact general Big-O definition was attributed to an unlocated passage.

Exact-notation searches located **Z. Abel, B. Chapman & E. Demaine (2024), _Lecture 06: Asymptotics_, MIT 6.1200J/18.062J, Spring 2024**, printed header revision 24 January 2024. R89 was added to the [bibliography](../../library/REFERENCES.md). [Official full PDF](https://www.ocw.mit.edu/courses/6-1200j-mathematics-for-computer-science-spring-2024/mit6_1200j_s24_lec06.pdf) · [complete local copy](../../library/MIT%206.1200J%20-%20Asymptotics%20%282024%29.pdf).

- Downloaded the complete 14-page file on 6 December 2026, reopened through `pdfinfo`/text extraction, and rendered/visually read printed/PDF pages 7 and 9.
- Definition 6, §4.1, p. 7: signed function, positive comparison function and eventual fixed-factor bound. Definition 7 and Theorem 3, §4.2, p. 9: quotient limit zero and its every-tolerance characterization. Only these passages are source-checked here; the lecture's other applications are not imported.
- Source cutoff $x>M$ is equivalent to integer cutoff $N\ge N_0$ by taking $N_0=M+1$. Requiring positive $K$ is equivalent to allowing a general real upper-bound constant because the scale is positive and a positive constant may always be enlarged.
- Source uses membership notation. Posts explain the common equality-style shorthand as class membership, not equality of two particular functions. The lecture's notation preference is not silently treated as a mathematical extra hypothesis.
- Local file SHA-256: `fee591c38d5913ac4e4a249e6a6db5f28b969fea695e45f859a3b75996a3fae3`. Initial sandbox DNS failure was resolved by an approved read-only download. No source gap remains; no project data was uploaded.

## Derivations and counterexamples

For every $N\ge1$, $7N+2\le9N$, proving an $O(N)$ example with explicit constant. The nonconvergent function $1+(-1)^N$ is bounded by two, so it is $O(1)$ although its quotient by one has no limit.

For $E(N)=\sqrt N$, $|E(N)|/N=1/\sqrt N\to0$; the absolute error itself grows without bound. For $E(N)=N/4$, the relative error is the constant $1/4$, so this is $O(N)$ but not $o(N)$. Little-o implies Big-O by choosing tolerance one; the converse is disproved by this linear example.

Fix base, stream, one nonempty word and proposed frequency $q\in[0,1]$. With the all-starts count, let $E_w(N)=C_w(N)-qN$. The exact identity $C_w(N)/N-q=E_w(N)/N$ proves that frequency convergence to $q$ is equivalent to $E_w=o(N)$. This is **a reformulation**, not an independent sufficient-condition proof. One must obtain an error bound from the actual stream before drawing a conclusion.

In periodic binary `001`, write $N=3m+r$, $r\in\{0,1,2\}$. Counting ones gives $m$ and hence error $-r/3$ against $q=1/3$. Thus $|E_1(N)|/N\le2/(3N)\to0$. In alternating binary `01`, zeros have error zero at even cutoffs and $1/2$ at odd cutoffs against $q=1/2$. Thus $|E_0(N)|/N\le1/(2N)\to0$. Both proofs cover every prefix.

## Controls and review findings

- English checkpoint: $3=o(N)$, $\sqrt N=o(N)$, while $N/4\notin o(N)$. Threshold 10001 makes $1/\sqrt N<1/100$ at every later cutoff.
- Thai checkpoint: $5\sqrt N=o(N)$ with sufficient threshold 250001 for tolerance $1/100$; $-2N\notin o(N)$ because its magnitude ratio is two. Negative sign never bypasses the absolute-value bound.
- Exact checks covered 300,000 periodic-prefix identities and explicit fixed constants, the equivalent integer threshold conditions, table entries and oscillating/linear controls. The general statements rest on the written bounds, not the number of tests.
- Figure is a finite table, not a graph: $1/\sqrt N$ at $N=4,16,64$ equals $1/2,1/4,1/8$, while the comparison row stays $1/4$. Both captions distinguish finite displayed values from limit proofs.
- A separate reviewer requested that the English bounded-error deduction explicitly identify $E_1$ as $o(N)$ and that Thai call the table's entries displayed values. Both wording corrections were applied before readiness.
- Constants/thresholds may depend on fixed $b,k,w$, stream and tolerance as appropriate. No uniform-in-base or growing-word-length claim is made. Rational/periodic controls demonstrate the definitions; sparse-zero, Champernowne and Stoneham streams would need independent error estimates before an application.

## Gate and limits

- [x] Signed errors and positive scales explicit; finite initial exceptions allowed.
- [x] One Big-O multiplier versus every little-o tolerance distinguished.
- [x] All-prefix periodic bounds proved; no limit inferred merely from Big-O.
- [x] Equivalent restatement distinguished from independent proof.
- [x] Separate language authorship, examples, checkpoints and matching scope checked.
- Separate findings: [foundations continuation review](LEARN-foundations-next-review.md), a review aid rather than expert scrutiny or formal verification.

Unpublished draft markup/date/XML and byte-identical bilingual-figure checks passed. The shared `counting-errors` pose and finite table were rasterized and visually inspected at 1280×640. This is illustration-only QA; browser/mobile/MathJax visual acceptance remains unverified under the prior isolated-host limitation. Final required build/link/lab results are recorded in the [learning log](../../learning/LOGS.md) after the pair passes its gate. No research theorem or Lean status changed.
