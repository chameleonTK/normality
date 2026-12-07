# CON-04 · Champernowne’s direct all-prefix proof · editorial self-audit

7 December 2026. [English](../../learning/_posts/en/2026-12-07-con-04-champernowne-all-prefix-proof.md) · [Thai](../../learning/_posts/th/2026-12-07-con-04-champernowne-all-prefix-proof.md).

## Mathematical and editorial self-audit

Read local RQ-01 §5 and the primary classical Theorem III proof, printed p.259; this is a modern digit-position reconstruction, not the same historical padded-list route. Fixed b,k,w first. Slot indicator floor(n/b^s) mod b^k = v has period P=b^(s+k), with b^s hits per period, so any contiguous run has error <=P. Sum slots <=b^(m+1)/(b-1), sum bands <=D_b b^M with D_b=b^2/(b-1)^2. Short numerals have no internal slots. Let r be completed numerals, N=L_r+R, 0<=R<M=length(r+1), including R=0. Eligible slot deficit <=(k-1)r; global starts versus internal <=(k-1)r+R including last join. Hence error <=E+2(k-1)r+2R. Every (M-1)-digit numeral is complete, so N>=(M-1)(b-1)b^(M-2); r<b^M,R<M. Normalized bound tends to zero as M->infinity for all N. No uniform-in-k or uniform-in-base claim. Exact slot periods and arbitrary-run checks, sample prefix bounds for bases 2,3,4,10 and Thai binary L_18=64/N=66 passed. k=1 and leading-zero test words explicitly covered. English/Thai independent motivation/checkpoint with equivalent proof scope. No fresh Lean verification or research ledger change.

## Verification

Both local builds passed 144 pages and 4,386 internal links each. All four lab tests passed. Article dates, generated math and matching well-formed SVG passed. This is a mathematical and editorial self-audit. Browser rendering and reader comprehension remain unverified.
