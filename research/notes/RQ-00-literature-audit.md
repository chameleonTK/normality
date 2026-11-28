# RQ-00 — Literature audit for six foundational results

[Home](../../README.md) · [RQ-01 proof reconstructions](RQ-01-proof-reconstructions.md) · [Bibliography](../../library/REFERENCES.md)

**Status: partial audit, not a systematic review.** Bibliographic records and several full texts were checked on 28 November 2026. Source evidence and access limits are stated explicitly. The local proofs in the RQ-01 note are modern reconstructions, not reproductions of the original authors' arguments. No novelty claim is made, and no independent expert review has occurred.

## Source and theorem audit

| Result | Primary/standard source and exact location | Access in this session | Audit finding |
|---|---|---|---|
| Borel normal number theorem | É. Borel (1909), “Les probabilités dénombrables et leurs applications arithmétiques,” Rend. Circ. Mat. Palermo 27, 247–271, DOI 10.1007/BF03019651 [R04]. Bugeaud (2012), §4.1 gives the standard block-frequency formulation [R02]. | Primary metadata confirmed; original argument not read. Modern chapter read. | The measure-one claim is established. The local SLLN proof is not a reconstruction of Borel's historical proof. “Almost every” is simultaneous over countably many bases by countable intersection; it gives no result for a named constant. |
| Wall characterization | D. D. Wall (1949), Normal numbers, Berkeley Ph.D. thesis [R32]; Bugeaud (2012), Theorem 4.14, §4.3 [R02]. | Berkeley thesis record found; thesis itself not accessed. Bugeaud's chapter PDF accessed. | For fixed b≥2, x is normal in base b iff ({bⁿx}) is uniformly distributed mod 1. The local proof uses radix cylinders and interval approximation. |
| Weyl criterion | H. Weyl (1916), “Über die Gleichverteilung von Zahlen mod. Eins,” Math. Ann. 77(3), 313–352, DOI 10.1007/BF01475864 [R36]; standard formulation in Kuipers–Niederreiter [R05]. | Bibliographic record and a digitized full-paper scan were located; original scan was not audited line-by-line. Proof reconstructed locally. | Pointwise equivalence between uniform distribution and vanishing of every fixed nonzero Fourier mode. Do not conflate it with the distinct metric a.e. criterion of Davenport–Erdős–LeVeque (1963) [R31]. |
| Piatetski–Shapiro criterion | I. I. Piatetski-Shapiro (1951), “On the laws of distribution of the fractional parts of an exponential function,” Izv. Akad. Nauk SSSR Ser. Mat. 15, 47–52 (Russian), as cited in Bugeaud [R33]; Bugeaud (2012), Theorem 4.6 [R02]. | Original citation confirmed through Bugeaud bibliography; 1951 original not accessed. Bugeaud chapter read. | The criterion uses one C uniformly over every word and length, bounding limsup frequency by Cb⁻ᵏ. Bugeaud records later improvements by Bailey–Misiurewicz and Piatetski-Shapiro (1957), but exact stronger hypotheses remain unaudited. |
| Champernowne construction | D. G. Champernowne (1933), “The Construction of Decimals Normal in the Scale of Ten,” J. London Math. Soc. s1-8(4), 254–260, DOI 10.1112/jlms/s1-8.4.254 [R06]. | Publisher record and first-page/excerpt checked; whole original PDF not examined. | Decimal concatenation 0.1234567891011… is normal. Local proof derives this as the all-positive-integers case of Copeland–Erdős, not as a verified reconstruction of Champernowne's original megablock proof. |
| Copeland–Erdős theorem | A. H. Copeland & P. Erdős (1946), “Note on Normal Numbers,” Bull. AMS 52, 857–860, DOI 10.1090/S0002-9904-1946-08657-7 [R07]. | Complete author-hosted scan read. The theorem is on p. 857; exceptional-count lemma and proof pp. 858–859; concatenation discussion pp. 859–860. | For every fixed 0<θ<1, A(X)>X^θ eventually. The paper proves a single-digit exceptional-count lemma and outlines the fixed-k extension; it compresses arbitrary-cutoff and boundary details. The local proof adds a Hoeffding residue-class bound and explicit arbitrary-prefix control. Prime case follows from the prime number theorem. |

## Scope, counterexamples, and follow-up literature

1. These are established classical theorems. The repository's proof derivations are local exposition, not new mathematical results, and remain subject to proof review.
2. Borel is metric; Wall and Weyl are pointwise equivalences. None proves normality of π.
3. Rational numbers and simply-normal periodic digit strings show why weaker digit-frequency tests do not imply full normality.
4. Copeland–Erdős is a sufficient near-linear-in-exponent density criterion, not a necessary condition or positive-natural-density condition. A fixed power bound A(X)≈X^α for α<1 does not meet its hypothesis. Polynomial concatenations require other results (Besicovitch; Davenport–Erdős; see R08 and Bugeaud §4.2), and should not be attributed to the 1946 theorem.
5. Bugeaud §4.7 records later work: Piatetski-Shapiro (1957) and Bailey–Misiurewicz improve the hot-spot lemma; Shiokawa constructs nonnormal concatenations with selected-term counts of order X^θ. Exact statements and primary papers remain to be inspected before precise claims are added to the ledger.
6. No comprehensive 2026 preprint or classical-constant frontier search has been completed. RQ-00 remains open until that broader scan and each required access check are completed.

## Access and proof status

- **Full primary text read:** Copeland–Erdős (1946).
- **Primary record/partial text only:** Champernowne (1933); original scan located but not fully audited.
- **Primary citation/record only:** Borel (1909); Wall thesis (1949); Piatetski-Shapiro (1951); Weyl (1916) original scan located but not fully audited.
- **Full modern source read:** Bugeaud (2012), §§4.1, 4.2, 4.3 and relevant notes.
- **Local proof status:** six modern proofs drafted in the RQ-01 note; no independent mathematical review and no Lean-verified theorem.

## Exact next actions

- Read the complete Champernowne and Weyl primary texts; establish access to Borel's article and Wall's thesis or retain the access limitation.
- Inspect the 1951 Piatetski-Shapiro paper (or a complete authoritative reproduction), its 1957 improvement, and the Bailey–Misiurewicz reference.
- Add and verify the original Weyl theorem/page against the digitized scan.
- Complete the wider RQ-00 frontier review before marking the task complete.
- Have an independent mathematician review all six proofs; source agreement or another language model is not mathematical validation.

