# PRO-02 · Expected word counts · editorial self-audit

7 December 2026. Reviewed the independently drafted [English post](../../learning/_posts/en/2026-12-07-pro-02-expected-word-count.md) and [Thai post](../../learning/_posts/th/2026-12-07-pro-02-expected-word-count.md).

## Sources and scope

**Source-checked.** Reused the local full texts. Bugeaud (2012), proof of Theorem 4.14, printed p. 89/PDF p. 107, supplies the prefix interval endpoints behind the word probabilities developed in PRO-01. Hoeffding (1963), §1, printed p. 13/PDF p. 2, equations (1.1)–(1.2), supplies the sum/mean context. Its local PDF is an image scan. Text extraction returned no body text, so the page was rendered and read visually. The scan is accessible. The independent-sum setting of that paper is distinguished from the finite additivity argument below.

Compared the definitions with [RQ-01 §1](RQ-01-proof-reconstructions.md#1-borels-normal-number-theorem). No new reference acquisition was needed.

## Mathematical self-audit

**Verified here.** Fix integer base $b\ge2$, positive word length $k$, and a specific word. Each start's indicator has mean $b^{-k}$ because it prescribes $k$ distinct uniform independent digits. The indicators for different starts can share digits. The English proof averages their sum over the $b^{N+k-1}$ equiprobable outcomes and exchanges two finite sums. The Thai proof counts the same score table by columns, with $b^{L-k}$ marked entries per column. Both give $\mathbb E C_w(N)=Nb^{-k}$ for $N\ge1$.

The infinite digit model supplies the final $k-1$ needed digits after the first $N$ starts. For copies contained in $N$ digits there are $\max(0,N-k+1)$ starts. Both posts handle $N<k$ and the zero-start case $N=0$. There is no interchange of infinite limits, and neither proof requires independence between overlapping indicators. The conclusion is a finite expectation over random outcomes.

Direct enumeration checked 1,370 word/length/endpoint cases. The calculation loops over bases 2–4 and word lengths 1–3. For all-start counts it enumerates every string of length $N+k-1$ for $N=1,\ldots,4$, tallies every sliding word, divides the totals by $b^{N+k-1}$ using exact fractions and compares with $N/b^k$. For contained counts it enumerates strings of length $N$ for $N=0,\ldots,5$ and compares with $\max(0,N-k+1)/b^k$ for each word. These checks supplement the finite proof.

Recomputed the complete binary distribution for 00 in three digits, with five zero-count outcomes, two one-count outcomes and one two-count outcome. The mean is $1/2$. Recomputed the ternary distribution for 22 in three digits, with 22 zero-count outcomes, four one-count outcomes and one two-count outcome. Its mean is $2/9$. The English 101 checkpoint gives $5/4$ for ten starts and 1 for ten contained digits. The Thai 02 checkpoint gives $7/9$ for eight contained digits and $8/9$ for eight starts.

## Writing requirements

The English opening enumerates eight binary outcomes. The Thai opening uses a three-sector wheel, identifies the five ternary outcomes containing 22 and builds a score table before introducing the general count. The Thai exposition was authored in a separate pass and uses its own worked example, proof presentation and checkpoint. Both begin with background and concrete counts, introduce indicators after the example and retain one central result, the expected occurrence count. The endpoint calculation serves that result.

The paired illustration shows 000 with two overlapping windows, labelled indicator scores and their sum. The Thai caption explicitly identifies the binary example. The pose is specific to this topic and shared between languages.

## Artifact verification

The unpublished preview build passed date, generated math markup, section IDs, solution disclosure and shared SVG equality checks. Both SVG instances parse as XML. After enabling the reviewed pair in the local site, the root and /normality builds each passed 56 pages and 1,626 internal links. All four digit-lab tests passed. Browser rendering and reader comprehension remain unverified.
