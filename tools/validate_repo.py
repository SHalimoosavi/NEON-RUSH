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

    def read_text_file(relative_path: str) -> str:
        try:
            return (ROOT / relative_path).read_text(encoding="utf-8")
        except (OSError, UnicodeDecodeError):
            errors.append(f"required governance file missing or unreadable: {relative_path}")
            return ""

    lifecycle_script = read_text_file("game/ui/main_menu.gd")
    lifecycle_decisions = read_text_file("docs/decisions/DECISIONS.md")
    lifecycle_tokens = (
        "NOTIFICATION_APPLICATION_PAUSED",
        "NOTIFICATION_APPLICATION_FOCUS_OUT",
        "NOTIFICATION_WM_GO_BACK_REQUEST",
        "SaveService.save_current()",
    )
    if all(token in lifecycle_script for token in lifecycle_tokens) and "class_node.html" in lifecycle_decisions:
        print("PASS: lifecycle notification identifiers and save hook match the documented Godot 4.7 API audit")
    else:
        errors.append("lifecycle notification implementation or Godot 4.7 documentation reference is missing")

    presets = read_text_file("export_presets.cfg")
    if presets and not any(token in presets.casefold() for token in ("keystore/", "godot_android_keystore", "password")):
        print("PASS: Android export presets contain no keystore path or password")
    else:
        errors.append("Android export presets contain a keystore setting/password or are missing")

    ignore_lines = set(read_text_file(".gitignore").splitlines())
    required_ignores = {".godot/", "*.keystore", "*.jks", "*.p12", "android/build/", "build/", "*.apk", "*.aab"}
    missing_ignores = sorted(required_ignores - ignore_lines)
    if missing_ignores:
        errors.append("required .gitignore entries are missing: " + ", ".join(missing_ignores))
    else:
        print("PASS: .gitignore covers Godot cache, signing files, Android/build directories and APK/AAB outputs")

    for relative_path in ("README.md", "CREDITS.md", "docs/IDENTITY.md"):
        identity_text = read_text_file(relative_path)
        if "Syed Ali Hasan Moosavi" not in identity_text or "Studio/publisher: not assigned" not in identity_text:
            errors.append(f"creator attribution or studio status is missing: {relative_path}")
    if not any("creator attribution or studio status is missing" in item for item in errors):
        print("PASS: creator attribution and exact studio/publisher status are present in README, CREDITS and IDENTITY")

    continuity = read_text_file("docs/CONTINUITY.md")
    if "## Exact next task" in continuity and "Actions > Android debug export" in continuity and "feature/phase-1-5-android-export" in continuity:
        print("PASS: continuity records the exact Phase 1.5 next task")
    else:
        errors.append("continuity does not name the exact Phase 1.5 next task")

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
