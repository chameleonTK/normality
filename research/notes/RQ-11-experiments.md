# RQ-11 — Exact-prefix controls and finite diagnostics

[Home](../../README.md) · [Experiment methodology](../../wiki/14-experiments.md) · [Backlog](../AGENT-TODO.md)

**Status: completed as a reproducible finite-control suite.** The work compares finite prefixes only; it does not test or prove normality of any unknown constant.

## 1. Reproduction

From the repository root, run:

```sh
python3 research/experiments/rq11_exact.py --digits 512 --output research/experiments/rq11-results-512.json
```

The generator uses only the Python standard library. Rational expansions, integer concatenations, prime generation, and the Liouville and Stoneham prefixes are deterministic. For the two infinite series, `fractions.Fraction` computes a lower partial sum and an explicit rational upper tail; the program accepts a prefix only when both bounds certify the same 512-digit radix prefix. In the metrics, floating-point arithmetic is used only after the digit strings have been generated. The orbit-discrepancy figure is explicitly for finite prefix-quantized points and has no claim to be the discrepancy of the exact infinite orbit.

## 2. Controls and observed finite behavior

The suite covers a rational periodic expansion, a periodic sequence with equal single-digit counts, the decimal Liouville series, Champernowne's decimal construction, concatenated primes, and Stoneham $\alpha_{2,3}$ in bases 2 and 6. It records overlapping word counts for $k=1,2,3$, total variation from the uniform word law, block entropy per symbol in base-$b$ units, a quantized finite-orbit star discrepancy, the first 64 digits, and SHA-256 of each full prefix.

| Control | Finite observation at 512 digits | Infinite status from mathematics |
|---|---|---|
| $1/3$ in base 10 | One digit appears; all observed length-2 and length-3 words are constant | Rational, periodic, nonnormal |
| Repeating `0123456789` | Every digit occurs 51 or 52 times; only 10 of 100 pairs occur | Simply normal in base 10; not fully normal |
| Liouville decimal $\sum_{j\ge1}10^{-j!}$ | Prefix begins `110001...`; sparse nonzero digits dominate the sample | Not simply normal in base 10 |
| Champernowne decimal | All 10 digits and all 100 pairs occur; length-3 entropy is below its maximum at this prefix | Normal in base 10 by Champernowne/Copeland–Erdős |
| Prime concatenation decimal | All digits and 95 of 100 pairs occur | Normal in base 10 by Copeland–Erdős |
| Stoneham $\alpha_{2,3}$ in base 2 | Observed block entropy is close to its maximum at the tested lengths | Normal in base 2 by Stoneham's theorem |
| Stoneham $\alpha_{2,3}$ in base 6 | Finite discrepancy and word statistics differ from the binary view | Nonnormal in base 6 by the established zero-run argument |

These observations are consistent with the known theorems, but finite-prefix statistics are not evidence for the corresponding limiting statements. The periodic control makes the key distinction visible: exact single-digit balance does not imply full normality.

## 3. Certified tail bounds

For Stoneham $\alpha_{2,3}=\sum_{j\ge1}(3^j2^{3^j})^{-1}$, after summing through $J$, the omitted positive tail is less than $2\cdot2^{-3^{J+1}}$. For the Liouville decimal $L=\sum_{j\ge1}10^{-j!}$, after $J$ terms, the omitted tail is less than $2\cdot10^{-(J+1)!}$. The code increases $J$ until the scaled tail is less than one unit at the requested radix precision, then rejects any ambiguous radix boundary. Thus the series digit prefixes are certified rather than obtained by floating-point orbit iteration.

## 4. Reproducibility record

- Prefix length: 512 digits per control.
- Software: Python `3.14.6` in the recorded run; standard library only.
- No random seed or external digit files are used.
- Script SHA-256: `86b38fae7ad28477a08cff33a07a2e3ef02eae462519b545f5cd483b9403fa5e`.
- Results JSON SHA-256: `1ffdf38d2b7e7ba4b702bd476bfe79248b719c6d6e6291441dbe81b027eaf009`.
- Generated digit-stream checksums and all metric values are stored in [the machine-readable results](../experiments/rq11-results-512.json).
- Generator: [rq11_exact.py](../experiments/rq11_exact.py).

## 5. Limits and next experiments

This small run is for deterministic controls, not statistical inference. It does not estimate p-values, and no claims are made about π, $e$, or $\sqrt2$. The present version does not compare a broad family of modular periods or establish discrepancy bounds for exact infinite orbits. The 512-digit setting is intentionally modest; increasing it changes the data checksum and still cannot settle a limit. Future tests should be tied to a stated analytical conjecture and include a counterexample control before interpreting a pattern.

**Self-audit:** the rational and concatenation generators take exact integer/digit prefixes. The series generators use exact rational intervals and certify the output. Window counts are overlapping and are formed only from available windows; starts requiring digits beyond the generated prefix are omitted. All observed quantities are finite. The known normality classifications in the table cite the project's existing primary-source notes and are not inferred from these experiments.
