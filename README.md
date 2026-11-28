# Normality Research Wiki

**Version 0.1 · 28 November 2026 · Local-first Markdown knowledge base**

## Purpose

Develop a rigorous understanding of normal numbers and the mechanisms used to prove normality. The long-term goal is to investigate whether π is normal in an integer base, and ultimately absolutely normal. No proof of this conjecture is claimed. The initial project is deliberately not π-centric.

## Start here

| Destination | Purpose |
|---|---|
| [Beginner reading TODO](learning/READING-TODO.md) | A gradual path from elementary mathematics to research papers |
| [Agent research TODO](research/AGENT-TODO.md) | Prioritized, testable research assignments |
| [Progress dashboard](dashboard.html) | Session progress, split into project management and mathematics |
| [Continuation prompt](CONTINUE.md) | Instructions for resuming the multi-session research |
| [Agent instructions](AGENTS.md) | Local workflow and mathematical quality controls |
| [Theorem ledger](research/THEOREM-LEDGER.md) | Established results, precise conditions and proof status |
| [Research log](research/LOG.md) | Record verified progress, negative results and unresolved gaps |
| [Bibliography](library/REFERENCES.md) | Stable citation identifiers and primary sources |

## Wiki index

| Page | Contents |
|---|---|
| [01 · Foundations and notation](wiki/01-foundations.md) | Digits, blocks, simple and absolute normality |
| [02 · Examples and counterexamples](wiki/02-examples.md) | Rational, irrational, computable and non-normal numbers |
| [03 · Borel and probabilistic typicality](wiki/03-borel.md) | Almost-everywhere theorem and proof |
| [04 · Equivalent characterizations](wiki/04-characterizations.md) | Wall, Weyl, entropy, empirical measures and Piatetski–Shapiro |
| [05 · Structural properties](wiki/05-structure.md) | Base dependence, rational transforms, sparse edits |
| [06 · Concatenation constructions](wiki/06-concatenation.md) | Champernowne, Copeland–Erdős and polynomial constructions |
| [07 · Arithmetic series and Stoneham](wiki/07-arithmetic-series.md) | Rational expansions, modular orders, known series |
| [08 · Absolutely normal constructions](wiki/08-absolute-constructions.md) | Effective constructions and discrepancy |
| [09 · Fourier and discrepancy methods](wiki/09-fourier.md) | Weyl sums, mean-square estimates, pointwise obstacles |
| [10 · Dynamics and measure rigidity](wiki/10-dynamics.md) | Genericity, invariant measures and fractals |
| [11 · Diophantine approximation](wiki/11-diophantine.md) | Irrationality, transcendence, block complexity |
| [12 · Information and computation](wiki/12-information.md) | Entropy, finite-state compression, selection rules |
| [13 · Measure, topology and generalized normality](wiki/13-generalizations.md) | Hausdorff dimension, Borel hierarchy, other expansions |
| [14 · Experimental methods](wiki/14-experiments.md) | Reproducible tests and ground-truth controls |
| [15 · Classical constants and π](wiki/15-pi.md) | Open conjectures, BBP, conditional reductions |
| [16 · Proof-method atlas and failure modes](wiki/16-proof-atlas.md) | Transferable mechanisms and invalid arguments |

## How to use locally

Extract the ZIP into a folder of your choice. Open this directory as a vault in Obsidian (Open folder as vault), or open README.md in a Markdown editor such as VS Code. Standard relative Markdown links work without plugins; math uses LaTeX delimiters supported by Obsidian and many Markdown renderers. The files contain text, not remotely hosted pages. References link to public sources; no papers are bundled. The wiki can be read offline; following reference links needs internet.

Keep the directory under local version control if desired. Do not enable synchronization or publish it unless you explicitly choose to. Agents can use AGENTS.md as project instructions; it does not launch an agent or schedule work automatically.

## Knowledge status

- **Established:** supported by a standard theorem or cited publication.
- **Derived:** a proof or calculation written here; may require independent checking.
- **Proof sketch:** key mechanism only, not a complete proof.
- **Open:** established unresolved problem in the literature baseline; recheck before claiming novelty.
- **Candidate:** an unproved research hypothesis or proposed task, not an established fact.
- **Empirical:** evidence from finite data, not proof.

References were checked at the level of bibliographic records, abstracts and accessible source excerpts; full proofs have not all been independently verified. This is a curated initial wiki, not an exhaustive systematic review. See [source notes](library/REFERENCES.md) and [log](research/LOG.md).
