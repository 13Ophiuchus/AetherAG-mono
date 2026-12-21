#!/usr/bin/env python3
"""Fail when a queue job is dispatched but never registered with queues.add."""
import re
import sys
from pathlib import Path

DISPATCH = re.compile(r"\.dispatch\(\s*([A-Za-z_][A-Za-z0-9_]*)\.self\b")
REGISTER = re.compile(r"\bqueues\.add\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\(")
COMMENT = re.compile(r"//[^\n]*")


def find_unregistered(sources):
    """Return {job: first file that dispatches it} for jobs with no registration."""
    dispatched = {}
    registered = set()
    for name, text in sources.items():
        text = COMMENT.sub("", text)
        for match in DISPATCH.finditer(text):
            dispatched.setdefault(match.group(1), name)
        registered.update(match.group(1) for match in REGISTER.finditer(text))
    return {job: where for job, where in sorted(dispatched.items()) if job not in registered}


def load_sources(root):
    return {str(p): p.read_text(encoding="utf-8") for p in sorted(Path(root).rglob("*.swift"))}


def main(argv):
    root = argv[1] if len(argv) > 1 else "AetherAG/Sources/AetherAGMailServer"
    sources = load_sources(root)
    if not sources:
        print(f"No Swift sources found under {root}", file=sys.stderr)
        return 1
    missing = find_unregistered(sources)
    for job, where in missing.items():
        print(f"{job} is dispatched ({where}) but never registered with queues.add", file=sys.stderr)
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
