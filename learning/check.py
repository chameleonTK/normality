"""Check the static artifact and optionally compare it against a hosted copy."""

import argparse
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urljoin, urlsplit
from urllib.request import urlopen

from build import LANGUAGES, ORDER, ROOT, folder, read_posts


class Page(HTMLParser):
    def __init__(self, source):
        super().__init__()
        self.ids = set()
        self.local_links = []
        self.alternates = {}
        self.lang = None
        self.headings = 0
        self.figures = 0
        self.solutions = 0
        self.references = 0
        self.equations = 0
        self.hero_label = None
        self.svg_text = []
        self.current_svg_text = None
        self.feed(source)

    def handle_starttag(self, tag, attributes):
        attrs = dict(attributes)
        if "id" in attrs:
            identifier = attrs["id"]
            require(identifier not in self.ids, f"Duplicate ID {identifier}")
            self.ids.add(identifier)
        if tag == "html":
            self.lang = attrs.get("lang")
        if tag == "h1":
            self.headings += 1
        if tag == "figure":
            self.figures += 1
        classes = attrs.get("class", "").split()
        if tag == "p" and "equation" in classes:
            self.equations += 1
        if attrs.get("role") == "img" and "hero-art" in classes:
            self.hero_label = attrs.get("aria-label")
        if tag == "text":
            self.current_svg_text = []
        if tag == "details" and "solution" in attrs.get("class", "").split():
            self.solutions += 1
        if tag == "a" and attrs.get("href", "").startswith("https://"):
            self.references += 1
        link = attrs.get("href", attrs.get("src"))
        if not link or urlsplit(link).scheme:
            return
        self.local_links.append(link)
        if tag == "link" and attrs.get("rel") == "alternate":
            self.alternates[attrs["hreflang"]] = link

    def handle_data(self, data):
        if self.current_svg_text is not None:
            self.current_svg_text.append(data)

    def handle_endtag(self, tag):
        if tag == "text" and self.current_svg_text is not None:
            self.svg_text.append("".join(self.current_svg_text).strip())
            self.current_svg_text = None


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def resolve(page, href):
    target = urlsplit(href)
    require(not target.netloc and not target.path.startswith("/"), f"Non-relative URL {href}")
    destination = (page.parent / unquote(target.path)).resolve() if target.path else page
    return destination, unquote(target.fragment)


def check(output):
    output = output.resolve()
    routes = ("", "lab", *ORDER)
    expected = {output / folder(lang, slug) / "index.html": (lang, slug)
                for lang in LANGUAGES for slug in routes}
    assets = {output / "assets" / "style.css", output / "assets" / "lab.mjs", output / ".nojekyll"}
    actual = {item for item in output.rglob("*") if item.is_file()}
    require(actual == expected.keys() | assets,
            f"Unexpected or missing artifacts: {actual ^ (expected.keys() | assets)}")
    parsed = {path: Page(path.read_text(encoding="utf-8")) for path in expected}
    posts = {lang: read_posts(lang) for lang in LANGUAGES}
    internal = 0
    for path, (lang, slug) in expected.items():
        page = parsed[path]
        require(page.lang == lang and page.headings == 1 and "main" in page.ids, str(path))
        require(set(page.alternates) == set(LANGUAGES), f"Missing translation: {path}")
        for language, href in page.alternates.items():
            counterpart = output / folder(language, slug) / "index.html"
            require(resolve(path, href) == (counterpart, ""), f"Mismatched translation: {path}")
        if not slug:
            require(page.hero_label and "3.1415" in page.hero_label
                    and page.svg_text[:5] == ["3.", "1", "4", "1", "5"], f"Missing hero digits: {path}")
        elif slug in ORDER:
            sections = {f"section-{number}" for number in range(1, len(posts[lang][slug].sections) + 1)}
            require(sections <= page.ids, f"Missing article sections: {path}")
            require({"checkpoint", "sources"} <= page.ids and page.figures == 1
                    and page.solutions == 1 and page.references >= 1 and page.equations >= 1,
                    f"Incomplete post: {path}")
        for href in page.local_links:
            target, fragment = resolve(path, href)
            require(target in actual, f"Missing target in {path}: {href}")
            require(not fragment or (target in parsed and fragment in parsed[target].ids),
                    f"Missing fragment in {path}: {href}")
            internal += 1
    print(f"Checked {len(parsed)} pages and {internal} relative links, including language counterparts.")


def check_hosted(output, site_url):
    address = urlsplit(site_url)
    require(address.scheme in {"http", "https"} and address.hostname and not (
        address.username or address.password or address.query or address.fragment
    ), "Pass the site root as an HTTP(S) URL without credentials, a query or a fragment.")
    base_url = site_url.rstrip("/") + "/"
    routes = [(folder(lang, slug), "text/html") for lang in LANGUAGES for slug in ("", "lab", *ORDER)]
    routes.extend([("assets/style.css", "text/css"), ("assets/lab.mjs", "text/javascript")])
    for route, media_type in routes:
        target = urljoin(base_url, route)
        local = output / (route if route.startswith("assets/") else f"{route}index.html")
        expected = local.read_bytes()
        try:
            with urlopen(target, timeout=10) as response:
                served_type = response.headers.get_content_type()
                served = response.read(len(expected) + 1)
        except OSError as error:
            raise SystemExit(f"Could not read {target}: {error}") from error
        acceptable = {media_type, "application/javascript"} if media_type == "text/javascript" else {media_type}
        require(served_type in acceptable, f"Unexpected media type at {target}: {served_type}")
        require(served == expected, f"Hosted content differs from the local build at {target}")
    print(f"Compared {len(routes)} hosted pages and assets against the local build at {base_url}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "_site")
    parser.add_argument("--site-url", help="HTTP(S) root URL of the same build, including any project path")
    args = parser.parse_args()
    check(args.output)
    if args.site_url:
        check_hosted(args.output, args.site_url)
