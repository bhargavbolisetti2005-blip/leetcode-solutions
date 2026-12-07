#!/usr/bin/env python3
"""Moves LeetHub problem folders into topic folders and rebuilds INDEX.md."""
import json
import re
import shutil
import time
import urllib.request
from pathlib import Path
from urllib.parse import quote

ROOT = Path("LeetCode")
INDEX = Path("INDEX.md")
FOLDER_RE = re.compile(r"^(\d{4})-(.+)$")

# If a problem has any of these tags, this one wins (in this order).
TOPIC_PRIORITY = ["Hash Table"]

# Tag name -> folder name. Edit freely. Unlisted tags use the tag name without spaces.
TOPIC_NAMES = {
    "Hash Table": "Hashing",
    "Database": "SQL",
    "Array": "Arrays",
    "String": "Strings",
    "Dynamic Programming": "DP",
    "Two Pointers": "TwoPointers",
    "Linked List": "LinkedList",
    "Binary Search": "BinarySearch",
}
FALLBACK = "Misc"

QUERY = "query q($s: String!){ question(titleSlug:$s){ topicTags{ name } } }"


def fetch_tags(slug):
    body = json.dumps({"query": QUERY, "variables": {"s": slug}}).encode()
    req = urllib.request.Request(
        "https://leetcode.com/graphql",
        data=body,
        headers={
            "Content-Type": "application/json",
            "Referer": f"https://leetcode.com/problems/{slug}/",
            "User-Agent": "Mozilla/5.0 (compatible; leetcode-organizer)",
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=20) as r:
            data = json.load(r)
        q = (data.get("data") or {}).get("question")
        if not q:
            return None
        return [t["name"] for t in q["topicTags"]]
    except Exception as e:
        print(f"  tag lookup failed for {slug}: {e}")
        return None


def topic_name(tag):
    return TOPIC_NAMES.get(tag) or re.sub(r"[^A-Za-z0-9]+", "", tag) or FALLBACK


def detect_topic(folder, slug):
    if any(f.suffix.lower() == ".sql" for f in folder.iterdir() if f.is_file()):
        return "SQL"
    tags = fetch_tags(slug)
    time.sleep(0.5)
    if not tags:
        return FALLBACK
    for p in TOPIC_PRIORITY:
        if p in tags:
            return topic_name(p)
    return topic_name(tags[0])


def move(src, dest):
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists():  # LeetHub re-created an old path: merge newer files over
        shutil.copytree(src, dest, dirs_exist_ok=True)
        shutil.rmtree(src)
    else:
        shutil.move(str(src), str(dest))


def organize():
    if not ROOT.is_dir():
        print("No LeetCode folder found.")
        return
    candidates = [d for d in ROOT.iterdir() if d.is_dir() and FOLDER_RE.match(d.name)]
    misc = ROOT / FALLBACK
    if misc.is_dir():  # retry previously unknown ones
        candidates += [d for d in misc.iterdir() if d.is_dir() and FOLDER_RE.match(d.name)]
    for folder in sorted(candidates):
        slug = FOLDER_RE.match(folder.name).group(2)
        topic = detect_topic(folder, slug)
        if folder.parent.name == topic:
            continue
        print(f"{folder.name} -> {topic}")
        move(folder, ROOT / topic / folder.name)


def read_meta(folder, slug):
    title, diff = slug.replace("-", " ").title(), "?"
    readme = folder / "README.md"
    if readme.exists():
        text = readme.read_text(encoding="utf-8", errors="ignore")
        for line in text.splitlines():
            if line.startswith("#"):
                t = re.sub(r"^\d+\.\s*", "", line.lstrip("# ").strip())
                if t:
                    title = t
                break
        m = re.search(r"Difficulty:\s*(\w+)", text)
        if m:
            diff = m.group(1)
    return title, diff


def build_index():
    topics = {}
    for tdir in sorted(d for d in ROOT.iterdir() if d.is_dir()):
        for p in sorted(tdir.iterdir()):
            m = FOLDER_RE.match(p.name)
            if p.is_dir() and m:
                title, diff = read_meta(p, m.group(2))
                topics.setdefault(tdir.name, []).append((int(m.group(1)), title, diff, p))
    total = sum(len(v) for v in topics.values())
    lines = ["# LeetCode Index", "", f"Total solved: **{total}**", ""]
    for topic in sorted(topics):
        rows = sorted(topics[topic])
        lines += [f"## {topic} ({len(rows)})", "", "| # | Problem | Difficulty |", "|---|---------|------------|"]
        for num, title, diff, p in rows:
            lines.append(f"| {num} | [{title}]({quote(p.as_posix())}) | {diff} |")
        lines.append("")
    INDEX.write_text("\n".join(lines), encoding="utf-8")


if __name__ == "__main__":
    organize()
    if ROOT.is_dir():
        build_index()
