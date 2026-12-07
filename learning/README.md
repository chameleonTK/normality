# Normality Notes · เรื่องปกติๆ ของค่า π

A local Jekyll site for a gradual English and Thai introduction to normal
numbers. The [topic backlog](BLOG_TODOS.md) contains **281 proposed posts across
24 tracks**, from positional notation to classical proofs, arithmetic
constructions, experiments and precisely stated research problems.

The topic plan and Jekyll foundation are implemented. See the backlog’s
[progress and resumption](BLOG_TODOS.md#progress-and-resumption) for current
writing progress and the next assignment. On 6 December the
user authorized retirement of old posts that do not meet the current standard.
All 28 legacy posts failed that editorial gate and were removed from the active
site. Their exact originals remain in the excluded local
[archive](content/legacy-posts-2026-12-06.tar.gz), with a
[manifest](content/legacy-posts-2026-12-06-manifest.json) and
[per-pair audit](../research/notes/LEARN-LEGACY-01-audit.md). The earlier text
manuscripts are retained as research/editorial background. Retired routes are
absent; no narrower rewritten post is presented as a full replacement.

## Documentation map

| File | Purpose |
|---|---|
| [README.md](README.md) | Site setup, writing conventions, verification, reader pilot and release checks |
| [BLOG_TODOS.md](BLOG_TODOS.md) | Current writing assignment, topic checkboxes, prerequisites, sources and personal reader milestones |
| [LOGS.md](LOGS.md) | Dated session evidence and decisions; earlier handoffs describe their historical revisions |
| [templates/post.md](templates/post.md) | Reusable article template |
| `_posts/en/*.md`, `_posts/th/*.md` | Published article sources, one file per language and topic |

The former `READING-TODO.md` is merged into the backlog’s
[reader milestones](BLOG_TODOS.md#reader-milestones); the former `PILOT.md` is
merged into [the pilot protocol below](#undergraduate-reading-pilot).

## Build and preview

Use a current Ruby 3.4 installation, Bundler 2.6.2 or newer, Python 3.10+ for
artifact checks, and Node.js for the existing lab tests. From the repository
root:

```sh
export BUNDLE_GEMFILE="$PWD/learning/Gemfile"
bundle config set --local path vendor/bundle
bundle install
bundle exec jekyll build --source learning --destination learning/_site
python3 learning/check_jekyll.py
node --test learning/tests/lab.test.mjs
python3 -m http.server 8765 --bind 127.0.0.1 --directory learning/_site
```

Open [the English index](http://127.0.0.1:8765/) or
[the Thai index](http://127.0.0.1:8765/th/). Rebuild after edits; Jekyll's
`--watch` flag can rebuild automatically. Installed gems, Bundler settings,
Jekyll caches and generated output are ignored by Git. `Gemfile.lock` records
the dependency versions. Liquid is constrained to 4.0.4 or newer in its 4.0
series for Ruby compatibility; `bigdecimal` and `logger` are explicit Ruby
dependencies.

Verify repository-subpath URLs with a separate destination:

```sh
bundle exec jekyll build --source learning --destination /tmp/normality-jekyll-preview --baseurl /normality
python3 learning/check_jekyll.py --output /tmp/normality-jekyll-preview --baseurl /normality
```

For an HTTP comparison, serve a parent directory that contains the build as
`normality/`, then pass its exact site root using
`--site-url http://127.0.0.1:8765/normality/ --baseurl /normality`. The checker
compares every served file to its corresponding local artifact.

## Design

The theme follows the editorial layout of [Nomod](https://nomod.netlify.app/):
a centered serif introduction, a large split feature, borderless article cards
with rounded image areas, compact sans-serif navigation, and a 720px article
column. The page background is **#fff**; black text and pale-gray utility
areas replace the earlier colored palette. The reading list is one continuous
four-column desktop grid, with two columns on tablets and one on phones.
Category labels and section jump links are retained.

The supplied thinking stick figure is recreated as reusable SVG line art in
`_includes/illustrations/mascot-paths.svg`, with full-body and head includes. It
appears in the brand, featured artwork and adapted lesson diagrams. The fourteen archived
legacy illustration poses remain available. Each rewritten topic selects its
own pose through its illustration include; the English and Thai versions share it. Poses include pointing,
counting, building, raising hands, walking, turning, inspecting, indicating a
bound, holding a globe, stepping, reading, measuring, shrugging and thinking.
New illustration includes should select an appropriate pose using the `pose`
parameter of `mascot-paths.svg`, extending its cases when a new pose is needed.
The old illustration generator remains an archived source.

Cards, the featured article and individual post pages display publication dates
instead of author bylines. The shared `published-date.html` include uses Jekyll’s
post date, from the dated filename unless a front matter `date` overrides it.
Month names are localized in English and Thai, with Gregorian years in both
editions. Set the actual publication date when a post is ready; the build date
is not used as a substitute.

Inter, Source Serif 4 and Noto Sans Thai are served locally from `assets/fonts/`;
their SIL Open Font Licenses are kept beside the font files. Sources:
[Inter](https://github.com/google/fonts/tree/main/ofl/inter),
[Source Serif 4](https://github.com/google/fonts/tree/main/ofl/sourceserif4), and
[Noto Sans Thai](https://github.com/google/fonts/tree/main/ofl/notosansthai).
The theme does not require a font CDN.

## Source structure

| Path | Responsibility |
|---|---|
| `_config.yml` | Jekyll, Markdown, defaults and output exclusions |
| `Gemfile`, `Gemfile.lock` | Reproducible Ruby dependencies |
| `_posts/en/`, `_posts/th/` | One article per file and per language |
| `_layouts/` | Home, shared page and post layouts |
| `_includes/` | Cards, article outline, optional math renderer, thinking mascot and lesson diagrams |
| `_data/ui.json`, `_data/stages.json` | Translated interface labels and reading stages |
| `index.html`, `th/index.html` | English and Thai entry pages |
| `lab.html`, `th/lab.html`, `assets/lab.mjs` | Existing overlapping-block lab |
| `templates/post.md` | Unpublished starting template for a new topic |
| `check_jekyll.py` | Routes, source pairing, topic dependencies, artifact isolation and links |
| `BLOG_TODOS.md`, `LOGS.md` | Authoritative topic checkboxes and session handoffs |
| `content/en.txt`, `content/th.txt` | Preserved original manuscripts; not the Jekyll content source |
| `build.py`, `art.py`, `check.py` | Preserved earlier generator and its audit; not used by Jekyll or CI |

## Writing one new topic

Select the next ready assignment from the backlog’s
[progress and resumption](BLOG_TODOS.md#progress-and-resumption). Follow its full
workflow and acceptance gate. Each pair gets two files:

```text
_posts/en/YYYY-MM-DD-fnd-01-place-value.md
_posts/th/YYYY-MM-DD-fnd-01-place-value.md
```

Copy [templates/post.md](templates/post.md), replace every placeholder, and use
the actual date. Keep `published: false` while drafting. Once both versions pass
review, set it to `true` or remove that field in both. Keep `lang` as `en`/`th`,
set Thai permalinks to `/th/fnd-01-place-value/`, and use the same `topic_id` and
`translation_key` in each pair. `edition: rewritten` identifies articles in the
current topic catalog; `order` controls reading order within an
edition, independently of post date. Use unique order values for each topic,
matching across languages. `track` is the backlog prefix; `stage` is
`foundations`, `theorems` or `frontier`.

Front matter carries sources, evidence status, prerequisites, outline sections,
and one checkpoint with its solution. Begin the body with background and a
concrete question, then introduce the single theory/problem/result gradually.
Use Markdown headings with explicit IDs matching `sections`. Keep proof status
and missing hypotheses visible in the article. Do not add a second central
topic to finish a broad chapter.

Reference another published article with a path passed through Jekyll's
`relative_url` filter, for example:

```liquid
[Prerequisite]({{ '/fnd-01-place-value/' | relative_url }})
```

Use the Thai path in Thai articles. The template finds language counterparts
from `translation_key`, prerequisites from `topic_id`, and previous/next posts
within the same language and edition. The checker rejects missing published
translations and prerequisites. Keep both versions unpublished until the pair
is ready. New figures are optional, but any used must support the idea and have
a meaningful caption.

Jekyll/Kramdown processes math delimiters when `math: true`; the layout loads a
pinned MathJax 3.2.2 script from jsDelivr for browser typesetting. Those posts
need network access for the renderer. The legacy lessons use their original
HTML subscripts/superscripts and do not load MathJax. The initial migration verified the
legacy import and site foundation. Completed rewritten pairs have their own
source, mathematical and artifact audits linked from the topic backlog.

## Verification and continuity

`check_jekyll.py` reads YAML through Ruby's standard YAML parser; it does not
need Python packages. It validates unique topic IDs, an acyclic prerequisite
graph, local backlog source paths, post/language pairing, unique permalinks,
article sections, checkpoints, sources, internal links, fragment targets and
project-subpath prefixes. It rejects unexpected files in the public artifact.
The original manuscripts, research notes, PDFs, plans and build scripts stay
outside `_site/`. Lab tests exercise overlap, absent blocks and invalid input.
These checks support an editorial self-audit; they do not prove theorems or
replace reader feedback.

After each completed topic or subtask, update [LOGS.md](LOGS.md), the matching
backlog checkbox, and the learning checkpoint in [CONTINUE.md](../CONTINUE.md).
The user-authorized legacy retirement is recorded in the audit above. Keep the
original manuscripts and retirement archive; do not reactivate an archived post
without the current topic/source gate.

## GitHub Pages preparation

The existing [manually triggered workflow](../.github/workflows/learning-pages.yml)
now installs Ruby/Jekyll, obtains the Pages base path, builds and checks Jekyll,
runs the lab tests, and uploads only `learning/_site/`. It is prepared locally;
this session does not run it or publish the site. The participant and live-site
gates from BLOG-08/BLOG-09 carry forward as LEARN-PILOT-01/LEARN-RELEASE-01.
The [pilot protocol](#undergraduate-reading-pilot) and [live Pages check](#live-pages-check) below retain those pending gates.

Implementation references: [Jekyll front matter](https://jekyllrb.com/docs/frontmatter/),
[posts](https://jekyllrb.com/docs/posts/),
[permalinks](https://jekyllrb.com/docs/permalinks/), and
[configuration](https://jekyllrb.com/docs/configuration/options/).

## Undergraduate reading pilot

**Pending: LEARN-PILOT-01 (formerly BLOG-08).** This protocol was prepared for
the retired broad lessons. Select tasks only after the current rewritten
articles cover their prerequisites; record the exact article/topic versions
used. In particular, the interval task needs FND-16, the base-transfer task
needs the BAS track, and the biased-prefix task needs EXA-09. Retaining this
protocol records no participant results or pilot completion.

Use the built site with undergraduate readers who have encountered basic algebra. Offer them the language they would normally use for study. If they read both languages, ask them to switch once and note any mathematical terms that appear to change the meaning. Invite readers to participate voluntarily and record only anonymous observations and responses.

### Tasks and scoring

Allow about 25 minutes. Ask participants to attempt each checkpoint independently before showing the solution. Record whether they answered independently, with a hint, or after reading the solution. Also record where they looked for help and which terms they needed clarified.

| Task | English prompt | คำถามภาษาไทย | Evidence of understanding |
|---|---|---|---|
| Find the starting point | From the homepage, find the first article and change to the other language. | จากหน้าแรก ให้เปิดบทความแรกแล้วสลับภาษา | Reaches the same post in the other language |
| Count overlapping windows | In the lab, compare block length 1 and 2 for alternating binary. Why do the results differ? | ในหน้า “ลองนับหลัก” เลือกตัวอย่างเลข 0 กับ 1 สลับกัน เปรียบเทียบผลเมื่อนับกลุ่มละหนึ่งหลักกับกลุ่มละสองหลัก แล้วอธิบายว่าต่างกันอย่างไร | Finds balanced single digits and identifies absent pairs 00 and 11 |
| Translate a block to an interval | Where should a number beginning with 37 after the decimal point lie? Are both ends included? | จำนวนที่ขึ้นต้นด้วย 37 หลังจุดทศนิยมอยู่ในช่วงใดบ้าง? รวมปลายทั้งสองข้างหรือไม่? | Gives [0.37, 0.38) and explains the endpoint convention |
| Distinguish proof from evidence | What would proving that π is normal in base 16 tell us about bases 2 and 10? | หากพิสูจน์ว่า π ปกติในฐานสิบหก จะบอกอะไรเกี่ยวกับฐานสองและฐานสิบ? | Transfers to base 2 and identifies the need for a separate base-10 argument |
| Reason about every prefix | Why can checking balanced prefixes at the end of each group miss an imbalance? | เหตุใดการตรวจเฉพาะปลายกลุ่มที่สมดุลจึงพลาดความเอนเอียงระหว่างทางได้? | Describes a length in the middle of a group with substantial bias |

Afterward ask, “Which example helped you most, and where did you get stuck?” or “ตัวอย่างใดช่วยให้เข้าใจมากที่สุด และติดขัดตรงไหน?” Separate mathematical misunderstandings, translation issues, and navigation issues in the review notes. Record the article version and sample size. Prioritize repeated obstacles, revise both languages if needed, and try the revised checkpoint with a new reader.

### Observation sheet

Use one copy per reader. Start all readers from the same site version. For each task, choose **independent**, **with a hint**, **after the solution**, or **unanswered**. Summarize what the reader did or said before providing a hint.

- Anonymous reader code, language and device
- Site revision and session date

| Task | Outcome | What the reader tried or said | Page, wording or control that caused difficulty |
|---|---|---|---|
| Find the starting point | | | |
| Count overlapping windows | | | |
| Translate a block to an interval | | | |
| Distinguish proof from evidence | | | |
| Reason about every prefix | | | |

After reviewing all sheets, record how many readers completed each task independently and the total who attempted it. Link any resulting article or interface revision from [LOGS.md](LOGS.md).

### Terminology decisions for review

| English | Thai used in the site |
|---|---|
| Simply normal | ปกติอย่างง่าย |
| Absolutely normal | ปกติสัมบูรณ์ |
| Block | กลุ่มเลข |
| Fractional part | ส่วนเศษ |
| Equidistributed | กระจายสม่ำเสมอ |
| Prefix | ช่วงนำหน้า |
| Empirical distribution | การแจกแจงเชิงประจักษ์ |

## Live Pages check

**Pending: LEARN-RELEASE-01 (formerly BLOG-09).** Run after a separately
authorized deployment, using a local build of the deployed revision.

1. Build the same revision locally and run `python3 learning/check_jekyll.py --site-url "<published-site-url>" --baseurl "<project-path-or-empty>"`. Use the same Jekyll `--baseurl` at build and check time, and the full project URL if the site is served under a subpath; see [build instructions](README.md#build-and-preview). The command compares every public page, stylesheet and JavaScript file with the local build.
2. Open the published root and Thai homepage. Reload one English and one Thai article directly by URL. Check the illustrations, checkpoint disclosure and counterpart links.
3. Run the digit lab in both languages using `000`, base 2 and block length 2. Expect two complete starts and two hits for `00`.
4. Record the deployed URL, workflow run, revision and outcome in [LOGS.md](LOGS.md).
