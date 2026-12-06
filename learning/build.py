"""Generate the English and Thai static editions of Normality Notes."""

import argparse
import re
from dataclasses import dataclass
from html import escape
from pathlib import Path
from shutil import copytree

from art import drawing

ROOT = Path(__file__).resolve().parent
LANGUAGES = ("en", "th")
STAGES = {
    "foundations": ("digits", "blocks", "construct"),
    "theorems": ("borel", "wall", "weyl", "stoneham", "domination", "absolute"),
    "frontier": ("dynamics", "information", "approximation", "open-questions", "pi"),
}
ORDER = tuple(slug for slugs in STAGES.values() for slug in slugs)
THEMES = ("mint", "lavender", "yellow")
MANUSCRIPT_MARKUP = re.compile(r"\[\[([^\[\]]+)\]\]|([_^])\{([^{}]+)\}")
NORMAL = ("Bugeaud (2012), Normal numbers", "https://staff.dc.uba.ar/becher/aa/Bugeaud2012.pdf")
SOURCES = {
    "digits": (("OpenStax, Precalculus", "https://openstax.org/details/books/precalculus-2e"), NORMAL),
    "blocks": (NORMAL,),
    "construct": (("Champernowne (1933)", "https://doi.org/10.1112/jlms/s1-8.4.254"),
                  ("Copeland and Erdős (1946)", "https://doi.org/10.1090/S0002-9904-1946-08657-7"),
                  ("Hoeffding (1963), Theorem 2", "https://doi.org/10.1080/01621459.1963.10500830")),
    "borel": (("Borel (1909)", "https://doi.org/10.1007/BF03019651"), NORMAL),
    "wall": (("Wall (1949), Berkeley thesis record", "https://math.berkeley.edu/publications/normal-numbers"),
             ("Maxfield (1953), Theorems 3 and 5", "https://doi.org/10.2140/pjm.1953.3.189"), NORMAL),
    "weyl": (("Weyl (1916)", "https://doi.org/10.1007/BF01475864"),),
    "stoneham": (("Bailey and Crandall (2002), §4", "https://doi.org/10.1080/10586458.2002.10504704"),
                 ("Bailey and Borwein (2012)", "https://doi.org/10.1007/s11139-012-9417-3")),
    "domination": (("Piatetski–Shapiro (1951), Theorem II", "https://www.mathnet.ru/eng/im3297"), NORMAL),
    "absolute": (("Aistleitner, Becher, Scheerer and Slaman (2017)", "https://arxiv.org/abs/1707.02628"),),
    "dynamics": (("Hochman and Shmerkin (2015)", "https://arxiv.org/abs/1302.5792"), NORMAL),
    "information": (("Becher and Heiber (2013)", "https://staff.dc.uba.ar/becher/papers/becher_heiber_tcs2013.pdf"),),
    "approximation": (("Szüsz and Volkmann (1994), §0.9", "https://doi.org/10.1515/form.1994.6.399"),
                      ("Adamczewski and Bugeaud (2007)", "https://annals.math.princeton.edu/2007/165-2/p04")),
    "open-questions": (("Adamczewski and Bugeaud (2007)", "https://annals.math.princeton.edu/2007/165-2/p04"),
                       ("Schmidt (1960)", "https://doi.org/10.2140/pjm.1960.10.661"),
                       ("Bugeaud (2012), Conjectures and open questions", "https://www.cambridge.org/core/books/abs/distribution-modulo-one-and-diophantine-approximation/conjectures-and-open-questions/225A54D22B2100C24FF891184D9D8D8A")),
    "pi": (("Bailey, Borwein and Plouffe (1997)", "https://doi.org/10.1090/S0025-5718-97-00856-9"),
           ("Bailey and Crandall (2001), Hypothesis A", "https://www.davidhbailey.com/dhbpapers/baicran.pdf"),
           ("Bailey et al. (2012), empirical study", "https://doi.org/10.1080/10586458.2012.665333")),
}
RELATED = {
    "stoneham": ("digits", "pi"), "domination": ("wall", "dynamics"),
    "absolute": ("borel", "construct"), "dynamics": ("wall", "domination"),
    "information": ("blocks", "construct"), "approximation": ("digits", "open-questions"),
    "open-questions": ("stoneham", "pi"), "pi": ("wall", "weyl", "stoneham"),
}
LABELS = {
    "brand": ("Normality Notes", "เรื่องปกติๆ ของค่า π"),
    "skip": ("Skip to content", "ข้ามไปยังเนื้อหา"),
    "nav": ("Main navigation", "เมนูหลัก"),
    "languages": ("Languages", "ภาษา"),
    "reading": ("Reading path", "สารบัญ"),
    "lab": ("Digit lab", "ลองนับหลัก"),
    "start": ("Start with the first post", "เริ่มจากทศนิยม"),
    "hero": ("Are the digits of π <em>normal?</em>", "เรื่องปกติๆ ของ<em>ค่า π</em>"),
    "hero_art": ("Stick figures with the opening digits of pi, 3.1415", "ภาพคนก้างปลากับตัวเลขช่วงแรกของ π คือ 3.1415"),
    "intro": ("Start with everyday decimals. Follow the proofs that explain when digits share fairly, and see what remains open for π.",
              "หลังจุดใน 3.14159… เลข 7 โผล่บ่อยพอ ๆ กับเลข 8 ไหม แล้วคู่ 77 ล่ะ? จากโจทย์นับเลขง่าย ๆ คำถามนี้พาเราไปถึงความน่าจะเป็น อนุกรมฟูเรียร์ และเรื่องของ π ที่ยังไม่มีใครตอบได้"),
    "foundations": ("Foundations", "เริ่มจากหลักทศนิยม"),
    "theorems": ("Classical theorems and constructions", "จากการนับไปสู่บทพิสูจน์"),
    "frontier": ("Advanced topics and open problems", "เครื่องมือขั้นสูงและโจทย์ที่ยังค้าง"),
    "short_theorems": ("Theorems", "ทฤษฎีบท"),
    "short_frontier": ("Frontier", "ปัญหาเปิด"),
    "toc": ("In this post", "ในบทความนี้"),
    "try": ("Try it", "ลองทำดู"),
    "answer": ("Show the solution", "ดูเฉลย"),
    "sources": ("Further reading", "อ่านเพิ่มเติม"),
    "prev": ("Previous", "บทก่อนหน้า"),
    "next": ("Next", "บทถัดไป"),
    "related": ("Related reading", "บทความที่เกี่ยวข้อง"),
    "lab_intro": ("Count overlapping blocks in a finite digit sample. Compare the observed proportions with the target b⁻ᵏ for normality in base b.",
                  "พิมพ์เลขหลังจุดหรือเลือกตัวอย่าง แล้วลองเลื่อนกรอบนับทีละหลัก เช่น ใน 000 เราเห็นคู่ 00 สองครั้ง ถ้าเลือกฐาน b และกลุ่มยาว k หลัก ตารางจะเทียบสัดส่วนที่นับได้กับ b⁻ᵏ"),
    "sample": ("Sample", "ตัวอย่าง"),
    "alternating": ("Alternating binary", "เลข 0 กับ 1 สลับกัน"),
    "champernowne": ("Champernowne in decimal", "ต่อเลข 1, 2, 3, … แบบแชมเพอร์นาวน์"),
    "sample_pi": ("First 50 decimal digits of π", "ทศนิยม 50 หลักแรกของ π"),
    "custom": ("Custom digits", "ป้อนเลขเอง"),
    "base": ("Base", "ฐาน"),
    "length": ("Block length", "จำนวนหลักต่อกลุ่ม"),
    "digit_input": ("Digits after the point", "เลขหลังจุด"),
    "input_hint": ("Use 0–9 and, in base 16, A–F. Spaces are allowed.",
                   "ใช้เลข 0–9 และใช้ A–F ได้ในฐานสิบหก เว้นวรรคได้"),
    "count": ("Count blocks", "นับกลุ่มเลข"),
    "block": ("Block", "กลุ่มเลข"),
    "hits": ("Count", "จำนวนครั้ง"),
    "observed": ("Observed", "สัดส่วนที่พบ"),
    "expected": ("Target", "ค่าเป้าหมาย"),
    "finite": ("A finite sample can illustrate the definition. Establishing normality requires the limit for every fixed block.",
               "ตารางนี้บอกว่าเกิดอะไรขึ้นในตัวอย่างที่ป้อน ส่วนความปกติถามว่าสัดส่วนของแต่ละกลุ่มลู่ไปที่เท่าไรเมื่อเพิ่มหลักไปเรื่อย ๆ"),
    "javascript": ("Enable JavaScript to run the digit counter.", "เปิด JavaScript เพื่อใช้เครื่องมือนับกลุ่มเลข"),
}
CAPTIONS = {
    "digits": ("Each position has its own place value.", "ใน 0.625 เลข 6 อยู่หลักส่วนสิบ ส่วนเลข 2 อยู่หลักส่วนร้อย"),
    "blocks": ("Slide the window one position at a time. Adjacent windows can overlap.", "กรอบ 01 กับ 10 ที่อยู่ติดกันใช้เลข 1 ตัวเดียวกัน"),
    "construct": ("Concatenate integers and count through each join.", "พอเขียน 9 กับ 10 ต่อกันเป็น 910 คู่ 91 ก็โผล่ตรงรอยต่อ"),
    "borel": ("A finite sample can have uneven counts even under uniform sampling.", "สุ่มอย่างยุติธรรมก็ยังได้แท่งสูงต่ำต่างกันเมื่อดูเลขเพียงช่วงสั้น ๆ"),
    "wall": ("The decimal interval for 37 includes its left endpoint only.", "จุดทึบที่ 0.37 อยู่ในช่อง 37 ส่วนจุดโปร่งที่ 0.38 ไปอยู่ช่องถัดไป"),
    "weyl": ("A complex phase gives a unit vector on the circle.", "เลื่อนตำแหน่งบนเส้นจำนวนแล้วดูว่าลูกศรหมุนไปมุมไหน"),
    "stoneham": ("Repeated multiplication generates a cycle of remainders.", "เริ่มจากเศษ 1 คูณ 2 ไปเรื่อย ๆ แล้วดูว่าเศษกลับมาที่ 1 เมื่อไร"),
    "domination": ("The dashed line represents a common upper bound relative to the target.", "ถ้าวัดความถี่เป็นกี่เท่าของค่าที่ควรได้ เราขอให้ทุกแท่งอยู่ใต้เพดาน C เดียวกัน"),
    "absolute": ("Each stage narrows the interval of possible outputs.", "ช่วงที่แคบลงบอกหลักของจำนวนได้ละเอียดขึ้น และต้องยังเหลือค่าที่เลือกต่อได้"),
    "dynamics": ("Each visit adds one pin to the empirical distribution.", "แวะจุดเดิมสองครั้งก็ลงหมุดซ้อนสองอัน จุดนั้นจึงมีน้ำหนักมากขึ้น"),
    "information": ("Entropy summarizes the distribution of block frequencies.", "H รวมความไม่แน่นอนของกลุ่มเลขทั้งหมดให้เหลือค่าเดียว"),
    "approximation": ("A zero run pushes the first possible truncation error to a later digit.", "ถ้าตัดทศนิยมหลังเลข 1 ศูนย์สามตัวถัดไปเลื่อนตำแหน่งแรกที่อาจมีความคลาดเคลื่อนออกไป"),
    "open-questions": ("Changing the base changes the question being asked.", "คำตอบในฐานสองจะเดินไปถึงฐานสิบได้หรือ ต้องดูว่าสองฐานเกี่ยวข้องกันอย่างไร"),
    "pi": ("A magnifying glass can inspect a digit. The conjecture concerns an infinite limit.", "ต่อให้ซูมเห็นหลักที่อยู่ไกลมาก เราก็ยังต้องอธิบายว่าเกิดอะไรขึ้นเมื่อเพิ่มจำนวนหลักที่นับ"),
}


@dataclass(frozen=True)
class Post:
    title: str
    summary: str
    sections: tuple
    question: str
    answer: str


def read_posts(lang):
    text = (ROOT / "content" / f"{lang}.txt").read_text(encoding="utf-8")
    posts = {}
    for manuscript in re.split(r"\n(?=@)", text.strip()):
        marker, title, summary, *body, question, answer = manuscript.strip().splitlines()
        slug = marker.removeprefix("@")
        if (slug in posts or not marker.startswith("@") or not question.startswith("? ")
                or not answer.startswith("! ") or not body or not body[0].startswith("## ")):
            raise ValueError(f"Invalid {lang} manuscript: {marker}")
        sections = []
        for section in re.split(r"\n(?=## )", "\n".join(body)):
            heading, _, content = section[3:].partition("\n")
            paragraphs = tuple(part for part in re.split(r"\n\s*\n|\n(?== )", content.strip()) if part)
            if not heading.strip() or not paragraphs:
                raise ValueError(f"Invalid section in {lang}/{slug}")
            sections.append((heading, paragraphs))
        posts[slug] = Post(title, summary, tuple(sections), question[2:], answer[2:])
    if set(posts) != set(ORDER):
        raise ValueError(f"The {lang} article list differs from the curriculum")
    return posts


def folder(lang, slug=""):
    return ("th/" if lang == "th" else "") + (f"{slug}/" if slug else "")


def manuscript_text(paragraph, link):
    parts = []
    start = 0
    for match in MANUSCRIPT_MARKUP.finditer(paragraph):
        parts.append(escape(paragraph[start:match.start()]))
        article, script, expression = match.groups()
        if article:
            target, _, label = article.partition("|")
            if target not in (*ORDER, "lab") or not label:
                raise ValueError(f"Invalid article link: {article}")
            parts.append(f'<a href="{link(target)}">{escape(label)}</a>')
        else:
            tag = "sub" if script == "_" else "sup"
            parts.append(f"<{tag}>{escape(expression)}</{tag}>")
        start = match.end()
    parts.append(escape(paragraph[start:]))
    return "".join(parts)


def manuscript_block(paragraph, link):
    if paragraph.startswith("= "):
        return f'<p class="equation" dir="ltr">{manuscript_text(paragraph[2:], link)}</p>'
    return f'<p>{manuscript_text(paragraph, link)}</p>'


class Edition:
    def __init__(self, lang, output):
        self.lang = lang
        self.output = output
        self.posts = read_posts(lang)
        self.language_index = LANGUAGES.index(lang)

    def text(self, key):
        return LABELS[key][self.language_index]

    def write(self, slug, title, description, render):
        current = folder(self.lang, slug)
        prefix = "../" * current.count("/")

        def link(target="", lang=None):
            return prefix + folder(lang or self.lang, target) + "index.html"

        t = self.text
        alternatives = []
        switcher = []
        for lang, name in (("en", "EN"), ("th", "ไทย")):
            href = link(slug, lang)
            alternatives.append(f'<link rel="alternate" hreflang="{lang}" href="{href}">')
            current_page = ' aria-current="page"' if lang == self.lang else ""
            switcher.append(f'<a href="{href}" lang="{lang}" hreflang="{lang}"{current_page}>{name}</a>')
        script = f'<script type="module" src="{prefix}assets/lab.mjs"></script>' if slug == "lab" else ""
        page = f'''<!doctype html>
<html lang="{self.lang}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="{escape(description)}">
<title>{escape(title)}</title>
<link rel="stylesheet" href="{prefix}assets/style.css">
{"".join(alternatives)}
</head>
<body>
<a class="skip" href="#main">{t("skip")}</a>
<header class="top"><div class="wrap">
<a class="brand" href="{link()}"><span aria-hidden="true">π</span>{t("brand")}</a>
<nav aria-label="{t("nav")}"><a href="{link()}#reading">{t("reading")}</a><a href="{link("lab")}">{t("lab")}</a>
<div class="languages" role="group" aria-label="{t("languages")}">{"".join(switcher)}</div></nav>
</div></header>
{render(link)}
<footer><div class="wrap"><span>{t("brand")}</span><a href="{link()}#reading">{t("reading")}</a></div></footer>
{script}
</body>
</html>
'''
        destination = self.output / current / "index.html"
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_text(page, encoding="utf-8")

    def index(self, link):
        t = self.text
        jumps, groups = [], []
        for stage, slugs in STAGES.items():
            short = f"short_{stage}" if stage != "foundations" else stage
            jumps.append(f'<a href="#{stage}">{t(short)}</a>')
            cards = []
            for slug in slugs:
                post = self.posts[slug]
                cards.append(f'''<a class="card" href="{link(slug)}">{art(slug)}
<div class="card-copy"><h4>{escape(post.title)}</h4><p>{escape(post.summary)}</p></div></a>''')
            groups.append(f'''<section class="stage" id="{stage}">
<div class="stage-title"><span aria-hidden="true"></span><h3>{t(stage)}</h3></div>
<div class="cards">{"".join(cards)}</div></section>''')
        return f'''<main id="main">
<section class="hero"><div class="wrap"><div>
<h1>{t("hero")}</h1><p>{t("intro")}</p><a class="cta" href="{link(ORDER[0])}">{t("start")}</a></div>
<div class="hero-art" role="img" aria-label="{t("hero_art")}">{drawing("hero")}</div></div></section>
<section class="wrap catalog" id="reading"><div class="catalog-head"><h2>{t("reading")}</h2>
<nav class="stage-nav" aria-label="{t("reading")}">{"".join(jumps)}</nav></div>{"".join(groups)}</section></main>'''

    def article(self, link, slug):
        t = self.text
        post = self.posts[slug]
        stage = next(name for name, slugs in STAGES.items() if slug in slugs)
        sections, contents = [], []
        for number, (heading, paragraphs) in enumerate(post.sections, 1):
            anchor = f"section-{number}"
            body = "\n".join(manuscript_block(paragraph, link) for paragraph in paragraphs)
            sections.append(f'<section id="{anchor}"><h2>{escape(heading)}</h2>\n{body}</section>')
            contents.append(f'<li><a href="#{anchor}">{escape(heading)}</a></li>')
        contents.append(f'<li><a href="#checkpoint">{t("try")}</a></li>')
        contents.append(f'<li><a href="#sources">{t("sources")}</a></li>')
        if slug in {"blocks", "construct", "pi"}:
            contents.append(f'<li><a href="{link("lab")}">{t("lab")}</a></li>')
        related = "".join(f'<li><a href="{link(item)}">{escape(self.posts[item].title)}</a></li>'
                          for item in RELATED.get(slug, ()))
        related = f'<p class="category">{t("related")}</p><ul>{related}</ul>' if related else ""
        references = "".join(f'<li><a href="{escape(href)}">{escape(name)}</a></li>' for name, href in SOURCES[slug])
        neighbors = []
        for key, delta in (("prev", -1), ("next", 1)):
            position = ORDER.index(slug) + delta
            if 0 <= position < len(ORDER):
                neighbor = ORDER[position]
                neighbors.append(f'<a rel="{key}" href="{link(neighbor)}">{t(key)} · '
                                 f'{escape(self.posts[neighbor].title)}</a>')
        outline = f'<ol>{"".join(contents)}</ol>{related}'
        return f'''<main id="main" class="wrap article-layout">
<article class="article"><a class="breadcrumb" href="{link()}#{stage}">{t("reading")} / {t(stage)}</a>
<h1>{escape(post.title)}</h1><p class="lede">{escape(post.summary)}</p>
<details class="toc-mobile"><summary>{t("toc")}</summary>{outline}</details>
<figure>{art(slug)}<figcaption>{CAPTIONS[slug][self.language_index]}</figcaption></figure>
{"".join(sections)}
<section class="checkpoint" id="checkpoint"><h2>{t("try")}</h2><p>{escape(post.question)}</p>
<details class="solution"><summary>{t("answer")}</summary><p>{escape(post.answer)}</p></details></section>
<section class="refs" id="sources"><h2>{t("sources")}</h2><ul>{references}</ul></section>
<nav class="post-nav" aria-label="{t("reading")}">{"".join(neighbors)}</nav></article>
<nav class="toc" aria-label="{t("toc")}"><div class="category">{t("toc")}</div>
{outline}</nav></main>'''

    def lab(self, link):
        t = self.text
        presets = "".join(f'<option value="{key}">{t(key)}</option>'
                          for key in ("alternating", "champernowne", "sample_pi", "custom"))
        return f'''<main id="main" class="wrap trail"><a class="breadcrumb" href="{link()}#reading">{t("reading")}</a>
<h1>{t("lab")}</h1><p class="lede">{t("lab_intro")}</p><noscript><p>{t("javascript")}</p></noscript>
<form id="lab-form" class="lab-form" hidden>
<label><span>{t("sample")}</span><select id="preset">{presets}</select></label>
<label><span>{t("base")}</span><select id="base"><option>2</option><option>10</option><option>16</option></select></label>
<label><span>{t("length")}</span><select id="length"><option>1</option><option selected>2</option><option>3</option></select></label>
<label class="wide"><span>{t("digit_input")}</span><small id="hint">{t("input_hint")}</small>
<textarea id="digits" aria-describedby="hint" maxlength="12000" spellcheck="false" autocapitalize="off"></textarea></label>
<button class="wide" type="submit">{t("count")}</button></form>
<p id="notice" role="status" aria-live="polite" aria-atomic="true"></p>
<table id="counts" hidden><caption>{t("count")}</caption>
<thead><tr><th scope="col">{t("block")}</th><th scope="col">{t("hits")}</th>
<th scope="col">{t("observed")}</th><th scope="col">{t("expected")}</th></tr></thead><tbody></tbody></table>
<p>{t("finite")}</p><a href="{link("blocks")}">{escape(self.posts["blocks"].title)}</a></main>'''

    def build(self):
        t = self.text
        self.write("", t("brand"), t("intro"), self.index)
        self.write("lab", f'{t("lab")} | {t("brand")}', t("lab_intro"), self.lab)
        for slug in ORDER:
            post = self.posts[slug]
            self.write(slug, f'{post.title} | {t("brand")}', post.summary,
                       lambda link: self.article(link, slug))


def art(slug):
    return f'<div class="art {THEMES[ORDER.index(slug) % len(THEMES)]}">{drawing(slug)}</div>'


def build(output):
    copytree(ROOT / "assets", output / "assets", dirs_exist_ok=True)
    (output / ".nojekyll").touch()
    for lang in LANGUAGES:
        Edition(lang, output).build()
    print(f"Built {len(LANGUAGES) * (len(ORDER) + 2)} pages in {output}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "_site")
    build(parser.parse_args().output)
