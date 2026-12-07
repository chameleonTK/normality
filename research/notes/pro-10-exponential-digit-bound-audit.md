# PRO-10 · Exponential concentration for digit counts · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-10-exponential-digit-bound.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-10-exponential-digit-bound.md).

## Sources and proof review

**Source-checked.** Hoeffding (1963), Theorem 2, printed p. 16/PDF p. 5, equation (2.6), inspected visually in the local scan. Independence and bounded ranges were checked, and specializing the ranges to [0,1] gives the exponent constant 2.

**Verified here.** Both posts prove the Bernoulli exponential-mean lemma. For g(t)=−tp+log(1−p+pe^t), g(0)=g'(0)=0 and g''=q(1−q)≤1/4. Two integrations for t≥0 give g≤t²/8. The degenerate endpoints p=0,1 are handled directly. Independence factors the exponential mean for the sum, and t=4ε gives the upper tail. Applying the same argument to 1−Y gives the lower tail; a union bound yields factor 2. The probability bound holds at every positive N and tolerance. The proof is explicitly a Bernoulli reconstruction with a signposted calculus step.

Used exact rational binomial probabilities for 144 parameter combinations (bases 2–7, six sample lengths through 50 and four tolerances). Compared with the exponential bound numerically with tolerance. Checked the derivative expression across a parameter grid and both checkpoint exponents.

## Editorial review

English motivates with a binary comparison to Chebyshev and teaches the single-score lemma before the tail argument. Thai opens with excess decimal 7 counts, develops the scoring idea first and then proves the required lemma. Both focus on one inequality and give distinct solved numerical checkpoints.

## Verification

Both local builds passed 72 pages and 2,137 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
