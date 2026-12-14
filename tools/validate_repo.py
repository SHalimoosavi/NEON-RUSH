#!/usr/bin/env python3
"""Validate Phase 1 repository governance requirements."""
from __future__ import annotations
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
FORBIDDEN = ("SAYA" + "NJALI", "NAY" + "AB", "LOST " + "ISLANDS")
SECRET_PATTERNS = [
    re.compile(r"gh[pousr]_[A-Za-z0-9]{20,}"),
    re.compile(r"github_pat_[A-Za-z0-9_]{20,}"),
    re.compile(r"AKIA[0-9A-Z]{16}"),
    re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----"),
    re.compile(r"""(?i)(?:password|passwd|api[_-]?key|access[_-]?token)\s*[:=]\s*["'][^"']{8,}["']"""),
]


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
    for name in filter(None, tracked):
        path = pathlib.PurePosixPath(name)
        if path.suffix.lower() in {".keystore", ".jks", ".p12"}:
            errors.append(f"signing material is tracked: {name}")
        if path.name.startswith(".env"):
            errors.append(f"environment file is tracked: {name}")
        full = ROOT / name
        if not full.is_file():
            continue
        try:
            content = full.read_text(encoding="utf-8")
        except (UnicodeDecodeError, OSError):
            continue
        for pattern in SECRET_PATTERNS:
            if pattern.search(content):
                errors.append(f"possible secret pattern in tracked file: {name}")
                break
        for term in FORBIDDEN:
            if term.casefold() not in content.casefold():
                continue
            for line_no, line in enumerate(content.splitlines(), 1):
                if term.casefold() not in line.casefold():
                    continue
                allowed_report = name == "docs/reports/phase-1-inspection.md"
                allowed_identity = name == "docs/IDENTITY.md" and "must not be associated with" in line.casefold()
                if not (allowed_report or allowed_identity):
                    errors.append(f"forbidden association term {term!r} at {name}:{line_no}")
    if errors:
        for error in errors:
            print("FAIL:", error)
        return 1
    print(f"PASS: repository validation completed; {len(tracked) - 1} tracked paths inspected")
    print("PASS: project.godot and assets/ASSETS.md exist")
    print("PASS: no forbidden associations, tracked signing files, or recognized secret patterns")
    return 0


if __name__ == "__main__":
    sys.exit(main())
