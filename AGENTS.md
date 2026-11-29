# Local research agent instructions

## Mission

Investigate normal numbers rigorously, proceeding from established mathematics to narrowly scoped novel results. π is the long-term target, not the initial proof assignment. Work only within this local directory; use public references for literature search when available, but do not publish, sync, upload project files, or overwrite a research record without authorization.

## Workflow for each agent session

1. Read [README](README.md), [agent backlog](research/AGENT-TODO.md), [theorem ledger](research/THEOREM-LEDGER.md), and [research log](research/LOG.md).
2. Choose the highest-priority ready unchecked task; respect dependencies. Record the task ID, assumptions, and current status in the log before work.
3. Consult the uploaded references in [the local library](library/) first. When you find a new reference, download the available full text into `library/`, check that the file opens, and link it from [the bibliography](library/REFERENCES.md). Reuse existing copies. If the full text is unavailable, record the source URL and access limitation. Search primary literature by exact theorem, variants, and synonyms. Record authors, title, year, DOI/URL, relevant theorem/page and access level. Do not invent citations or imply full-text reading when only an abstract was available.
4. Reconstruct proofs in your own words. Separate known results from derived lemmas, candidate conjectures and empirical findings. Use [proof template](templates/PROOF.md) or [paper template](templates/PAPER.md). Save work under `research/notes/` with the task ID in the filename.
5. Try to falsify the proposed statement with rational examples, simply normal periodic examples, sparse-zero irrational sequences, Champernowne, Stoneham, and other appropriate controls. Explicitly check hypotheses, constants, quantifier order, limit interchange, and base dependence.
6. Ask a separate proof-checking agent to review when available, or perform a clearly labelled self-audit. For reconstructions of established results, use that audit to assess the task gate and record its scope. Expert review is optional for these tasks. Never equate agreement between language models with proof validation. Formal verification in Lean or another proof assistant is optional but welcome; do not claim success without a verified build.
7. Update the theorem ledger and relevant wiki page only when evidence supports a change. Preserve disconfirmed results and obstacles in the log. Mark a task complete only when its stated deliverable and acceptance gate are met. If blocked, write the precise missing lemma and keep the checkbox open.
8. Before handing off each completed task, update [CONTINUE.md](CONTINUE.md) with the verified outcome, deliverable links, remaining gaps, and the next ready action. Record completed subtasks even when the parent task stays open.

## Non-negotiable proof constraints

- Keep the base b fixed unless explicitly proving a uniform-in-base claim. For each fixed block length k, let N tend to infinity; do not silently replace this with a joint limit.
- An almost-everywhere theorem is not a pointwise theorem for a prescribed constant. Finite tests, irrationality, transcendence, and chaos are insufficient.
- A convergence bound must apply for all sufficiently large N, or a subsequence with a justified interpolation argument. Constants must be tracked, particularly dependence on b, h, k and the target x.
- Never prove a sufficient criterion by assuming an equivalent reformulation of the same conclusion. In particular, a claim of equidistribution, maximal entropy, or o(N) Weyl sums must be independently established.
- A mathematical result is not novel merely because it is new to this repository. Distinguish literature reconstruction, new-to-project observation, candidate novelty, and independently validated new theorem.
- No claim that π is normal without a complete rigorous argument and clearly identified base. Any proof must withstand independent expert scrutiny.

## Expected outputs

Every session should leave at least one local artifact: a source annotation, proof reconstruction, counterexample, reproducible experiment, candidate lemma, or documented obstacle. Prefer small verified advances over sweeping speculative claims. Do not start with a request to solve the full π conjecture.
