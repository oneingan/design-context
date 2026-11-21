#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."
source ./tooling/require-tools.bash
require_tools 'internal markdown link' python3

python3 - <<'PY'
from __future__ import annotations

import re
import sys
from collections.abc import Iterator
from functools import lru_cache
from pathlib import Path
from urllib.parse import unquote, urlparse

root = Path.cwd().resolve()
skip_dirs = {".git", ".pi"}
external_schemes = {"http", "https", "mailto", "tel", "ftp"}

inline_link = re.compile(r"!?\[[^\]\n]+\]\(([^)\s]+)(?:\s+['\"][^)]*['\"])?\)")
reference_link = re.compile(r"^[ \t]*\[[^\]]+\]:[ \t]+(\S+)", re.MULTILINE)
heading = re.compile(r"^#{1,6}\s+(.+?)\s*#*\s*$", re.MULTILINE)
fence_line = re.compile(r"^ {0,3}(`{3,}|~{3,})(.*)$", re.MULTILINE)


def slugify(text: str) -> str:
    text = re.sub(r"<[^>]+>", "", text)
    text = re.sub(r"[`*_~]", "", text)
    text = text.strip().lower()
    text = re.sub(r"[^\w\s-]", "", text)
    return re.sub(r"[\s-]+", "-", text).strip("-")


def unfenced_headings(text: str) -> Iterator[str]:
    start = 0
    fences = fence_line.finditer(text)
    for opening in fences:
        marker, info = opening.groups()
        if marker.startswith("`") and "`" in info:
            continue  # A backtick fence cannot have backticks in its info string.
        yield from heading.findall(text, start, opening.start())
        for closing in fences:
            candidate, tail = closing.groups()
            if candidate.startswith(marker) and not tail.strip(" \t"):
                start = closing.end()
                break
        else:
            return  # An unclosed fence extends to the end of the document.
    yield from heading.findall(text, start)


@lru_cache(maxsize=None)
def anchors_for(path: Path) -> set[str]:
    text = path.read_text(encoding="utf-8", errors="replace")
    anchors: set[str] = set()
    seen: dict[str, int] = {}
    for title in unfenced_headings(text):
        base = slugify(title)
        if not base:
            continue
        count = seen.get(base, 0)
        seen[base] = count + 1
        anchors.add(base if count == 0 else f"{base}-{count}")
    return anchors


def is_external(href: str) -> bool:
    return urlparse(href).scheme.lower() in external_schemes


def target_error(source: Path, link: str) -> str | None:
    path, _, fragment = link.partition("#")
    path = unquote(path.split("?", 1)[0])
    target = source
    if path:
        base = root if path.startswith("/") else source.parent
        target = (base / path.lstrip("/")).resolve()

    try:
        rel_target = target.relative_to(root)
    except ValueError:
        return f"points outside the repository: {target}"
    if not target.exists():
        return f"references missing path: {rel_target}"
    if fragment and target.suffix.lower() == ".md":
        fragment = unquote(fragment)
        anchors = anchors_for(target)
        wanted = slugify(fragment)
        if wanted and wanted not in anchors:
            return f"references missing heading anchor #{fragment} in {rel_target}"
    return None


failures: list[str] = []
checked = 0

sources = (p for p in root.rglob("*.md") if skip_dirs.isdisjoint(p.relative_to(root).parts))
for source in sorted(sources):
    rel_source = source.relative_to(root)
    text = source.read_text(encoding="utf-8", errors="replace")
    for href in inline_link.findall(text) + reference_link.findall(text):
        # Check the raw destination first: stripping a stray '>' can hide an invalid host.
        if is_external(href):
            continue
        link = href.strip("<>")
        if not link or (link != href and is_external(link)):
            continue

        checked += 1
        error = target_error(source, link)
        if error:
            failures.append(f"{rel_source}: link {href!r} {error}")

if failures:
    for failure in failures:
        print(f"FAIL {failure}", file=sys.stderr)
    sys.exit(1)

print(f"OK   internal markdown links validate ({checked} internal links checked)")
PY
