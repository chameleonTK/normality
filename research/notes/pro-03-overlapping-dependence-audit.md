# PRO-03 · Why overlapping block tests are dependent · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-pro-03-overlapping-dependence.md) · [Thai](../../learning/_posts/th/2026-12-07-pro-03-overlapping-dependence.md).

## Scope and sources

**Source-checked.** Reused Bugeaud (2012), proof of Theorem 4.14, printed p. 89/PDF p. 107, for the finite word probabilities, and read the residue-class arguments in RQ-01 §§1 and 6. The examples and full finite-independence argument are **verified here**.

## Proof and controls

Fixed base, positive word length and the word are explicit. Adjacent binary 00 events have joint probability 1/8 against a product 1/16. Adjacent 01 events are incompatible. The Thai opening uses ternary 02 and the checkpoint uses ternary 00. The English checkpoint uses shifted binary 101. Enumerated all words of lengths 1–3 in bases 2–4 and shifts 1–k, comparing the joint probability with zero for incompatible overlap and b^{-(k+shift)} for compatible overlap. At shift k the probability equals the product.

Starts r+jk form disjoint windows for each fixed r. Counting success/failure choices proves mutual independence for every finite subcollection, beyond just pairwise independence. Different lists may remain dependent. All-start counts are partitioned exactly.

## Editorial review

English begins with positive dependence of binary 00 and develops the joint-event definition. Thai begins with the incompatible requirements of ternary 02 and explains the same distinction through a contradiction at the shared digit. Both develop concrete examples before notation, retain one central subject and have solved checkpoints. The diagram labels digits and disjoint groups.

## Verification

Both local builds passed 58 pages and 1,688 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
