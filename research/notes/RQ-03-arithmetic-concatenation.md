# RQ-03 — Arithmetic input for concatenation digit estimates

**Status:** complete at the calibrated-special-case gate. This note derives a fixed-base, fixed-word aggregate estimate from Nakai–Shiokawa’s published discrepancy theorem. It is a local corollary of an established result, not a new theorem or an independent reconstruction of their analytic proof.

## 1. Question and scope

RQ-02 gives a sufficient concatenation criterion once the digit-length-weighted mass of terms with atypical internal word counts is controlled. The question here is what arithmetic information supplies such control for values of a polynomial or arithmetic function. Throughout, fix an integer base $b\ge2$ and a word $w$ of length $k\ge1$, and take $X\to\infty$ only after these are fixed. No uniformity in $b$ or $k$ is claimed.

Let $\ell_b(m)=\lfloor\log_bm\rfloor+1$ be the length of the ordinary base-$b$ numeral of a positive integer $m$, and let $I_w(m)$ count occurrences wholly internal to that numeral. Starts that cross between concatenated terms are not included.

## 2. Source result and its mechanism

Nakai and Shiokawa (1992), Theorem and Corollary on p. 272, prove that for each fixed integer base $r\ge2$, each nonconstant real polynomial $g(t)$ positive for $t>0$, and each fixed block $w$ of length $k$,

$$\sum_{n\le X} I_w(\lfloor g(n)\rfloor)=r^{-k}X\log_r g(X)+O_{g,r,k}(X).$$

For the integer-valued polynomials used below, the floor is immaterial. The authors’ proof partitions indices according to the digit length of $g(n)$. Digit positions reduce to periodic interval tests for fractional parts of $g(n)/r^m$; finite Fourier approximation and polynomial exponential-sum estimates control these tests. Thus the input is arithmetic distribution modulo powers of the fixed base, obtained through exponential sums, rather than growth alone.

Davenport–Erdős (1952), Theorem 2 p. 58 and proof pp. 59–63, give a related decimal result: for each fixed block and tolerance, the number of indices $n\le X$ for which a nonconstant integer-valued polynomial $f(n)$ has atypical internal block frequency is $o(X)$. Their argument also uses digit-length bands and exponential sums. This controls individual exceptional values in base 10, whereas the following consequence of Nakai–Shiokawa is an aggregate signed discrepancy in every fixed integer base. Neither result follows merely from the polynomial’s degree or growth.

## 3. Derived estimate for squares

**Proposition (source-based corollary).** Fix $b\ge2$, $k\ge1$, and a base-$b$ word $w$ of length $k$. Then, as integer $X\to\infty$,

$$\sum_{n\le X} I_w(n^2)=2b^{-k}X\log_bX+O_{b,k}(X),$$

and consequently

$$\sum_{n\le X}\left(I_w(n^2)-b^{-k}\ell_b(n^2)\right)=O_{b,k}(X).$$

The implied constants may depend on the fixed block through the fixed-length theorem; no uniform-in-word claim is needed here.

**Derivation.** Apply the Nakai–Shiokawa theorem with the fixed polynomial $g(t)=t^2$, which is positive for $t>0$. Its main term is $b^{-k}X\log_b(X^2)=2b^{-k}X\log_bX$. Also,

$$\sum_{n\le X}\ell_b(n^2)=\sum_{n\le X}\left(2\log_bn+O_b(1)\right)=2X\log_bX+O_b(X),$$

using the floor error and $\sum_{n\le X}\log n=X\log X-X+O(\log X)$. Subtracting $b^{-k}$ times this length sum proves the second estimate. Total digit mass is asymptotic to $2X\log_bX$, so the aggregate discrepancy divided by total digit mass is $O_{b,k}(1/\log X)$.

This is an aggregate statement: signed errors for individual $n^2$ may cancel. It does **not** imply that the number of squares with atypical $w$-frequency is $o(X)$, nor does it supply the exceptional-index hypothesis of RQ-02. Davenport–Erdős’ decimal theorem does give that latter type of conclusion for each fixed tolerance in base 10, but its stated $o(X)$ rate is not an explicit power saving.

## 4. Transfer check: shifted squares

The same estimate applies to the distinct sequence $n^2+n$. The polynomial $g(t)=t^2+t$ meets the same hypotheses, and

$$\log_b(X^2+X)=2\log_bX+O_b(1/X).$$

The source theorem therefore gives

$$\sum_{n\le X} I_w(n^2+n)=2b^{-k}X\log_bX+O_{b,k}(X).$$

Since $\ell_b(n^2+n)=2\log_bn+O_b(1)$, the normalized aggregate discrepancy is again $O_{b,k}(1/\log X)$. This transfer uses the same published polynomial theorem, not an independent estimate. Both sequences have term length $O(\log n)$ and counting function of order $X^{1/2}$ among integers up to $X$; the Copeland–Erdős density criterion alone does not cover them.

## 5. Arithmetic functions and exact limitation

Pollack and Vandehey (2015), Theorem 1.1 and Proposition 2.1, provide a different route for arithmetic-function concatenations. Their condition requires density-zero preimages of the relevant meager sets of atypical integers, together with weakly polynomial growth controlling cumulative digit length and maximal term length. Their applications include compositions of $\varphi$, $\sigma$, and Carmichael’s $\lambda$. This is directly suited to the exceptional-index/digit-mass mechanism in RQ-02.

The reviewed result does not establish the same explicit aggregate $O(X)$ discrepancy for the sequence $\varphi(n)$. Nor can such an estimate be transferred from $n^2$ to $\varphi(n)$ on the basis of comparable size or digit length: the required distribution of a fixed word in the values is separate arithmetic information. Establishing a quantitative fixed-word estimate for a specific arithmetic-function sequence remains a precise follow-up problem.

The controls are consistent with this distinction. For the periodic sequence $b^n$, growth and digit length are regular but the internal zero frequency tends to one, so normal block frequencies fail. Sparse biased families in the RQ-02 note likewise have polynomial counting growth while concentrating prescribed digits. These controls rule out growth-only transfer; they do not contradict the polynomial theorem, whose exponential-sum hypotheses are substantive.

## 6. Audit and status

- **Quantifiers:** $b$, $k$, and $w$ are fixed before $X\to\infty$; implied constants may depend on the fixed parameters. No joint limit or uniform-in-base claim is used.
- **Source scope:** the Nakai–Shiokawa theorem is applied as printed to positive nonconstant polynomials. Its exponential-sum proof mechanism was checked in the local full text, but the full analytic proof is not reconstructed here.
- **Derived step:** only the specializations to $n^2$ and $n^2+n$, the elementary digit-length sums, and subtraction of the main terms are local derivations.
- **Boundary convention:** $I_w$ counts starts wholly within one numeral. Join-crossing occurrences are outside this aggregate estimate and require separate $O(kX)$ boundary accounting in a concatenation argument.
- **Limitation:** an $O(X)$ aggregate signed error is not a bound on the count or digit mass of individually atypical terms. No conclusion about normality of a new concatenation is drawn from this estimate alone.
- **Novelty/review:** this is a corollary of established literature, with no novelty claim. No separate expert review is claimed. References are locally available in full text; no access gap affected this result.

## References

- H. Davenport and P. Erdős (1952), “Note on normal decimals,” *Canadian Journal of Mathematics* 4, 58–63, Theorems 1–2 p. 58 and proof pp. 59–63. Local copy: [R08](../../library/REFERENCES.md).
- Y. Nakai and I. Shiokawa (1992), “Discrepancy estimates for a class of normal numbers,” *Acta Arithmetica* 62(3), 271–284, Theorem and Corollary p. 272, proof §3. Local copy: [R52](../../library/REFERENCES.md).
- P. Pollack and J. Vandehey (2015), “Some normal numbers generated by arithmetic functions,” *Canadian Mathematical Bulletin* 58(1), 160–173, Theorem 1.1 and Proposition 2.1. Local copy: [R25](../../library/REFERENCES.md).
