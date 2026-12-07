# LEARN-EDITORIAL-02 · Review of the ten new bilingual pairs

7 December 2026. Editorial self-audit of the twenty article files dated 2026-12-07, from FND-16 through PRO-01. Reviewed both article bodies, outlines, captions, checkpoints and solutions against the two requirements supplied by the user. Read the paired prose directly and compared the teaching sequence and examples. Structural checks supplement that reading.

## Thai authorship

All ten Thai articles provide Thai exposition with their own motivating questions and phrasing. The paired texts share mathematical content and source statements. Their explanations do not follow a sentence-by-sentence translation pattern. The earlier writing log records a completed English pass followed by a Thai pass for each topic. Text comparison supports the editorial assessment but cannot by itself establish the full history of authorship.

| Topic | Evidence from the paired texts |
|---|---|
| FND-16 | Thai begins with binary 01 and builds its interval before the general formula. English begins with decimal 37 and the integer index. The Thai checkpoint is ternary 02. |
| EXA-01 | Thai opens with the two possible starts in binary 1/3 and works terminating binary 5/8. English opens with decimal 1/6 and its crossing words. |
| EXA-02 | Thai counts complete two-digit groups using N = 2m + r. English counts odd and even positions with floor and ceiling. The questions test different endpoints and starting digits. |
| EXA-03 | Thai constructs groups ending in a 1, giving triangular positions. English puts ones at powers of two. Each proves density zero for its own construction. |
| EXA-04 | Thai repeats 01222 and uses upper and lower bounds. English repeats 0012 and uses an exact residual formula. |
| EXA-05 | Thai contradicts a proposed period by inspecting the position j! + p, then bounds the share by 1/(m−1). English argues from bounded gaps in a periodic tail and uses an exponential bound on the share. |
| EXA-07 | Thai opens with the balanced binary prefix 0011 and works its value 3/16. English starts with a supplied million-digit prefix and works decimal 012. |
| EXA-09 | Thai triples run lengths, obtaining a midpoint limit of 1/4. English doubles them, obtaining 1/3. Both compare with full-stage balance 1/2. |
| EXA-10 | Thai pads with 2^j zeros and uses the previous stage for its denominator bound. English pads with j²S_j zeros and separates the two parts of a stage. |
| PRO-01 | Thai introduces a three-sector wheel and ternary outcomes. English starts with coin tosses and binary outcomes. Both reach the same finite joint-probability rule. |

Thai wording revisions clarified the opening question in FND-16 and replaced an awkward phrase about a fraction of positions in EXA-03. EXA-05 now introduces its question in ordinary Thai before defining factorial positions and writing the series.

## One subject in each file

Every topic has one English file and one Thai file under learning/_posts/. Each pair uses a single topic ID. The twenty reviewed files cover ten central subjects.

| Topic | Central subject | Scope assessment |
|---|---|---|
| FND-16 | A fixed word determines a half-open interval | The index and endpoint proof establish the same correspondence. |
| EXA-01 | Rational expansions miss sufficiently long words | Remainder repetition is the supporting step for the missing-word proof. |
| EXA-02 | An alternating binary expansion is simply normal and fails pair normality | Both counts establish one counterexample to the implication. |
| EXA-03 | Infinite occurrence can have density zero | Each language constructs and counts one sequence. |
| EXA-04 | All digit densities can be positive and unequal | The partial-period calculation establishes the counterexample. |
| EXA-05 | A specified irrational number has zero-digit density one | Irrationality and the density estimate are the two properties required to establish this single example. |
| EXA-07 | Every finite prefix has a nonnormal continuation | The rational construction and its zero frequency establish that continuation. |
| EXA-09 | Balanced selected endpoints can conceal failure of the full limit | Two cutoff calculations establish the failure in one sequence. |
| EXA-10 | Every word can occur while digit frequencies fail normality | The intact inserted words and the density bound establish one example. |
| PRO-01 | Independent uniform digits as a probability model | Finite joint probabilities specify the model. Uniform-point cylinders justify a realization of that same model. |

No topic needs to be split to meet the requested single-subject scope. The supporting proofs and examples serve each article's central question.

## Gradual introduction

All twenty articles begin with a concrete setup, then introduce notation and develop the claimed result. The initial pacing needed improvement in three pairs.

- EXA-05 introduced the series and convergence too early. Both versions now begin with the digit pattern and the question it raises, explain factorials, and introduce the series in a separate section. The Thai introduction uses the 95-zero gap. The English introduction uses the four ones among the first hundred digits.
- EXA-10 moved from the word list to general padding bounds too quickly. The Thai text now shows the first three rounds. The English text explains the fourth-stage padding with an explicit numerical bound before giving the formula.
- PRO-01 introduced finite joint probabilities immediately after the opening setup. Both versions now count concrete two-digit outcomes before defining the general rule, using the language's own chosen experiment.

EXA-03 in Thai now explicitly states base two and asks the density question before the count. Its triangular-position construction is retained. Other posts already supply a motivating example before their formal reasoning.

Each reviewed article includes a solved checkpoint. Reader testing would give additional evidence about comprehension. This self-audit assesses the text and its mathematical teaching sequence.

## Verification

The revised root and /normality builds each passed 54 pages and 1,562 internal links. All four digit-lab tests passed. Structural checks confirmed ten topic pairs in twenty separate files, a background section first in every article, and a question with a solution in each file. git diff --check passed. The audit covers content and structure. Browser typography and MathJax rendering remain unverified.
