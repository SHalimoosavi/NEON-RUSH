#!/usr/bin/env python3
"""Validate tracked repository governance requirements."""
from __future__ import annotations
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
FORBIDDEN = ("SAYA" + "NJALI", "NAY" + "AB", "LOST " + "ISLANDS")
ALLOWED_IDENTITY_LINES = {
    "docs/IDENTITY.md": {
        "Must not be associated with " + ("SAYA" + "NJALI") + " NEXUS PRIVATE LIMITED, " + ("NAY" + "AB") + " GAMES or " + ("LOST " + "ISLANDS") + " (no names, branding, assets, story, code or copy)."
    }
}
SECRET_PATTERNS = [
    re.compile(r"gh[pousr]_[A-Za-z0-9]{20,}"),
    re.compile(r"github_pat_[A-Za-z0-9_]{20,}"),
    re.compile(r"AKIA[0-9A-Z]{16}"),
    re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----"),
    re.compile(r"""(?i)(?:password|passwd|api[_-]?key|access[_-]?token)\s*[:=]\s*["'][^"']{8,}["']"""),
]
SIGNING_SUFFIXES = {".keystore", ".jks", ".p12"}


def main() -> int:
    errors: list[str] = []
    if not (ROOT / "project.godot").is_file():
        errors.append("project.godot is missing")
    if not (ROOT / "assets" / "ASSETS.md").is_file():
        errors.append("assets/ASSETS.md is missing")
    try:
        tracked = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT).decode().split("\0")
    except (OSError, subprocess.CalledProcessError) as exc:
        print("FAIL: cannot enumerate tracked files:", exc)
        return 1

    tracked_paths = list(filter(None, tracked))
    for name in tracked_paths:
        path = pathlib.PurePosixPath(name)
        if path.suffix.lower() in SIGNING_SUFFIXES:
            errors.append(f"signing material is tracked: {name}")
        if path.name.startswith(".env"):
            errors.append(f"environment file is tracked: {name}")
        for term in FORBIDDEN:
            if term.casefold() in name.casefold():
                errors.append(f"forbidden association term {term!r} in tracked path: {name}")

        full = ROOT / name
        if not full.is_file():
            errors.append(f"tracked file is missing from worktree: {name}")
            continue
        try:
            content = full.read_bytes().decode("utf-8", errors="replace")
        except OSError as exc:
            errors.append(f"cannot read tracked file {name}: {exc}")
            continue

        for pattern in SECRET_PATTERNS:
            if pattern.search(content):
                errors.append(f"possible secret pattern in tracked file: {name}")
                break

        allowed_lines = ALLOWED_IDENTITY_LINES.get(name, set())
        for line_no, line in enumerate(content.splitlines(), 1):
            if line.strip() in allowed_lines:
                continue
            for term in FORBIDDEN:
                if term.casefold() in line.casefold():
                    errors.append(f"forbidden association term {term!r} at {name}:{line_no}")

    if errors:
        for error in errors:
            print("FAIL:", error)
        return 1
    print(f"PASS: repository validation completed; {len(tracked_paths)} tracked paths inspected")
    print("PASS: project.godot and assets/ASSETS.md exist")
    print("PASS: no forbidden associations, tracked signing files, or recognized secret patterns")
    return 0


if __name__ == "__main__":
    sys.exit(main())
