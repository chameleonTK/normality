# PaperLib Bluhm port (T22)

Selective port of the Bluhm kernel estimate used for R17 Lemma 4, built on the project's pinned
Lean 4.35.0 and Mathlib v4.35.0 (`56a005855ea17e0b0958f73ec801ae140b0a1679`).

| File | Source | Changes |
|---|---|---|
| `Analysis/Convex/TakagiFunction.lean` | PaperLib `91adefe6461210c45db016e24d90cbff62062886`, `PaperLib/Analysis/Convex/TakagiFunction.lean` | None (byte-identical). |
| `Analysis/Fourier/BluhmGenerator.lean` | PaperLib `91adefe…`, blob `d7892fdd92324f1a70fb74472587dddd51d4e22b` | The two TauCeti imports are replaced by `import PaperLib.Port.TauCetiFourier`. |
| `Analysis/Fourier/BluhmPrimeKernel.lean` | PaperLib `91adefe…`, blob `dad29cf62dc62587180656a1b72976679619cd75` | None. |
| `Analysis/Fourier/BluhmApproximation.lean` | PaperLib `91adefe…`, blob `7b64f04bc5881dc12344446a6db5e11b74e4cfb2` | The TauCeti import is replaced by `import PaperLib.Port.TauCetiFourier`. |
| `Port/TauCetiFourier.lean` | TauCeti `d91980bdc255e6e50506be147ad9bcb88eb9fcc0` (the revision PaperLib pins) | Verbatim: `Analysis/Fourier/FourierTransformDeriv.lean` body and four decay lemmas from `Analysis/Fourier/Decay.lean`. Re-proved locally with the same names and statements: the two real-valuedness lemmas from `Analysis/Bochner/Fourier/Nonneg.lean`. |

Both projects are Apache-2.0 ([LICENSE](LICENSE)). The pristine PaperLib sources are kept in
[library/external/paperlib-91adefe](../../library/external/paperlib-91adefe/README.md).
Build and axiom evidence: [research/checks/T22-paperlib-port-axioms.txt](../../research/checks/T22-paperlib-port-axioms.txt).
