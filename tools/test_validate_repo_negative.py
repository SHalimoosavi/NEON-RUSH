#!/usr/bin/env python3
"""Prove the repository validator rejects forbidden identity text and a fake signing file."""
from __future__ import annotations
import pathlib
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[1]
FORBIDDEN_PROBE = "SAYA" + "NJALI"
FAKE_SIGNING_NAME = "negative-test" + ".key" + "store"


def run(command: list[str], cwd: pathlib.Path) -> None:
    subprocess.run(command, cwd=cwd, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)


def main() -> int:
    tracked = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT).decode().split("\0")
    with tempfile.TemporaryDirectory(prefix="neon-rush-validator-negative-") as temp:
        copy_root = pathlib.Path(temp) / "repo"
        copy_root.mkdir()
        for name in filter(None, tracked):
            source = ROOT / name
            if not source.is_file():
                continue
            destination = copy_root / name
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, destination)
        run(["git", "init", "--quiet"], copy_root)
        run(["git", "add", "--all"], copy_root)
        readme = copy_root / "README.md"
        readme.write_text(readme.read_text(encoding="utf-8") + "\n" + FORBIDDEN_PROBE + "\n", encoding="utf-8")
        (copy_root / FAKE_SIGNING_NAME).write_bytes(b"not a real keystore")
        run(["git", "add", "--all", "--force"], copy_root)
        result = subprocess.run(
            [sys.executable, str(copy_root / "tools" / "validate_repo.py")],
            cwd=copy_root, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT
        )
        print(result.stdout, end="")
        if result.returncode == 0:
            print("FAIL: validator accepted injected violations")
            return 1
        if "forbidden association term" not in result.stdout:
            print("FAIL: forbidden identity injection was not detected")
            return 1
        if "signing material is tracked" not in result.stdout:
            print("FAIL: fake signing filename was not detected")
            return 1
        print("PASS: negative self-test confirmed both injected violations are rejected")
        return 0


if __name__ == "__main__":
    sys.exit(main())
