"""Validate Jekyll routes, translated posts, links and the resumable topic plan."""

import argparse
import json
import re
import subprocess
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urljoin, urlsplit
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def source_pages():
    ruby = r'''
require "json"
require "yaml"
require "date"
root = ARGV.fetch(0)
files = Dir.glob(File.join(root, "_posts", "**", "*.md")) +
  ["index.html", "lab.html", "th/index.html", "th/lab.html"].map { |p| File.join(root, p) }
rows = files.filter_map do |file|
  text = File.read(file, encoding: "UTF-8")
  front = text.match(/\A---\s*\n(.*?)\n---\s*\n/m)
  raise "Missing front matter: #{file}" unless front
  data = YAML.safe_load(front[1], permitted_classes: [Date, Time], aliases: false)
  next if data["published"] == false
  data.merge("source" => file, "body" => text[front[0].length..])
end
puts JSON.generate(rows)
'''
    result = subprocess.run(["ruby", "-e", ruby, str(ROOT)], check=True,
                            capture_output=True, text=True)
    return json.loads(result.stdout)


class Page(HTMLParser):
    def __init__(self, source):
        super().__init__()
        self.ids = set()
        self.links = []
        self.alternates = {}
        self.lang = None
        self.headings = 0
        self.figures = 0
        self.solutions = 0
        self.feed(source)

    def handle_starttag(self, tag, attributes):
        attrs = dict(attributes)
        if "id" in attrs:
            require(attrs["id"] not in self.ids, f"Duplicate ID: {attrs['id']}")
            self.ids.add(attrs["id"])
        if tag == "html":
            self.lang = attrs.get("lang")
        self.headings += tag == "h1"
        self.figures += tag == "figure"
        self.solutions += tag == "details" and "solution" in attrs.get("class", "").split()
        for attribute in ("href", "src"):
            if attrs.get(attribute):
                self.links.append(attrs[attribute])
        if tag == "link" and attrs.get("rel") == "alternate":
            language = attrs["hreflang"]
            require(language not in self.alternates, f"Duplicate translation: {language}")
            self.alternates[language] = attrs["href"]


def check_backlog():
    source = (ROOT / "BLOG_TODOS.md").read_text()
    rows = [line.split("|")[1:-1] for line in source.splitlines()
            if re.match(r"\| \[[ x]\] \| [A-Z]+-\d{2} \|", line)]
    topics = {}
    for row in rows:
        identifier = row[1].strip()
        require(identifier not in topics, f"Duplicate topic: {identifier}")
        topics[identifier] = re.findall(r"\b[A-Z]+-\d{2}\b", row[3])
    require(topics, "Missing topic backlog")
    visited, active = set(), set()

    def visit(topic):
        require(topic in topics, f"Unknown prerequisite: {topic}")
        require(topic not in active, f"Cyclic topic prerequisite: {topic}")
        if topic in visited:
            return
        active.add(topic)
        for prerequisite in topics[topic]:
            visit(prerequisite)
        active.remove(topic)
        visited.add(topic)

    for topic in topics:
        visit(topic)
    for href in re.findall(r"\]\(([^)]+)\)", source):
        address = urlsplit(href)
        if not address.scheme and address.path:
            require((ROOT / unquote(address.path)).exists(), f"Missing backlog source: {href}")
    print(f"Checked {len(topics)} unique topics, prerequisite graph and local source links.")
    return topics


def resolve(output, page, href, baseurl):
    address = urlsplit(href)
    if address.scheme or address.netloc:
        return None
    if not address.path:
        return page, unquote(address.fragment)
    path = unquote(address.path)
    if path.startswith("/"):
        require(not baseurl or path.startswith(baseurl + "/"),
                f"Link escapes project subpath: {href}")
        destination = output / path[len(baseurl):].lstrip("/")
    else:
        destination = page.parent / path
    destination = destination.resolve()
    require(destination.is_relative_to(output), f"Link escapes artifact: {href}")
    if destination.is_dir():
        destination /= "index.html"
    return destination, unquote(address.fragment)


def check(output, baseurl, site_url=None):
    topics = check_backlog()
    output = output.resolve()
    sources = source_pages()
    translations = {}
    routes = {}
    topic_posts = set()
    for source in sources:
        lang, key = source.get("lang"), source.get("translation_key")
        require(lang in {"en", "th"} and key, f"Missing language/key: {source['source']}")
        pair = translations.setdefault(key, {})
        require(lang not in pair, f"Duplicate {lang} translation for {key}")
        pair[lang] = source
        route = source.get("permalink", "")
        require(route.startswith("/") and route.endswith("/") and ".." not in route,
                f"Invalid permalink: {source['source']}")
        require(route not in routes, f"Duplicate route: {route}")
        routes[route] = source
        if "/_posts/" in source["source"]:
            require(source.get("edition") in {"legacy", "rewritten"}, f"Missing edition: {route}")
            if source["edition"] == "rewritten":
                require(source.get("topic_id") in topics, f"Unknown topic: {route}")
                topic_key = (lang, source["topic_id"])
                require(topic_key not in topic_posts, f"Duplicate topic post: {topic_key}")
                topic_posts.add(topic_key)
                require(source.get("knowledge_status"), f"Missing evidence status: {route}")
                for prerequisite in source.get("prerequisites", []):
                    require(any(item.get("topic_id") == prerequisite and item.get("lang") == lang
                                for item in sources), f"Missing published prerequisite {prerequisite}: {route}")
            require(source.get("question") and source.get("answer") and source.get("sources"),
                    f"Missing checkpoint/solution/sources: {route}")
    for key, pair in translations.items():
        require(set(pair) == {"en", "th"}, f"Missing published translation: {key}")
        require(pair["en"].get("topic_id") == pair["th"].get("topic_id") and
                pair["en"].get("edition") == pair["th"].get("edition") and
                pair["en"].get("order") == pair["th"].get("order") and
                pair["en"].get("prerequisites", []) == pair["th"].get("prerequisites", []),
                f"Mismatched topic/edition/order/prerequisites: {key}")
    expected = {output / route.lstrip("/") / "index.html": source
                for route, source in routes.items()}
    assets = {output / "assets" / "style.css", output / "assets" / "lab.mjs"}
    assets.update(output / "assets" / "fonts" / name for name in (
        "inter.ttf", "source-serif-4.ttf", "noto-sans-thai.ttf",
        "OFL-Inter.txt", "OFL-Source-Serif-4.txt", "OFL-Noto-Sans-Thai.txt",
    ))
    actual = {item for item in output.rglob("*") if item.is_file()}
    allowed = set(expected) | assets
    require(actual == allowed, f"Unexpected or missing artifacts: {actual ^ allowed}")
    parsed = {}
    for path in expected:
        html = path.read_text()
        require("{{" not in html and "{%" not in html, f"Unrendered Liquid: {path}")
        parsed[path] = Page(html)
    total_links = 0
    for path, source in expected.items():
        page = parsed[path]
        require(page.lang == source["lang"] and page.headings == 1 and "main" in page.ids,
                f"Invalid page language/heading/main: {path}")
        pair = translations[source["translation_key"]]
        require(set(page.alternates) == set(pair), f"Missing alternate: {path}")
        for lang, href in page.alternates.items():
            counterpart = output / pair[lang]["permalink"].lstrip("/") / "index.html"
            require(resolve(output, path, href, baseurl) == (counterpart, ""),
                    f"Incorrect language counterpart: {path}: {href}")
        if "/_posts/" in source["source"]:
            require({"checkpoint", "sources"} <= page.ids and page.solutions == 1,
                    f"Missing article checkpoint/solution/references: {path}")
            require(not source.get("illustration") or page.figures == 1, f"Missing illustration: {path}")
            for section in source.get("sections", []):
                require(section["id"] in page.ids, f"Missing article section: {path}: {section['id']}")
        for href in page.links:
            target = resolve(output, path, href, baseurl)
            if target is None:
                continue
            destination, fragment = target
            require(destination in actual, f"Missing target: {path}: {href}")
            require(not fragment or (destination in parsed and fragment in parsed[destination].ids),
                    f"Missing fragment: {path}: {href}")
            total_links += 1
    require((output / "assets/lab.mjs").read_bytes() == (ROOT / "assets/lab.mjs").read_bytes(),
            "The digit lab changed during the build")
    print(f"Checked {len(expected)} Jekyll pages and {total_links} internal links at baseurl '{baseurl}'.")
    if site_url:
        address = urlsplit(site_url)
        require(address.scheme in {"http", "https"} and address.hostname and not (
            address.username or address.password or address.query or address.fragment),
            "Pass a site root HTTP(S) URL without credentials, query or fragment")
        require(address.path.rstrip("/") == baseurl, "Hosted URL path does not match --baseurl")
        for path in sorted(actual):
            route = path.relative_to(output).as_posix()
            href = urljoin(site_url.rstrip("/") + "/", route)
            expected_bytes = path.read_bytes()
            with urlopen(href, timeout=10) as response:
                require(response.read(len(expected_bytes) + 1) == expected_bytes,
                        f"Served content differs: {href}")
        print(f"Compared all {len(actual)} served artifacts at {site_url}.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "_site")
    parser.add_argument("--baseurl", default="", help="Jekyll project path, for example /normality")
    parser.add_argument("--site-url", help="Optional HTTP(S) site root to compare with the build")
    args = parser.parse_args()
    baseurl = args.baseurl.rstrip("/")
    require(not baseurl or (baseurl.startswith("/") and ".." not in baseurl), "Invalid --baseurl")
    check(args.output, baseurl, args.site_url)
