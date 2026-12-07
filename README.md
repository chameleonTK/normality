# Normality Research Wiki

**Started 28 November 2026 · Status updated 7 December 2026 · Local-first knowledge base**

## Purpose

Develop a rigorous understanding of normal numbers and the mechanisms used to prove normality. The long-term goal is to investigate whether π is normal in an integer base, and ultimately absolutely normal. No proof of this conjecture is claimed. The initial project is deliberately not π-centric.

## Current checkpoint · 7 December 2026

- **Research:** the [ledger](research/THEOREM-LEDGER.md) and [Lean coverage](research/notes/LEAN-COVERAGE.md) record 52 verified rows, three established or derived rows awaiting full formalization and five open or candidate rows. T23 and its pinned R92 dependency passed the root build (9,449 jobs). [T23 proof and audit](research/notes/T23-source-map.md#7-december-2026--unconditional-theorem-verified). T21 passed the pinned root build (9,297 jobs) and 12 axiom checks. [T21 proof](research/notes/T21-source-map.md#7-december-2026--cancellation-and-simultaneous-normality). T12 and T37 passed the pinned scoped root build and 89 public theorem axiom checks. [T12/T37 verification](research/notes/T12-polynomial-concatenation.md#integrated-verification--7-december-2026). T06 passed a 9,264-job root build and 109 public theorem axiom checks. [T06 proof and audit](research/notes/T06-source-map.md#7-december-2026--full-spectrum-theorem-verified). The preceding batch accepted T18, T19, T34 and T38 after a 9,239-job root build and 126 public axiom checks. [Proof scope and evidence](research/notes/LEAN-03-batch-verification.md). These are ledger rows, including overlapping criteria, rather than distinct new theorems.
- **Active mathematical work:** the [Lean drafting batch](research/notes/LEAN-DRAFT-QUEUE.md) records three remaining rows with checked supporting proofs. π-specific cancellation, endpoint-visit bounds and independent-base transfers remain open. Exact external proof reproduction remains under RQ-15.03. Use [CONTINUE.md](CONTINUE.md) for the current handoff and [research/LOG.md](research/LOG.md) for dated evidence.
- **Learning:** 70 of 281 English/Thai topic pairs are complete. CON-05 is next. The latest recorded root and `/normality` checks passed 144 pages / 4,386 internal links and four lab tests. Browser/mobile/MathJax acceptance and hosted publication remain unverified. [Site guide](learning/README.md) · [Topic backlog](learning/BLOG_TODOS.md) · [Learning log](learning/LOGS.md).
- **Documentation:** the sixteen wiki subject pages have been reconciled with local sources. The [wiki guide](wiki/README.md) maps subjects to source/proof records and remaining gaps. The integrated Lean build is recorded in the research checkpoint. Hosted publication remains a separate status.

## Start here

| Destination | Purpose |
|---|---|
| [Beginner reading TODO](learning/BLOG_TODOS.md#reader-milestones) | A gradual path from elementary mathematics to research papers |
| [Bilingual learning site guide](learning/README.md) | English/Thai articles, local builds, editorial and release checks |
| [Agent research TODO](research/AGENT-TODO.md) | Prioritized, testable research assignments |
| [Wiki guide and research status](wiki/README.md) | Current subject/source map and verification boundaries |
| [π normality roadmap](research/notes/RQ-14-pi-normality-roadmap.md) | Published approaches, missing links to π and parallel Lean tasks |
| [External formalization audit](research/notes/RQ-15-external-audit.md) | Source status, compatibility and deduplicated external proposals |
| [Failed approaches](research/FAILED-APPROACHES.md) | Counterexamples, barriers and the missing repair hypotheses |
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

Open this directory as a vault in Obsidian (Open folder as vault), or open README.md in a Markdown editor such as VS Code. Standard relative Markdown links work without plugins; math uses LaTeX delimiters supported by Obsidian and many Markdown renderers. The [library](library/REFERENCES.md) contains accessible local full texts and records sources with limited access. The Markdown wiki and saved papers can be read offline; following public reference links needs internet. The [learning guide](learning/README.md#build-and-preview) gives the separate Jekyll build and preview commands.

The project uses local Git version control. Keep publication separate from local work: the manually triggered [Pages workflow](.github/workflows/learning-pages.yml) is tracked, while live GitHub settings and deployment remain unverified in the recorded preflight. See [deployment guidance](learning/LOGS.md#2026-12-06--github-pages-deployment-preflight). Agents can use AGENTS.md as project instructions; it does not launch an agent or schedule work automatically.

## Knowledge status

- **Established:** supported by a standard theorem or cited publication.
- **Lean-verified locally:** a named declaration has saved pinned build and axiom-audit evidence; its proof record defines the scope.
- **Source-checked / externally reported:** distinguish reading a source from reproducing its proof; see the [wiki evidence guide](wiki/README.md#evidence-and-verification).
- **Derived:** a proof or calculation written here; may require independent checking.
- **Proof sketch:** key mechanism only, not a complete proof.
- **Open:** established unresolved problem in the literature baseline; recheck before claiming novelty.
- **Candidate:** an unproved research hypothesis or proposed task, not an established fact.
- **Empirical:** evidence from finite data, not proof.

Source access ranges from full local texts and checked theorem passages to abstract-only records and reading leads. Proof reconstructions, reviews and formal verification have separate scopes; not every source theorem has been independently checked here. This is a curated knowledge base, not an exhaustive systematic review. See [source notes](library/REFERENCES.md), [coverage](research/notes/LEAN-COVERAGE.md) and [log](research/LOG.md).
