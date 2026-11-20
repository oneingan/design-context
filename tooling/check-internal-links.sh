#!/usr/bin/env bash
set -euo pipefail

if ! command -v python3 >/dev/null 2>&1; then
  echo "error: python3 is required on PATH for internal markdown link validation" >&2
  echo "hint: nix shell nixpkgs#python3 -c ./tooling/check-internal-links.sh" >&2
  exit 1
fi

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo_root"

python3 - <<'PY'
from __future__ import annotations

import re
import sys
from functools import lru_cache
from pathlib import Path
from urllib.parse import unquote, urlparse

root = Path.cwd().resolve()
skip_dirs = {".git", ".pi"}
external_schemes = {"http", "https", "mailto", "tel", "ftp"}

inline_link = re.compile(r"!?\[[^\]\n]+\]\(([^)\s]+)(?:\s+['\"][^)]*['\"])?\)")
reference_link = re.compile(r"^[ \t]*\[[^\]]+\]:[ \t]+(\S+)", re.MULTILINE)
heading = re.compile(r"^#{1,6}\s+(.+?)\s*#*\s*$", re.MULTILINE)


def slugify(text: str) -> str:
    text = re.sub(r"<[^>]+>", "", text)
    text = re.sub(r"[`*_~]", "", text)
    text = text.strip().lower()
    text = re.sub(r"[^\w\s-]", "", text, flags=re.UNICODE)
    text = re.sub(r"\s+", "-", text)
    text = re.sub(r"-+", "-", text)
    return text.strip("-")


@lru_cache(maxsize=None)
def anchors_for(path: Path) -> set[str]:
    text = path.read_text(encoding="utf-8", errors="replace")
    anchors: set[str] = set()
    seen: dict[str, int] = {}
    for match in heading.finditer(text):
        base = slugify(match.group(1))
        if not base:
            continue
        count = seen.get(base, 0)
        seen[base] = count + 1
        anchors.add(base if count == 0 else f"{base}-{count}")
    return anchors


def is_external(href: str) -> bool:
    return urlparse(href).scheme.lower() in external_schemes


def target_for(source: Path, href: str) -> tuple[Path, str]:
    path, _, fragment = href.partition("#")
    path = unquote(path.split("?", 1)[0])
    target = source
    if path:
        base = root if path.startswith("/") else source.parent
        target = (base / path.lstrip("/")).resolve()
    return target, unquote(fragment)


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

        target, fragment = target_for(source, link)
        checked += 1
        try:
            rel_target = target.relative_to(root)
        except ValueError:
            failures.append(f"{rel_source}: link {href!r} points outside the repository: {target}")
            continue
        if not target.exists():
            failures.append(f"{rel_source}: link {href!r} references missing path: {rel_target}")
        elif fragment and target.suffix.lower() == ".md":
            anchors = anchors_for(target)
            wanted = slugify(fragment)
            if wanted and wanted not in anchors:
                failures.append(f"{rel_source}: link {href!r} references missing heading anchor #{fragment} in {rel_target}")

if failures:
    for failure in failures:
        print(f"FAIL {failure}", file=sys.stderr)
    sys.exit(1)

print(f"OK   internal markdown links validate ({checked} internal links checked)")
PY
